
*** Test Cases ***
ForLoop1
    FOR   ${i}    IN RANGE    1   10
    log to console      ${i}
    END


ForLoop2
    FOR     ${i}    IN      1   2   3   4   5
    log to console      ${i}
    END


ForLoopwithItems
    @{items}    createlist      1   2   3   4   5
    FOR     ${i}    IN  @{items}
    log to console      ${i}
    END

ForLoop5
    @{namelist}     createlist  Rooney Ronaldo Giggs Sancho
    FOR     ${i}    IN  @{namelist}
    log to console  ${i}
    END