import Foundation

// Input Handling

let input = try! String(contentsOfFile: "input.txt", encoding: .utf8)
let codes = input.components(separatedBy: ",").filter { !$0.isEmpty }

// use these to test
//let sampleInput = try! String(contentsOfFile: "sampleInput.txt", encoding: .utf8)
//let sampleCodes = sampleInput.components(separatedBy: ",").filter { !$0.isEmpty }

/////////////////////////////////////////////////////////////////////////////

// part 1

func isInvalid1(_ number: Int) -> Bool {
    let input = String(number)
    
    if input.count % 2 == 0 {
        let halfLength = input.count / 2
        let firstHalf = input.prefix(halfLength)
        let secondHalf = input.suffix(halfLength)
        if firstHalf == secondHalf {
            return true
        } else {
            return false
        }
    } else {
        return false
    }
}

func getResult1() {
    var result = 0

    for code in codes {
        let range = code.components(separatedBy: "-")
        let start = Int(range[0])!
        let end = Int(range[1])!
        for number in start...end {
            if isInvalid1(number) {
                result += number
            }
        }
        
    }

    print(result)

}

getResult1()

/////////////////////////////////////////////////////////////////////////////

// part 2

func isInvalid2(_ number: Int) -> Bool {
    let input = String(number)
    let totalLength = input.count

    if totalLength < 2 {
        return false  // Single digit can't be invalid
    }

    for patternLength in 1...( totalLength / 2 ) {
        let pattern = String(input.prefix(patternLength))
        //print(pattern)

        let timesToRepeat = totalLength / patternLength
        let repeated = String(repeating: pattern, count: timesToRepeat)

        if repeated == input {
            return true
        }
    }

    return false
    
}

func getResult2() {
    var result = 0

    for code in codes {
        let range = code.components(separatedBy: "-")
        let start = Int(range[0])!
        let end = Int(range[1])!
        for number in start...end {
            if isInvalid2(number) {
                result += number
            }
        }
        
    }

    print(result)

}

getResult2()