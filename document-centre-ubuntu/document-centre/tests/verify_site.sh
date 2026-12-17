#!/bin/bash
set -u

BASE=${1:-http://localhost}
PASS=0
FAIL=0

check() {
    local path="$1"
    local expected="$2"
    local code
    code=$(curl -s -o /dev/null -w '%{http_code}' "$BASE$path")
    if [ "$code" = "$expected" ]; then
        echo "PASS $path -> $code"
        PASS=$((PASS + 1))
    else
        echo "FAIL $path -> $code (expected $expected)"
        FAIL=$((FAIL + 1))
    fi
}

echo "Verifying Digital Document Download Centre at $BASE"
echo "--------------------------------------------------------"
check / 200
check /css/style.css 200
check /documents/ 200
check /documents/forms/Bonafide_Certificate_Request_Form.pdf 200
check /documents/forms/Leave_Application_Form.pdf 200
check /documents/forms/Library_Membership_Form.pdf 200
check /documents/manuals/Cloud_Computing_Lab_Manual.pdf 200
check /documents/manuals/Student_Handbook_2026-27.pdf 200
check /documents/manuals/Laboratory_Safety_Manual.pdf 200
check /documents/forms/Missing_Form.pdf 404
echo "--------------------------------------------------------"
echo "Results: $PASS passed, $FAIL failed"

[ "$FAIL" -eq 0 ]
