//
//  PDetailsViewController.swift
//  AmongUs
//
//  Created by Karim Feki on 29/10/2025.
//

import UIKit
import CoreData

class PDetailsViewController: UIViewController {
    
    // Variables
    var playerName: String?
    var playerColor: String?
    
    // Widgets
    @IBOutlet weak var playerImageView: UIImageView!
    @IBOutlet weak var playerNameLabel: UILabel!
    

    // Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()

        // Set player details
        playerImageView.image = UIImage(named: playerColor!)
        playerNameLabel.text = playerName
        
        // navigation bar title
        self.title = playerName
    }
    
    // Methods
    func ifExistMethod() -> Bool {
        
        var exists = false
        
        // Core Data fetch request to check if player exists
        let appDelegate = UIApplication.shared.delegate as! AppDelegate
        let persistentContainer = appDelegate.persistentContainer
        let managedContext = persistentContainer.viewContext
        
        // Create fetch request
        let fetchRequest = NSFetchRequest<NSManagedObject>(entityName: "User")
        let predicate = NSPredicate(format: "username == %@", playerName!)
        fetchRequest.predicate = predicate
        
        // Execute fetch request
        do {
            let results = try managedContext.fetch(fetchRequest)
            if results.count > 0 {
                exists = true
            } else {
                exists = false
            }
        } catch {
            print("Failed to fetch player: \(error)")
            exists = false
        }
        
        return exists
    }
    
    func addPlayer() {
        
        // Core Data save new player
        let appDelegate = UIApplication.shared.delegate as! AppDelegate
        let persistentContainer = appDelegate.persistentContainer
        let managedContext = persistentContainer.viewContext
        
        // Create new managed object
        let entityDescription = NSEntityDescription.entity(forEntityName: "User", in: managedContext)!
        let object = NSManagedObject(entity: entityDescription, insertInto: managedContext)
        
        // Set values
        object.setValue(playerName, forKey: "username")
        object.setValue(playerColor, forKey: "color")
        
        // Save context
        do {
            try managedContext.save()
            alertMethod(title: "Player added", message: "Player \(playerName!) added successfully.")
        } catch {
            alertMethod(title: "Failed to save player", message: "Failed to save player \(playerName!).")
            print("Failed to save player: \(error)")
        }
    }
    
    func alertMethod(title: String, message: String) {
        // Create Alert
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        let okAction = UIAlertAction(title: "OK", style: .cancel, handler: nil)
        alert.addAction(okAction)
        self.present(alert, animated: true, completion: nil)
    }
    
    // Actions
    @IBAction func markAsSuspectedAction(_ sender: Any) {
        if !ifExistMethod() {
            addPlayer()
            self.alertMethod(title: "Success", message: "Player marked as suspected!")
        }
        else {
            self.alertMethod(title: "Error", message: "Player already suspected!")
        }
    }
    
    

}
