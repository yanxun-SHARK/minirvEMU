#!/bin/bash

for test in tests/*_tests; do
    if [ -f "$test" ]; then
        ./$test 2>&1
    fi
done
