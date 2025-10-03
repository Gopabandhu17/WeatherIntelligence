import SwiftUI
import CoreLocation
import FoundationModels

@MainActor
@Observable
class WeatherForecastGenerator {
    var forecasts: [DailyForecast.PartiallyGenerated] = []
    
    private let locationManager = CLLocationManager()
    private var session: LanguageModelSession = LanguageModelSession()
    private var location: CLLocation?
    
    init() {}
    
    func getUserLocation() async throws {
        locationManager.requestWhenInUseAuthorization()
        if let location = locationManager.location {
            self.location = location
            try await setupSession(location: location)
        }
    }
    
    func setupSession(location: CLLocation) async throws {
        
        self.location = location
        
        let weatherDataTool = WeatherForecastTool(
            lat: location.coordinate.latitude,
            long: location.coordinate.longitude
        )
        let insturctions = Instructions {
            """
            Your job is to get the weather forecast using "WeatherForecastTool" tool.
            Give records in an assending order 5days.
            """
        }
        
        self.session = LanguageModelSession(
            tools: [weatherDataTool],
            instructions: insturctions
        )
    }
    
    func initiateWeatherForecast() async throws {
        guard let location else { return }
        let prompt = Prompt {
            "Generate weather forecast data in \(location) for 5 days."
            "Here is an example of the desired format, but don't copy its content."
            WeatherForecast.exampleWeatherForecastData
        }
        
        /*
        let response = try await session.respond(
            to: prompt,
            generating: ForecastList.self,
            options: GenerationOptions(sampling: .greedy)
        )
        
        self.forecasts = response.content.forecasts
         */
        
        let stream = session.streamResponse(
            to: prompt,
            generating: WeatherForecast.self,
            includeSchemaInPrompt: false,
            options: GenerationOptions(sampling: .greedy)
        )
        
        for try await partialResponse in stream {
            if let forecasts = partialResponse.content.forecasts {
                self.forecasts = forecasts
            }
        }
    }
    
    func prewarm() {
        session.prewarm()
    }
}
