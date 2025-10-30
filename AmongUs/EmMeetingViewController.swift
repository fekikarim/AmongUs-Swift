//
//  EmMeetingViewController.swift
//  AmongUs
//
//  Created by Karim Feki on 29/10/2025.
//

import UIKit
import CoreData

class EmMeetingViewController: UIViewController, UICollectionViewDataSource {
    
    // Variables
    var suspects = [String]()
    var suspectColors = [String]()
    
    // Widgets
    @IBOutlet weak var plCollectionView: UICollectionView!
    
    
    // CollectionView DataSource Methods
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return suspects.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "emPlayerCell", for: indexPath)
        let contentView = cell.contentView
        
        let suspectImageView = contentView.viewWithTag(1) as! UIImageView
        let suspectNameLabel = contentView.viewWithTag(2) as! UILabel
        
        suspectNameLabel.text = suspects[indexPath.row]
        suspectImageView.image = UIImage(named: suspectColors[indexPath.row])
        
        return cell
    }
    

    // Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()

        // Fetch suspects from Core Data
        fetchSuspects()
        
    }
    

    // Methods
    func fetchSuspects() {
        
        let appDelegate = UIApplication.shared.delegate as! AppDelegate
        let persistentContainer = appDelegate.persistentContainer
        let managedContext = persistentContainer.viewContext
        
        let fetchRequest = NSFetchRequest<NSManagedObject>(entityName: "User")
        
        do {
            
            let results = try managedContext.fetch(fetchRequest)
            for result in results {
                suspects.append(result.value(forKey: "username") as! String)
                suspectColors.append(result.value(forKey: "color") as! String)
            }
            
        } catch {
            print("Failed to fetch suspects: \(error)")
        }
    }


}
