//
//  CaculatorBrain.swift
//  BMI-Calculator-LayoutPractice
//
//  Created by Amir on 21.11.26.
//  Copyright © 2026 App Brewery. All rights reserved.
//

import Foundation
import UIKit


struct CaculatorBrain {
    var bmiNumber:Float = 0
    var bmi : BMI?
    
    mutating func caculateBmi (weight:Float,height:Float){
        bmiNumber = round(weight/(height*height)*10)/10
        
        if bmiNumber ?? 0 < 18.5 {
            bmi = BMI(value: bmiNumber, advice: "Eat more pies", color: .blue)
        }
        else if bmiNumber ?? 0 < 24.9 {
            bmi = BMI(value: bmiNumber, advice: "Fit as a fidle", color: .green)        }
        else if bmiNumber ?? 0 > 24.9 {
            bmi = BMI(value: bmiNumber, advice: "Eat less pies", color: .red)        }
    }
    func getColor()-> UIColor{
        return bmi?.color ?? 
    }
    
    func getAdvice()-> String{
        return bmi?.advice ?? "Done!"
    }
    
    
    
}
