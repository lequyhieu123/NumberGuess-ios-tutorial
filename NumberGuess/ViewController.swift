//
//  ViewController.swift
//  NumberGuess
//
//  Created by Lindsay Wells on 2/1/18.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var guessField: UITextField!
    @IBOutlet weak var tryCountLabel: UILabel!
    @IBOutlet weak var firstResponseLabel: UILabel!
    @IBOutlet weak var secondResponseLabel: UILabel!

    // game variables
    var secretNumber:Int = 0
    var guessCount:Int = 0
    
    // added to stop guessing after correct
    var gameWon: Bool = false
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        resetGame()
    }

    @IBAction func enterTapped(_ sender: UIButton)
    {
        // stop if already won
        if gameWon == true
        {
            return
        }
        
        if let enteredGuess:Int = Int(guessField.text!)
        {
            print("Guess Entered")
            print(enteredGuess)
            
            if enteredGuess > secretNumber
            {
                // changed message
                firstResponseLabel.text = "Too high - try again!"
            }
            else if enteredGuess < secretNumber
            {
                // changed message
                firstResponseLabel.text = "Too low - try again!"
            }
            
            if (enteredGuess == secretNumber)
            {
                gameWon = true
                
                // exact tutorial alert code
                let alert = UIAlertController(
                    title: "Correct!",
                    message: "You guessed in \(guessCount) tries!",
                    preferredStyle: UIAlertController.Style.alert)
                
                alert.addAction(UIAlertAction(
                    title: "Cool!",
                    style: UIAlertAction.Style.cancel,
                    handler: nil))
                
                self.present(alert, animated: true, completion: nil)
            }
            else
            {
                guessCount = guessCount + 1
                tryCountLabel.text = String(guessCount)
            }
        }
        else
        {
            print("No guess entered")
        }
        
        guessField.text = ""
    }
    
    @IBAction func resetTapped(_ sender: UIButton)
    {
        resetGame()
    }
    
    func resetGame()
    {
        print("The game has been reset...")
        
        // changed range to 0–999
        secretNumber = Int(arc4random() % 1000)
        
        // print secret number (tutorial requirement)
        print("The secret number is \(secretNumber)")
        
        guessCount = 1
        gameWon = false
        
        tryCountLabel.text = String(guessCount)
        firstResponseLabel.text = ""
        secondResponseLabel.text = ""
        guessField.text = ""
    }
}
