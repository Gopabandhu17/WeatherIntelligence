//
//  WeatherForecast.swift
//  WeatherIntelligence
//
//  Created by Gopabandhu Dash on 30/09/25.
//
import FoundationModels
import Foundation

// This struct is getting used for parsing data after receiving response from Foundation Models
// This model is being used to show result in the WeatherForecastListView

@Generable
struct WeatherForecast: Identifiable {
    let id = UUID()
    @Guide(description: "A list of weather forecast data.")
    @Guide(.count(5))
    let forecasts: [DailyForecast]
}

@Generable
struct DailyForecast: Identifiable {
    let id = UUID()
    let dateTime: String
    let temp: Int
    let minTemp: Int
    let maxTemp: Int
    let main: String
    let description: String
}

extension WeatherForecast {
    static let exampleWeatherForecastData = WeatherForecast(
        forecasts: [
            DailyForecast(
                dateTime: "Tue, 30 Sep 2025",
                temp: 17,
                minTemp: 17,
                maxTemp: 22,
                main: "Mostly Cloudy",
                description: "Clouds"
            ),
            DailyForecast(
                dateTime: "Wed, 01 Sep 2025",
                temp: 22,
                minTemp: 22,
                maxTemp: 27,
                main: "Mostly Clear",
                description: "Clear"
            )
        ]
    )
}
