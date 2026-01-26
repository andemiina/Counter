
import UIKit

//MARK: - ViewController

final class ViewController: UIViewController {
    
    //MARK: - IBOutlets
    
    @IBOutlet weak var counterLabel: UILabel!
    @IBOutlet weak var increaseButton: UIButton!
    @IBOutlet weak var decreaseButton: UIButton!
    @IBOutlet weak var resetButton: UIButton!
    @IBOutlet weak var logTextView: UITextView!
    
    //MARK: - Properties
    
    private var counter: Int = 0
    
    
    private var dateFormatter: DateFormatter {
        let formatter = DateFormatter()
        formatter.dateStyle = .short
        formatter.timeStyle = .medium
        formatter.locale = Locale(identifier: "ru_Ru")
        return formatter
    }
    
    //MARK: - Lifecycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        updateCounterLabel()
    }
    
    //MARK: - Actions
    
   
    @IBAction func didTapIncreaseButton(_ sender: Any) {
        counter += 1
        logChange("+ 1")
        updateCounterLabel()
    }
    
    @IBAction func didTapDecreaseButton(_ sender: Any) {
        if counter > 0 {
            counter -= 1
            logChange("- 1")
        } else {
            logMessage("Попытка уменьшить значение счетчика ниже 0")
        }
        updateCounterLabel()
    }
    
    @IBAction func didTapResetButton(_ sender: Any) {
        counter = 0
        logMessage("Значение сброшено")
        updateCounterLabel()
    }
    
    //MARK: - Private Methods
    private func updateCounterLabel() {
        counterLabel.text = "\(counter)"
    }
    
    private func logChange( _ change: String) {
        let now = dateFormatter.string(from: Date())
        logTextView.text += "\n[\(now)] Значение изменено на \(change)"
    }
    
    private func logMessage(_ message: String) {
        let now = dateFormatter.string(from: Date())
        logTextView.text += "\n[\(now)] \(message)"
    }
}
