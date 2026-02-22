//
//  ViewController.swift
//  Counter
//
//  Created by Татьяна Черныш on 20.02.2026.
//

import UIKit



class ViewController: UIViewController {

    var date = Date()
   
    @IBOutlet weak var historyText: UITextView!
    @IBOutlet weak var resetButton: UIButton!
    @IBOutlet weak var counterLabel: UILabel!
    
    @IBOutlet weak var minusButton: UIButton!
    @IBOutlet weak var counterButton: UIButton!
    var a: Int = 0
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }

    @IBAction func counterTouchUp(_ sender: Any) {
        a += 1
        counterLabel.text = "\(a)"
        historyText.text.append("\n\(date.formatted(date: .numeric, time: .shortened)):\nЗначение изменено на +1")
    }
    
    @IBAction func minusTouchUp(_ sender: Any) {
        
        if a == 0 {
            historyText.text.append("\n \(date.formatted(date: .numeric, time: .shortened)): \nПопытка уменьшить значение счетсчика ниже 0")
        } else {
        a -= 1
        counterLabel.text = "\(a)"
            historyText.text.append("\n\(date.formatted(date: .numeric, time: .shortened)):\nЗначение изменено на -1")
        }
    }
    @IBAction func resetTouchUp(_ sender: Any) {
        a = 0
        counterLabel.text = "\(a)"
        historyText.text.append("\n\(date.formatted(date: .numeric, time: .shortened)):\nЗначение сброшено")
    }
}

