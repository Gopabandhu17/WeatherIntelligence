//
//  TrimForecast.swift
//  WeatherIntelligence
//
//  Created by Gopabandhu Dash on 30/09/25.
//
import FoundationModels

// This struct is to provide trim data of forecast response to foundation models - because passing the api response as it to foundation models was creating issue because of its length
// This is getting used for Tool Calling in WeatherForecastTool

@Generable
struct TrimForecast: Codable {
    let date: String
    let temperature: Double
    let minTemp: Double
    let maxTemp: Double
    let main: String
    let description: String
}
