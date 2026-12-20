//
//  ResultViewController.swift
//  Tipsy
//
//  Created by Amir on 23.11.26.
//  Copyright © 2026 The App Brewery. All rights reserved.
//
import UIKit

class ResultViewController: UIViewController {
    var share = 0
    var people = 0
    var tip = 0
    @IBOutlet weak var eachPersonShare: UILabel!
    
    @IBOutlet weak var caculationText: UILabel!
    
    
    override func viewDidLoad() {
        eachPersonShare.text = "\(share)"
        caculationText.text = "Split between \(people) people, with \(tip)% tip."
    }
    
    
    
    @IBAction func recaculatePressed(_ sender: UIButton) {
        dismiss(animated: true)
    }
    
}
