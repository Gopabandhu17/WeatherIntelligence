//
//  ForecastResponse.swift
//  WeatherIntelligence
//
//  Created by Gopabandhu Dash on 30/09/25.
//

// This struct is getting used to parse API response coming from weather API

struct ForecastResponse: Codable {
    struct Forecast: Codable {
        let dt: Int
        let main: Main
        let weather: [Weather]
        let dt_txt: String
    }
    struct Main: Codable {
        let temp: Double
        let temp_min: Double
        let temp_max: Double
    }
    struct Weather: Codable {
        let description: String
        let icon: String
        let main: String
    }
    let list: [Forecast]
}
