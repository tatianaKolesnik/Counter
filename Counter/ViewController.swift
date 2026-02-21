//
//  ViewController.swift
//  Counter
//
//  Created by Татьяна Черныш on 20.02.2026.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var counterLabel: UILabel!
    
    @IBOutlet weak var counterButton: UIButton!
    var a: Int = 0
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }

    @IBAction func counterTouchUp(_ sender: Any) {
        a += 1
        counterLabel.text = "\(a)"
    }
    
}

