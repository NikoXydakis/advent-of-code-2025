//let instructions = ["L68", "L30", "R48", "L5", "R60", "L55", "L1", "L99", "R14", "L82"]

import Foundation

let input = try! String(contentsOfFile: "input.txt", encoding: .utf8)
let instructions = input.components(separatedBy: "\n").filter { !$0.isEmpty }

func findPass() {
    var dial = 50
    var zeros = 0
    
    for instruction in instructions {
        let direction = instruction.first!
        var count = Int(String(instruction.dropFirst()))!
        
        // Handle complete loops first
        if count >= 100 {
            zeros += count / 100
            count = count % 100
        }
        
        // Handle remaining rotation
        if direction == "L" {
            var nextDial = dial - count
            if nextDial < 0 {
                if dial > 0 {
                    zeros += 1
                }
                nextDial = 100 + nextDial
            }
            dial = nextDial
            
        } else {  // R
            var nextDial = dial + count
            if nextDial >= 100 {
                if nextDial != 100 {
                    zeros += 1
                }
                nextDial = nextDial % 100
            }
            dial = nextDial
        }
        
        // Check if we ended on 0
        if dial == 0 {
            zeros += 1
        }
    }
    
    print(zeros)
}

findPass()