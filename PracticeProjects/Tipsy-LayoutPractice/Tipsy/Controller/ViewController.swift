//
//  ViewController.swift
//  Tipsy
//
//  Copyright © 2019 The App Brewery. All rights reserved.
//

import UIKit

class ViewController: UIViewController {
    
    @IBOutlet weak var splitNumber: UILabel!
    
    
    @IBOutlet weak var zeroPercentageOutlet: UIButton!
    
    @IBOutlet weak var tenPercentageOutlet: UIButton!
    
    @IBOutlet weak var twentyPercentageOutlet: UIButton!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        
    }
    var totalBill = 0
    
    @IBAction func billAmount(_ sender: UITextField) {
        totalBill = Int(sender.text!) ?? 0
        sender.resignFirstResponder()
    }
    
    var peopleNumber  = 2
    @IBAction func splitCounter(_ sender: UIStepper) {
        peopleNumber = Int(sender.value)
        splitNumber.text = "\(peopleNumber)"
    }
    var tipPercentage = 0
    @IBAction func tipSelection(_ sender: UIButton) {
        zeroPercentageOutlet.isSelected = false
        tenPercentageOutlet.isSelected = false
        twentyPercentageOutlet.isSelected = false
        sender.isSelected = true
        if sender.titleLabel?.text! == "10%" {tipPercentage = 10}
        else if sender.titleLabel?.text! == "20%" {tipPercentage = 20}
        else if sender.titleLabel?.text! == "0%" {tipPercentage = 0}
        
        
    }
    
    
    var eachShare = 0
    @IBAction func calculatePressed(_ sender: UIButton) {
        
        
        eachShare = (totalBill+(tipPercentage*totalBill/100))/peopleNumber
        
        performSegue(withIdentifier: "goToResult", sender: self)
        
        
        
        
    }
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "goToResult" {
            let resultVC = segue.destination as? ResultViewController
            resultVC?.people = peopleNumber
            resultVC?.share = eachShare
            resultVC?.tip = tipPercentage
        }
    }
    
}

