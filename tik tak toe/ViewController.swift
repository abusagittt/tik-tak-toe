//
//  ViewController.swift
//  tik tak toe
//
//  Created by arkhat on 02.04.2026.
//



import UIKit

class ViewController: UIViewController {
    
    var player = 1
    var arrayBoard = [0,0,0,0,0,0,0,0,0]
    var winArray = [[0,1,2],[3,4,5],[6,7,8],[0,3,6],[1,4,7],[2,5,8],[0,4,8],[2,4,6]]
    
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    @IBAction func game(_ sender: UIButton) {
        print(sender.tag)
        
        if arrayBoard[sender.tag - 1] != 0 {
            return
        }
        
        if player == 1 {
            sender.setBackgroundImage(UIImage(named: "x"), for: .normal)
            arrayBoard[sender.tag - 1] = 1  // ✅ запоминаем ход X
            player = 2
        } else {
            sender.setBackgroundImage(UIImage(named: "o"), for: .normal)
            arrayBoard[sender.tag - 1] = 2  // ✅ запоминаем ход O
            player = 1
        }
        
      
        for win in winArray {
            if arrayBoard[win[0]] == arrayBoard[win[1]] &&
               arrayBoard[win[1]] == arrayBoard[win[2]] &&
               arrayBoard[win[2]] == 1 {
                showAlert(title: "X победил! 🎉")
                return
            }
        }
        
        
        for win in winArray {
            if arrayBoard[win[0]] == arrayBoard[win[1]] &&
               arrayBoard[win[1]] == arrayBoard[win[2]] &&
               arrayBoard[win[2]] == 2 {
                showAlert(title: "O победил! 🎉")
                return
            }
        }
        
        
        if !arrayBoard.contains(0) {
            showAlert(title: "Ничья! 🤝")
            return
        }
    }
    
    // Функция показа алерта
    func showAlert(title: String) {
        let alert = UIAlertController(title: title, message: nil, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Начать заново", style: .default, handler: {
            _ in self.clearBoard() 
        }))
        present(alert, animated: true)
    }
    
   
    func clearBoard() {
        arrayBoard = [0,0,0,0,0,0,0,0,0]
        player = 1
        for i in 0...8 {
            let button = view.viewWithTag(i + 1) as! UIButton
            button.setBackgroundImage(nil, for: .normal)
        }
    }
}



