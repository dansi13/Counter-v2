//
//  ViewController.swift
//  Counter
//
//  Created by Daniil Sivachenko on 25.06.2026.
//

import UIKit

class ViewController: UIViewController {
    
    @IBOutlet weak var counterLabel: UILabel!
    @IBOutlet weak var textLabel: UITextView!
    var counter = 0
    let dateFormatter = DateFormatter()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        dateFormatter.dateFormat = "dd.MM.yyyy HH:mm:ss"
    }

    @IBAction func plusTapped(_ sender: Any) {
        let dateString = dateFormatter.string(from: Date())
        counter += 1
        counterLabel.text = String(counter)
        textLabel.text += "\n \(dateString): значение изменено на +1"
        let bottom = NSRange(location: textLabel.text.count - 1, length: 1)
        textLabel.scrollRangeToVisible(bottom)
    }
    
    @IBAction func minusTapped(_ sender: Any) {
        let dateString = dateFormatter.string(from: Date())
        if counter > 0 {
            counter -= 1
            counterLabel.text = String(counter)
            textLabel.text += "\n \(dateString): значение изменено на -1"
        } else {
            textLabel.text += "\n\(dateString): попытка уменьшить значение счётчика ниже 0"
        }
        let bottom = NSRange(location: textLabel.text.count - 1, length: 1)
        textLabel.scrollRangeToVisible(bottom)
    }
    
    @IBAction func zeroTapped(_ sender: Any) {
        let dateString = dateFormatter.string(from: Date())
        counter = 0
        counterLabel.text = String(counter)
        textLabel.text += "\n \(dateString): значение сброшено"
        let bottom = NSRange(location: textLabel.text.count - 1, length: 1)
        textLabel.scrollRangeToVisible(bottom)
    }
    
}

