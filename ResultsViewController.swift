//
//  ResultsViewController.swift
//  BMI-Calculator-LayoutPractice
//
//  Created by Amir on 21.11.26.
//  Copyright © 2026 App Brewery. All rights reserved.
//

import UIKit

class ResultsViewController: UIViewController {
    
    var bmi: Float?
    var advice: String?
    var color: UIColor?
    
    @IBOutlet var backgroundOutlet: UIView!
    
    @IBOutlet weak var bmiValue: UILabel!
    
    @IBOutlet weak var bmiRecommendation: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        bmiValue.text = "\(bmi!)"
        backgroundOutlet.backgroundColor = color
        bmiRecommendation.text = advice
        
        
    }
    
    @IBAction func recaculatePressed(_ sender: UIButton) {
        self.dismiss(animated: true)
    }
    
    /*
     // MARK: - Navigation
     
     // In a storyboard-based application, you will often want to do a little preparation before navigation
     override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
     // Get the new view controller using segue.destination.
     // Pass the selected object to the new view controller.
     }
     */
    
}
