// Feminine adjectives ("Oławska", "Szkolna", "Kolejowa") change; names in the genitive ("Kościuszki", "Chopina") do not.
static BOOL adjective(NSString *w) {
    static NSString *const ends = @"(ska|cka|dzka|lna|czna|śna|żna|dna|zna|rna|wna|nna|owa|nicza|ista|ysta|dnia)$";
    static NSString *const whole = @"^(nowa|stara|długa|krótka|wielka|mała|biała|zielona|czerwona|złota|prosta|wąska|szeroka|piękna|dobra|sucha|cicha|głucha|krzywa|wysoka|niska|bliska|daleka|ślepa|żółta|jasna|ciemna|święta|górna|dolna)$";
    NSString *l = w.lowercaseString;
    return fits(l, whole) || (fits(l, ends) && w.length > 4);
}
static NSString *inflect(NSString *name) {
    NSMutableArray *out = [NSMutableArray array];
    for (NSString *w in [name componentsSeparatedByString:@" "]) {
        if (!adjective(w)) return name;
        [out addObject:[[w substringToIndex:w.length - 1] stringByAppendingString:@"ą"]];
    }
    return [out componentsJoinedByString:@" "];
}

