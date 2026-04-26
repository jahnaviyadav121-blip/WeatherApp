import UIKit

class CityListViewController: UIViewController {
    
    private let tableView = UITableView()
    private let vm = CityListViewModel()
    private let weatherVM = WeatherViewModel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        title = "Cities"
        view.backgroundColor = .white
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "Cell")
        
        setupTableView()
        setupNotification()
    }
    
    // MARK: - Setup UI
    private func setupTableView() {
        tableView.frame = view.bounds
        tableView.dataSource = self
        tableView.delegate = self
        
        view.addSubview(tableView)
    }
    
    // MARK: - Notification for sync
    private func setupNotification() {
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(refreshFavorites),
            name: .favoriteUpdated,
            object: nil
        )
    }
    
    @objc private func refreshFavorites() {
        tableView.reloadData()
    }
    
    deinit {
        NotificationCenter.default.removeObserver(self)
    }
}

// MARK: - UITableView DataSource & Delegate
extension CityListViewController: UITableViewDataSource, UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        vm.cities.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = tableView.dequeueReusableCell(withIdentifier: "Cell", for: indexPath)
        
        let city = vm.cities[indexPath.row]
        cell.textLabel?.text = city.name
        
        let button = UIButton(type: .system)
        button.frame = CGRect(x: 0, y: 0, width: 30, height: 30)
        button.tag = indexPath.row
        
        
        
        let isFav = weatherVM.isFavorite(city: city.name)
        
        let imageName = isFav ? "heart.fill" : "heart"
        
        button.setImage(UIImage(systemName: imageName), for: .normal)
        button.tintColor = .red
        
        button.addTarget(self, action: #selector(favTapped(_:)), for: .touchUpInside)
        
        cell.accessoryView = button
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let city = vm.cities[indexPath.row]
        
        navigationController?.pushViewController(
            WeatherDetailViewController(city: city),
            animated: true
        )
    }
}

// MARK: - Actions
extension CityListViewController {
    
    @objc private func favTapped(_ sender: UIButton) {
        let city = vm.cities[sender.tag]
        animateHeart(sender)
        
        // Toggle favorite
        weatherVM.toggleFavorite(city: city.name)
        
        let indexPath = IndexPath(row: sender.tag, section: 0)
        tableView.reloadRows(at: [indexPath], with: .none)
    }
    
    private func animateHeart(_ button: UIButton) {
        
        button.alpha = 0.5
        button.transform = CGAffineTransform(scaleX: 0.7, y: 0.7)
        
        UIView.animate(withDuration: 0.3,
                       delay: 0,
                       usingSpringWithDamping: 0.5,
                       initialSpringVelocity: 2,
                       options: [],
                       animations: {
            button.alpha = 1.0
            button.transform = .identity
        })
    }
}

