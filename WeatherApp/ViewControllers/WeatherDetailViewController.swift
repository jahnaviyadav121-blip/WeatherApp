//
//  WeatherDetailViewController.swift
//  WeatherApp
//
//  Created by Jahnavi K on 26/04/26.
//

import UIKit

class WeatherDetailViewController: UIViewController {
    
    private let vm = WeatherViewModel()
    private let city: City
    
    private let label = UILabel()
    private let loader = UIActivityIndicatorView(style: .large)
    
   
    private var favButton: UIBarButtonItem!
    
    init(city: City) {
        self.city = city
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) { fatalError() }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        title = city.name
        view.backgroundColor = .white
        
        setupUI()
        setupNavBar()
        bind()
        
        vm.fetch(city: city)
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        updateFavUI()
    }
    
    // MARK: - UI Setup
    private func setupUI() {
        label.frame = CGRect(x: 20, y: 150, width: view.frame.width - 40, height: 200)
        label.numberOfLines = 0
        label.textAlignment = .center
        
        loader.center = view.center
        
        view.addSubview(label)
        view.addSubview(loader)
    }
    
    private func setupNavBar() {
        favButton = UIBarButtonItem(
            image: UIImage(systemName: "heart"),
            style: .plain,
            target: self,
            action: #selector(toggleFav)
        )
        favButton.tintColor = .red
        
        navigationItem.rightBarButtonItem = favButton
        
        updateFavUI()
    }
    
    // MARK: - Binding
    private func bind() {
        vm.onUpdate = { [weak self] in
            guard let self = self else { return }
            
            if self.vm.isLoading {
                self.loader.startAnimating()
            } else {
                self.loader.stopAnimating()
            }
            
            if let w = self.vm.weather {
                self.label.text = """
                🌍 \(w.name), \(w.sys.country)
                
                🌡 Temp: \(Int(w.main.temp))°C
                💧 Humidity: \(w.main.humidity)%
                🌥 \(w.weather.first?.description ?? "")
                
                🌬 Wind: \(w.wind.speed)
                📍 Lat: \(w.coord.lat), Lon: \(w.coord.lon)
                """
            } else if let err = self.vm.error {
                self.label.text = err
            }
            
            self.updateFavUI()
        }
    }
    
    // MARK: - Favorite Logic
    @objc private func toggleFav() {
        vm.toggleFavorite(city: city.name)
        updateFavUI()
    }
    
    private func updateFavUI() {
        let isFav = vm.isFavorite(city: city.name)
        let imageName = isFav ? "heart.fill" : "heart"
        
        favButton.image = UIImage(systemName: imageName)
    }
}
