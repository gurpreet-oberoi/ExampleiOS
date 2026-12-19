//
//  CalculatorViewModel.swift
//  ExampleCICD
//
//  Created by Gurpreet Singh Oberoi on 18/12/26.
//

import Foundation

class CalculatorViewModel {
    
    func add(val1: Int, val2: Int) -> Int {
        return val1 + val2
    }
    
    func sub(val1: Int, val2: Int) -> Int {
        return val1 - val2
    }
    
    func multiply(val1: Int, val2: Int) -> Int {
        return val1 * val2
    }
    
    func divide(val1: Int, val2: Int) -> Int {
        return val1 / val2
    }
    
    func square(val: Int) -> Int {
        return val * val
    }
    
}
