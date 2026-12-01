//! Sub-cell ("pixel") scrolling state for precision scroll devices such as
//! touchpads. This is pure logic with no dependency on the apprt or the
//! renderer so that it can be tested in isolation.
//!
//! The viewport of the terminal always sits on a whole row. The fractional
//! part of a scroll is kept here as `frac`: the number of pixels the cell
//! grid is shifted *up* relative to the row-aligned viewport. The renderer
//! draws one extra row below the viewport so that no gap shows.
//!
//! Signs: "up" means towards older scrollback (the content moves down on
//! screen), matching the sign of `Surface.scrollCallback`'s y offset.
//! `rows_down` is a whole-row viewport movement where positive is towards
//! the live bottom, matching `Terminal.scrollViewport`'s delta.
const PixelScroll = @This();

const std = @import("std");

/// Pixels the grid is shifted up past the row-aligned viewport. Invariant:
/// `0 <= frac < cell height`.
frac: f64 = 0,

/// Momentum velocity in scroll units per second (same units and sign as
/// the pixel deltas given to `scroll`: positive is up). Zero when idle.
velocity: f64 = 0,

/// Below this speed (units per second) momentum stops.
const min_velocity: f64 = 20;

/// Momentum friction is specified per frame at this rate.
const friction_hz: f64 = 60;

/// Add a scroll of `up_px` pixels (positive is up/older) and return the
/// number of whole rows the viewport must move (positive is down). The
/// caller must apply that movement and then call `settle`.
pub fn scroll(self: *PixelScroll, up_px: f64, cell_height: f64) isize {
    if (cell_height <= 0 or !std.math.isFinite(up_px)) return 0;
    const shifted = self.frac - up_px;
    const rows = @floor(shifted / cell_height);
    self.frac = shifted - rows * cell_height;
    // Guard against rounding landing exactly on the cell height.
    if (self.frac >= cell_height or self.frac < 0) self.frac = 0;
    return @intFromFloat(rows);
}

/// Reconcile after the viewport moved. `requested` is the value `scroll`
/// returned and `moved` how many rows the viewport really moved (same
/// sign). If the viewport hit the top or bottom of the scrollback the
/// remainder is dropped, and nothing may be shifted at the live bottom
/// since there is no row below to reveal. Returns true if the scroll was
/// clamped (momentum should stop).
pub fn settle(
    self: *PixelScroll,
    requested: isize,
    moved: isize,
    at_bottom: bool,
) bool {
    const clamped = moved != requested;
    if (clamped or at_bottom) self.frac = 0;
    return clamped or at_bottom;
}

/// The pixel offset for the renderer.
pub fn offset(self: *const PixelScroll) f32 {
    return @floatCast(self.frac);
}

/// Drop the fractional offset (viewport jumped, snapped to bottom, etc.)
pub fn reset(self: *PixelScroll) void {
    self.frac = 0;
    self.velocity = 0;
}

/// Begin momentum with an initial velocity (units/second, positive up).
pub fn momentumStart(self: *PixelScroll, velocity: f64, friction: f64) void {
    if (friction <= 0 or friction >= 1 or !std.math.isFinite(velocity) or
        @abs(velocity) < min_velocity)
    {
        self.velocity = 0;
        return;
    }
    self.velocity = velocity;
}

pub fn momentumActive(self: *const PixelScroll) bool {
    return self.velocity != 0;
}

pub fn momentumCancel(self: *PixelScroll) void {
    self.velocity = 0;
}

/// Advance momentum by `dt` seconds. Returns the pixel delta to scroll
/// (positive up), or null when momentum is finished. Velocity decays
/// exponentially: it is multiplied by `friction` for every 1/60 s.
pub fn momentumStep(self: *PixelScroll, dt: f64, friction: f64) ?f64 {
    if (self.velocity == 0) return null;
    if (friction <= 0 or friction >= 1 or !std.math.isFinite(dt) or dt < 0) {
        self.velocity = 0;
        return null;
    }

    // Integrate the exponential exactly over the step: with
    // v(t) = v0 * k^t (k per second), distance = v0 * (k^dt - 1) / ln(k).
    const k = std.math.pow(f64, friction, friction_hz);
    const decay = std.math.pow(f64, k, dt);
    const distance = self.velocity * (decay - 1.0) / @log(k);
    self.velocity *= decay;
    if (@abs(self.velocity) < min_velocity) self.velocity = 0;
    return distance;
}

test "scroll accumulates a fractional offset" {
    var s: PixelScroll = .{};
    // Scrolling up 5px from rest moves one row up and leaves frac = 15.
    try std.testing.expectEqual(@as(isize, -1), s.scroll(5, 20));
    try std.testing.expectEqual(@as(f64, 15), s.frac);
    try std.testing.expect(!s.settle(-1, -1, false));
    try std.testing.expectEqual(@as(f64, 15), s.frac);

    // Scrolling up 5 more stays within the row.
    try std.testing.expectEqual(@as(isize, 0), s.scroll(5, 20));
    try std.testing.expectEqual(@as(f64, 10), s.frac);
}

test "scroll down accumulates then crosses a row" {
    var s: PixelScroll = .{};
    try std.testing.expectEqual(@as(isize, 0), s.scroll(-7, 20));
    try std.testing.expectEqual(@as(f64, 7), s.frac);
    try std.testing.expectEqual(@as(isize, 0), s.scroll(-12, 20));
    try std.testing.expectEqual(@as(f64, 19), s.frac);
    try std.testing.expectEqual(@as(isize, 1), s.scroll(-3, 20));
    try std.testing.expectEqual(@as(f64, 2), s.frac);
}

test "scroll multiple rows at once" {
    var s: PixelScroll = .{};
    try std.testing.expectEqual(@as(isize, 3), s.scroll(-65, 20));
    try std.testing.expectEqual(@as(f64, 5), s.frac);
    try std.testing.expectEqual(@as(isize, -3), s.scroll(55, 20));
    try std.testing.expectEqual(@as(f64, 10), s.frac);
}

test "settle clamps at top and bottom" {
    var s: PixelScroll = .{};
    // Asked to go up two rows but the viewport only moved one: top hit.
    const req = s.scroll(30, 20);
    try std.testing.expectEqual(@as(isize, -2), req);
    try std.testing.expect(s.settle(req, -1, false));
    try std.testing.expectEqual(@as(f64, 0), s.frac);

    // Reaching the live bottom drops any fractional shift.
    _ = s.scroll(-5, 20);
    try std.testing.expect(s.settle(0, 0, true));
    try std.testing.expectEqual(@as(f64, 0), s.frac);
}

test "scroll ignores bad input" {
    var s: PixelScroll = .{};
    try std.testing.expectEqual(@as(isize, 0), s.scroll(std.math.nan(f64), 20));
    try std.testing.expectEqual(@as(isize, 0), s.scroll(5, 0));
    try std.testing.expectEqual(@as(f64, 0), s.frac);
}

test "momentum decays exponentially and stops" {
    var s: PixelScroll = .{};
    s.momentumStart(1000, 0.96);
    try std.testing.expect(s.momentumActive());

    // One frame at 60 Hz: velocity is multiplied by the friction.
    const d = s.momentumStep(1.0 / 60.0, 0.96).?;
    try std.testing.expectApproxEqRel(@as(f64, 960), s.velocity, 1e-9);
    try std.testing.expect(d > 0 and d < 1000.0 / 60.0);

    // Splitting a step does not change the outcome.
    var a: PixelScroll = .{};
    var b: PixelScroll = .{};
    a.momentumStart(800, 0.9);
    b.momentumStart(800, 0.9);
    const one = a.momentumStep(0.1, 0.9).?;
    var two: f64 = 0;
    for (0..10) |_| two += b.momentumStep(0.01, 0.9).?;
    try std.testing.expectApproxEqRel(one, two, 1e-9);
    try std.testing.expectApproxEqRel(a.velocity, b.velocity, 1e-9);

    // It terminates.
    var steps: usize = 0;
    while (s.momentumStep(1.0 / 60.0, 0.96)) |_| : (steps += 1) {
        try std.testing.expect(steps < 2000);
    }
    try std.testing.expect(!s.momentumActive());
}

test "momentum direction and cancel" {
    var s: PixelScroll = .{};
    s.momentumStart(-500, 0.96);
    try std.testing.expect(s.momentumStep(0.016, 0.96).? < 0);
    s.momentumCancel();
    try std.testing.expectEqual(@as(?f64, null), s.momentumStep(0.016, 0.96));
}

test "momentum disabled or too slow" {
    var s: PixelScroll = .{};
    s.momentumStart(1000, 0); // friction 0 = off
    try std.testing.expect(!s.momentumActive());
    s.momentumStart(5, 0.96); // below threshold
    try std.testing.expect(!s.momentumActive());
    s.momentumStart(1000, 1.0); // would never stop
    try std.testing.expect(!s.momentumActive());
}
