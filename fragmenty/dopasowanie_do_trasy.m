// The best place on the route between two distances from the start; returns metres away from it.
// Where the route crosses itself the later leg can be nearer, so direction and distance ahead count too.
- (double)match:(CLLocation *)l limit:(double)limit from:(double)a to:(double)b segment:(NSUInteger *)seg at:(double *)at {
    double best = INFINITY, bestAway = INFINITY;
    BOOL moving = !self.walking && l.speed > 3 && l.course >= 0; // at walking pace GPS does not know the direction
    for (NSUInteger i = 0; i + 1 < _count; i++) {
        if (along[i + 1] < a) continue;
        if (along[i] > b) break;
        Flat p = flat(_points[i], l.coordinate), q = flat(_points[i + 1], l.coordinate);
        double dx = q.x - p.x, dy = q.y - p.y, len2 = dx * dx + dy * dy;
        if (len2 <= 0) continue;
        double turn = 0;
        if (moving) { // the other carriageway, driving back, or a road that crosses this one
            BOOL far = along[i] > done + 150 || along[i + 1] < done - 150;
            turn = fabs(remainder(atan2(dx, dy) * 180 / M_PI - l.course, 360));
            if (turn > (far ? 60 : 100)) continue;
        }
        double t = MIN(1, MAX(0, -(p.x * dx + p.y * dy) / len2));
        double away = hypot(p.x + t * dx, p.y + t * dy);
        double place = along[i] + t * sqrt(len2), ahead = fabs(place - done), cost = away + turn / 2 + (self.walking ? MIN(500, ahead * 0.15) : ahead * 0.02) + (away > limit ? 1000 : 0);
        if (cost < best) { best = cost; bestAway = away; *seg = i; *at = place; }
    }
    return bestAway;
}

