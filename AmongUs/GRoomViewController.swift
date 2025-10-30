//
//  GRoomViewController.swift
//  AmongUs
//
//  Created by Karim Feki on 29/10/2025.
//

import UIKit
import CoreData

class GRoomViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {
    
    // Variables
    var username: String?
    var players = ["Hu5tl3r", "MC_Killer", "CR7", "Not_Impostor", "BabyShark", "AKINFENWA", "DR'Who"]
    var playersColors = ["Red", "Yellow", "Rose", "Red", "Brown", "Purple", "Light-blue"]
    
    // Widgets
    @IBOutlet weak var roomTV: UITableView!
    @IBOutlet weak var helloUserLabel: UILabel!
    
    
    // TableView DataSource Methods
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        // Return the number of players
        return players.count
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        // Dequeue the cell
        let cell = tableView.dequeueReusableCell(withIdentifier: "pCell")
        let contentView = cell?.contentView
        
        // Get the UI elements using their tags
        let playerName = contentView?.viewWithTag(3) as! UILabel
        let playerColor = contentView?.viewWithTag(4) as! UILabel
        let playerImage = contentView?.viewWithTag(2) as! UIImageView

        // Set the data
        playerName.text = players[indexPath.row]
        playerColor.text = playersColors[indexPath.row]
        playerImage.image = UIImage(named: playersColors[indexPath.row])
        
        // Return the cell
        return cell!
    }
    
    // Methods for TableView Delegate
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        performSegue(withIdentifier: "pdSegue", sender: indexPath)
    }
    
    // Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()

        // Set the username label
        helloUserLabel.text = "Hello, " + username!
        
    }
    
    
    // Methods
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Pass data to PDetailsViewController
        if segue.identifier == "pdSegue" {
            let indexPath = sender as! IndexPath
            let destination = segue.destination as! PDetailsViewController
            destination.playerName = players[indexPath.row]
            destination.playerColor = playersColors[indexPath.row]
        }
    }
    
    // Actions
    @IBAction func emAction(_ sender: Any) {
        performSegue(withIdentifier: "emSegue", sender: sender)
    }

}
