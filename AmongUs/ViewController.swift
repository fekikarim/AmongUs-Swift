//
//  ViewController.swift
//  AmongUs
//
//  Created by Karim Feki on 29/10/2025.
//

import UIKit
import CoreData

class ViewController: UIViewController {
    
    // Variables
    
    var nameListe = ["Hu5tl3r", "MC_Killer", "CR7", "Not_Impostor", "BabyShark", "AKINFENWA", "DR'Who"]
    
    private var selectedColorName: String = "Red" // default value
    
    // Methods
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "grSegue" {
            let destination = segue.destination as! GRoomViewController
            destination.username = aTextField.text
        }
    }


    
    // Widgets
    @IBOutlet weak var characterImageView: UIImageView!
    
    @IBOutlet weak var aTextField: UITextField!
    
    // Actions
    @IBAction func colorBtnTapped(_ sender: UIButton) {
        switch sender.tag
        {
        case 3:
            selectedColorName = "Red"
            characterImageView.image = UIImage(named: "Red")
        case 4:
            selectedColorName = "Yellow"
            characterImageView.image = UIImage(named: "Yellow")
        case 5:
            selectedColorName = "Brown"
            characterImageView.image = UIImage(named: "Brown")
        case 6:
            selectedColorName = "Light-blue"
            characterImageView.image = UIImage(named: "Light-blue")
        case 7:
            selectedColorName = "Orange"
            characterImageView.image = UIImage(named: "Orange")
        case 8:
            selectedColorName = "Purple"
            characterImageView.image = UIImage(named: "Purple")
        case 9:
            selectedColorName = "Rose"
            characterImageView.image = UIImage(named: "Rose")
        default: break
        }
    }

    
    
    @IBAction func aStartBtn(_ sender: Any) {
        
        performSegue(withIdentifier: "grSegue", sender: sender)
        
    }
    
    
    // Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Do any additional setup after loading the view.
        
        // ✅ Default color setup
//        selectedColorName = "Red"
//        characterImageView.image = UIImage(named: "Red")
        
        // ✅ Random default color setup
        let colors = ["Red", "Yellow", "Brown", "Light-blue", "Orange", "Purple", "Rose"]
        if let randomColor = colors.randomElement() {
            selectedColorName = randomColor
            characterImageView.image = UIImage(named: randomColor)
        }
    }


}

