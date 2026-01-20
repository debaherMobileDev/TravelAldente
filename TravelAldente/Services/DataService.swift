//
//  DataService.swift
//  TravelAldente
//

import Foundation

class DataService {
    static let shared = DataService()
    
    private init() {}
    
    // MARK: - Smart Suggestions
    
    func getSuggestedAttractions(for destination: String) -> [String] {
        // In a real app, this would make API calls to travel APIs
        // For now, return sample suggestions based on destination
        let attractionsDatabase: [String: [String]] = [
            "paris": ["Eiffel Tower", "Louvre Museum", "Notre-Dame Cathedral", "Arc de Triomphe", "Sacré-Cœur"],
            "london": ["Big Ben", "Tower Bridge", "British Museum", "Buckingham Palace", "London Eye"],
            "tokyo": ["Tokyo Tower", "Senso-ji Temple", "Meiji Shrine", "Shibuya Crossing", "Tokyo Skytree"],
            "new york": ["Statue of Liberty", "Central Park", "Times Square", "Empire State Building", "Brooklyn Bridge"],
            "rome": ["Colosseum", "Vatican City", "Trevi Fountain", "Pantheon", "Spanish Steps"]
        ]
        
        let lowercased = destination.lowercased()
        for (key, attractions) in attractionsDatabase {
            if lowercased.contains(key) {
                return attractions
            }
        }
        
        return ["Explore local museums", "Visit historic sites", "Try local cuisine", "Walk through city center", "Visit parks and gardens"]
    }
    
    func getSuggestedActivities(for destination: String) -> [String] {
        return [
            "Food tour",
            "Walking tour",
            "Museum visit",
            "Local market shopping",
            "Photography walk",
            "Cultural show",
            "Outdoor adventure"
        ]
    }
    
    // MARK: - Currency Conversion
    
    func getExchangeRate(from: String, to: String, completion: @escaping (Double?) -> Void) {
        // In a real app, this would call a currency API
        // For now, return mock data
        let mockRates: [String: Double] = [
            "USD_EUR": 0.85,
            "USD_GBP": 0.73,
            "USD_JPY": 110.0,
            "EUR_USD": 1.18,
            "GBP_USD": 1.37
        ]
        
        let key = "\(from)_\(to)"
        completion(mockRates[key] ?? 1.0)
    }
}

