//
//  ViewController.swift
//  Counter
//
//  Created by Анна Демина on 20.01.2026.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet private weak var counterValue: UILabel!
    @IBOutlet private weak var increaseValue: UIButton!
    @IBOutlet private weak var decreaseValue: UIButton!
    @IBOutlet private weak var resetValue: UIButton!
    @IBOutlet private weak var dateInfo: UITextView!
   
    private var counter: Int = 0
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }
    
    private var dateFormatter: DateFormatter {
        let formatter = DateFormatter()
               formatter.dateStyle = .short
               formatter.timeStyle = .medium
               formatter.locale = Locale(identifier: "ru_Ru")
               return formatter
    }
    
    @IBAction func insreaseValue(_ sender: Any) {
        let now = dateFormatter.string(from: Date())
        counter += 1
        counterValue.text = "\(counter)"
        dateInfo.text += "\n[\(now)] Значение изменено на + 1"
    }
    
    @IBAction func decreaseValue(_ sender: Any) {
        let now = dateFormatter.string(from: Date())
        if counter > 0 {
            counter -= 1
            counterValue.text = "\(counter)"
            dateInfo.text += "\n[\(now)] Значение изменено на - 1"
        } else {
            counterValue.text = "\(counter)"
            dateInfo.text += "\n[\(now)] Попытка уменьшить значение счётчика ниже 0"
        }
    }
    
    @IBAction func resetValue(_ sender: Any) {
        let now = dateFormatter.string(from: Date())
        counter = 0
        counterValue.text = "\(counter)"
        dateInfo.text += "\n[\(now)] Значение сброшено"
    }
}

