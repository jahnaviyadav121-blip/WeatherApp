//
//  APIService.swift
//  WeatherApp
//
//  Created by Jahnavi K on 26/04/26.
//
import Foundation

class APIService {
    static let shared = APIService()
    
    func fetchWeather(city: String, completion: @escaping (Result<WeatherResponse, Error>) -> Void) {
        
        let apiKey = "723f939a33d1a3dae0274f31d31789a0"
        let urlString = "https://api.openweathermap.org/data/2.5/weather?q=\(city)&appid=\(apiKey)&units=metric"
        
        guard let url = URL(string: urlString) else { return }
        
        URLSession.shared.dataTask(with: url) { data, response, error in
            
            if let error = error {
                completion(.failure(error))
                return
            }
            
           if let httpResponse = response as? HTTPURLResponse,
              
              httpResponse.statusCode != 200 {
               
               let customError = NSError(
                   domain: "",
                   code: httpResponse.statusCode,
                   userInfo: [NSLocalizedDescriptionKey: "City not found"]
               )
               completion(.failure(customError))
               return
           }
            
            guard let data = data else { return }
            
            do {
                let result = try JSONDecoder().decode(WeatherResponse.self, from: data)
                completion(.success(result))
            } catch {
                completion(.failure(error))
            }
        }.resume()
    }
}
