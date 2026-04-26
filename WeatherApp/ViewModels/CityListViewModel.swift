//
//  CityListViewModel.swift
//  WeatherApp
//
//  Created by Jahnavi K on 26/04/26.
//

import Foundation

class CityListViewModel {
    
    var cities: [City] = []
    
    init() {
        loadCities()
    }
    
    private func loadCities() {
        let raw = [
            "New%20York",
            "Los%20Angeles",
            "Chicago",
            "Houston",
            "Phoenix",
            "Philadelphia",
            "San%20Antonio",
            "San%20Diego",
            "Dallas",
            "San%20Jose",
            "Austin",
            "Jacksonville",
            "Fort%20Worth",
            "Columbus",
            "Charlotte",
            "San%20Francisco",
            "Indianapolis",
            "Seattle",
            "Denver",
            "Washington",
            "Boston",
            "El%20Paso",
            "Nashville",
            "Detroit",
            "Oklahoma%20City",
            "Portland",
            "Las%20Vegas",
            "Memphis",
            "Louisville",
            "Baltimore",
            "Milwaukee",
            "Albuquerque",
            "Tucson",
            "Fresno",
            "Sacramento",
            "Kansas%20City",
            "Mesa",
            "Atlanta",
            "Omaha",
            "Colorado%20Springs",
            "Raleigh",
            "Miami",
            "Long%20Beach",
            "Virginia%20Beach",
            "Oakland",
            "Minneapolis",
            "Tulsa",
            "Arlington",
            "Tampa",
            "New%20Orleans"
        ]
        
        cities = raw.map {
            City(
                name: $0.replacingOccurrences(of: "%20", with: " ")
            )
        }.sorted { $0.name < $1.name }
    }
}
