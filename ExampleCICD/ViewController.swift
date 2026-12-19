//
//  ViewController.swift
//  ExampleCICD
//
//  Created by Gurpreet Singh Oberoi on 26/07/25.
//

import UIKit

class ViewController: UIViewController {

    var viewModel = CalculatorViewModel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        print("feature-2")
        print("modified by collaborator")
        print("modified by Me")
        
        print("5 + 4 = \(viewModel.add(val1: 5, val2: 4))")

        // Do any additional setup after loading the view.
        print("feature 1")
    }


}

