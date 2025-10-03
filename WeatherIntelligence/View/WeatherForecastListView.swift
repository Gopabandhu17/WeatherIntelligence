//
//  ContentView.swift
//  WeatherIntelligence
//
//  Created by Gopabandhu Dash on 29/09/25.
//

import SwiftUI

struct WeatherForecastListView: View {
    private var generator = WeatherForecastGenerator()
    
    var body: some View {
        NavigationView {
            List(generator.forecasts) { forecast in
                HStack {
                    HStack(alignment: .top) {
                        if let dateTime = forecast.dateTime {
                            Text(dateTime)
                                .font(.headline)
                        }
                        if let description = forecast.description {
                            Image(systemName: getImageName(for: description))
                                .resizable()
                                .frame(width: 20, height: 20)
                                .foregroundStyle(Color.blue)
                        }
                    }
                    
                    Spacer()
                    
                    if let minTemp = forecast.minTemp,
                       let maxTemp = forecast.maxTemp {
                        Text("\(minTemp)°C - \(maxTemp)°C")
                            .font(.title3)
                    }
                }
                .padding(.vertical, 4)
            }
            .navigationTitle("5-Day Forecast")
            .task {
                try? await generator.getUserLocation()
            }
        }
    }
    
    private func getImageName(for description: String) -> String {
        switch description {
            case "Clear": return "sun.max.fill"
            case "Clouds": return "cloud.fill"
            case "Rain": return "cloud.rain.fill"
            case "Drizzle": return "cloud.drizzle.fill"
            case "Thunderstorm": return "cloud.bolt.rain.fill"
            case "Snow": return "snow"
            case "Mist", "Fog": return "cloud.fog.fill"
            case "Smoke", "Ash": return "smoke.fill"
            case "Haze", "Sand": return "sun.haze.fill"
            case "Squall": return "wind"
            case "Tornado": return "tornado"
            default: return "questionmark"
        }
    }
}


#Preview {
    WeatherForecastListView()
}
