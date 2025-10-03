import FoundationModels
import SwiftUI

@MainActor
@Observable
final class WeatherForecastTool: Tool {
    
    private struct Constants {
        static let apiKey = "931bddd636f685e6dc81c3cf98d11797"
    }
    
    let name: String = "weatherForecast"
    let description: String = "Finds the weather forecast for a given latitude and longitude for 5 days."
    
    private let lat: Double
    private let long: Double
    
    init(lat: Double, long: Double) {
        self.lat = lat
        self.long = long
    }
    
    @Generable
    struct Arguments {
        @Guide(description: "This is the location to look up for.")
        let lat: Double
        let long: Double
    }
    
    func call(arguments: Arguments) async throws -> [TrimForecast]? {
        let result = await fetchWeatherData(lat: arguments.lat, lon: arguments.long)
        switch result {
        case .success(let data):
            return data
        case .failure:
            return nil
        case .none:
            return nil
        }
    }
}

extension WeatherForecastTool {
    func fetchWeatherData(lat: Double, lon: Double) async -> Result<[TrimForecast], Error>? {
        let urlString = "https://api.openweathermap.org/data/2.5/forecast?lat=\(lat)&lon=\(lon)&appid=\(Constants.apiKey)&units=metric"
        
        guard let url = URL(string: urlString) else { return nil }
        
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            let response = try JSONDecoder().decode(ForecastResponse.self, from: data)
            
            let trimmedResponse = response.list.map {
                TrimForecast(
                    date: convertDateString($0.dt_txt) ?? $0.dt_txt,
                    temperature: $0.main.temp,
                    minTemp: $0.main.temp_min,
                    maxTemp: $0.main.temp_max,
                    main: $0.weather.first?.main ?? "",
                    description: $0.weather.first?.description ?? ""
                )
            }
            return .success(trimmedResponse)
        } catch {
            return .failure(error)
        }
    }
    
    // "E, d MMM yyyy HH:mm"
    private func convertDateString(_ dateString: String,
                                   fromFormat: String = "yyyy-MM-dd HH:mm:ss",
                                   toFormat: String = "E, d MMM yyyy HH:mm") -> String? {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX") // safer for parsing
        
        // Input format
        formatter.dateFormat = fromFormat
        guard let date = formatter.date(from: dateString) else {
            return nil
        }
        
        // Output format
        formatter.dateFormat = toFormat
        return formatter.string(from: date)
    }
}
