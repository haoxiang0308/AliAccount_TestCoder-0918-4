import UIKit

class MyViewController: UIViewController {
    
    // MARK: - Outlets
    
    // MARK: - Lifecycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        // Additional setup before the view appears
    }
    
    // MARK: - UI Setup
    
    private func setupUI() {
        view.backgroundColor = .systemBackground
        title = "My View Controller"
        
        // Add any UI elements here
        setupNavigationBar()
    }
    
    private func setupNavigationBar() {
        navigationController?.navigationBar.prefersLargeTitles = true
    }
    
    // MARK: - Actions
    
    @objc private func handleAction() {
        // Handle button taps or other actions
    }
    
    // MARK: - Helper Methods
    
    private func updateUI() {
        // Update the UI based on data or state changes
    }
}