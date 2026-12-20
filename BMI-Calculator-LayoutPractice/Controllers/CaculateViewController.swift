//
//  ViewController.swift
//  BMI-Calculator-LayoutPractice
//
//  Copyright © 2019 App Brewery. All rights reserved.
//

import UIKit

class CaculateViewController: UIViewController {

    @IBOutlet weak var heightSliderOutlet: UISlider!
    @IBOutlet weak var weightSliderOutlet: UISlider!
    
    
    @IBOutlet weak var heightValue: UILabel!
    @IBOutlet weak var weightValue: UILabel!
    
    var caculatorBrain = CaculatorBrain()

    
    @IBAction func heightSlider(_ sender: UISlider) {
        heightValue.text = "\(round(sender.value*100)/100)m"
    }

    @IBAction func weightSlider(_ sender: UISlider) {
        weightValue.text = "\(Int(sender.value)  )Kg"
    }
    
    @IBAction func caculatePressed(_ sender: UIButton) {


        caculatorBrain.caculateBmi(weight: weightSliderOutlet.value, height: heightSliderOutlet.value)
        
        
         performSegue(withIdentifier: "goToResult", sender: self)
    }
    

    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "goToResult"{
            let destinationVC = segue.destination as! ResultsViewController
            destinationVC.bmi = caculatorBrain.bmiNumber
            destinationVC.advice = caculatorBrain.getAdvice()
            destinationVC.color = caculatorBrain.getColor()
        }
    }
}

