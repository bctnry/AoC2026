#!/usr/bin/env -S awk -f

BEGIN {
    cnt = 0
    delete a
}

/([[:digit:]]+)/ {
    i = int($0)
    if (!(i in a)) {
        a[i] = 0
    }
    a[i] = a[i] + 1
}

function compare_count(i1, v1, i2, v2) {
    if (v1 < v2) { return -1 }
    else if (v1 == v2) { return 0 }
    else { return 1 }
}

END {
    delete a_sorted
    asorti(a, a_sorted, "compare_count")
    res = a_sorted[1] * a_sorted[2] * a_sorted[3]
    printf("%d\n", res)
}
