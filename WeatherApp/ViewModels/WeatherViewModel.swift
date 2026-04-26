//
//  WeatherViewModel.swift
//  WeatherApp
//
//  Created by Jahnavi K on 26/04/26.
//
import Foundation
class WeatherViewModel {
    
    var weather: WeatherResponse?
    var isLoading = false
    var error: String?
    
    var onUpdate: (() -> Void)?
    
    private let favKey = "favorites"
    
    func fetch(city: City) {
        isLoading = true
        onUpdate?()
        
        let encodedCity = city.name.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? city.name
        
        APIService.shared.fetchWeather(city: encodedCity) { [weak self] result in
            guard let self = self else { return }
            
            DispatchQueue.main.async {
                self.isLoading = false
                
                switch result {
                case .success(let data):
                    self.weather = data
                    self.saveCache(city: city.name, data: data)
                    
                case .failure:
                    if let cached = self.getCache(city: city.name) {
                        self.weather = cached
                    } else {
                        self.error = "Failed to load data"
                    }
                }
                
                self.onUpdate?()
            }
        }
    }
    
    // MARK: - Favorites
    func toggleFavorite(city: String) {
        var favs = getFavorites()
        
        if favs.contains(city) {
            favs.remove(city)
        } else {
            favs.insert(city)
        }
        
        UserDefaults.standard.set(Array(favs), forKey: favKey)
        NotificationCenter.default.post(name: .favoriteUpdated, object: nil)

        
        onUpdate?()   // 🔥 important to refresh UI
    }
    
    func isFavorite(city: String) -> Bool {
        getFavorites().contains(city)
    }
    
    private func getFavorites() -> Set<String> {
        Set(UserDefaults.standard.stringArray(forKey: favKey) ?? [])
    }
    
    // MARK: - Cache
    private func saveCache(city: String, data: WeatherResponse) {
        let key = "weather_\(city)"
        if let encoded = try? JSONEncoder().encode(data) {
            UserDefaults.standard.set(encoded, forKey: key)
        }
    }
    
    private func getCache(city: String) -> WeatherResponse? {
        let key = "weather_\(city)"
        if let data = UserDefaults.standard.data(forKey: key),
           let decoded = try? JSONDecoder().decode(WeatherResponse.self, from: data) {
            return decoded
        }
        return nil
    }
}
