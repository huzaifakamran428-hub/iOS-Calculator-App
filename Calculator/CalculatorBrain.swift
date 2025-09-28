//
//  CalculatorBrain.swift
//  Calculator
//
//  Created by Admin on 14/06/2025.
//

import Foundation

//func changeSign(operand: Double)-> Double{
//    return -operand
//}

func ChangeSign(operand:Double)->Double{
    return -operand
}
struct CalculatorBrain{
    enum Operation{
        case constant(Double)
        case unaryOperation((Double)->Double)
        case binaryOperation((Double,Double)->Double)
        case equals
    }
  
    private var Operations: Dictionary <String,Operation> = [
        "𝝅": .constant(Double.pi),
        "e": .constant(M_E),
        "√": .unaryOperation(sqrt),
        "cos": .unaryOperation(cos),
        "sin": .unaryOperation(sin),
        "tan": .unaryOperation(tan),
        "±": .unaryOperation (ChangeSign),
        "+": .binaryOperation {$0 + $1},
        "-": .binaryOperation {$0 - $1},
        "*": .binaryOperation {$0 * $1},
        "/": .binaryOperation {$0 / $1},
        "=": .equals
    ]
    private var accumulator:Double?
  mutating  func performOperation(_ symbol:String){
      if let constant = Operations[symbol]{
          switch constant{
          case .constant(let value):
              accumulator = value
          case .unaryOperation(let function):
              if accumulator != nil{
                  accumulator = function(accumulator!)
              }
          case .binaryOperation(let function):
              if accumulator != nil
              {
                  pbo = PendingBinaryOperation(function: function, firstOperand: accumulator!)
                  accumulator = nil
              }
          case .equals:
             PerformPendingBinaryOperation()
          }

     }

}
    private mutating func PerformPendingBinaryOperation()
    {
        if pbo != nil && accumulator != nil
        {
            accumulator = pbo!.perforn(with: accumulator!)
        }
    }
    private var pbo : PendingBinaryOperation?
    private struct PendingBinaryOperation {
        var function : (Double,Double)->Double
        var firstOperand: Double
        
        func perforn(with secondOperand: Double)->Double
        {
            return function(firstOperand,secondOperand)
        }
    }

    mutating func setOperand(_ operand:Double){
        accumulator = operand
    }
    var result:Double?{
        get{
            return accumulator
        }
    }
    
}
