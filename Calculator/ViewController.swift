//
//  ViewController.swift
//  Calculator
//
//  Created by Admin on 14/06/2025.
//

import UIKit

class ViewController: UIViewController {
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }

    @IBOutlet weak var display: UILabel!
    
    var userIsInTheMiddleOfTyping: Bool = false
    
    
    
    
    
    @IBAction func touchDigit(_ sender: UIButton) {
        let digit = sender.currentTitle!
        if userIsInTheMiddleOfTyping{
            let textCurrentlyInDislay = display!.text!
            display!.text = textCurrentlyInDislay + digit
        }
        else{
            display!.text = digit
            userIsInTheMiddleOfTyping = true
        }
    }
   
    @IBAction func ClearOperations(_ sender: UIButton) {
        let operation =  sender.currentTitle
        switch operation{
            
        case "C":
            if var currentText = display!.text{
                currentText.removeLast()
                if currentText.isEmpty {
                    display!.text = "0"
                    userIsInTheMiddleOfTyping = false
                }
                else {
                
                    display!.text = currentText
                }
                brain.setOperand(DisplayValue)
            }
        case "AC":
            display!.text = "0"
            brain = CalculatorBrain()
            userIsInTheMiddleOfTyping = false
        default:
            break
        }
        
        
    }
    
   
    var DisplayValue: Double{
        get{
            return Double(display!.text!)!
            }
        set{
            display!.text = String(newValue)
            
        }
    }
    
private var brain = CalculatorBrain()
    
    @IBAction func PerformOperation(_ sender: UIButton) {
        if userIsInTheMiddleOfTyping{
                  brain.setOperand(DisplayValue)
                  userIsInTheMiddleOfTyping = false
              }
              
              if let mathematicalSymbol = sender.currentTitle{
                  brain.performOperation(mathematicalSymbol)
              }
              
              if let result = brain.result{
                  DisplayValue = result
              }


    }
    
}

