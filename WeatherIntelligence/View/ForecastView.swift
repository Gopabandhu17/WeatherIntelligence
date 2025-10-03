//
//  ForecastView.swift
//  WeatherIntelligence
//
//  Created by Gopabandhu Dash on 01/10/25.
//

import SwiftUI
import CoreLocation

struct ForecastView: View {
    
    var location: CLLocation
    @State private var address: String?
    @State private var didClickGenerateForecastReportButton: Bool = false
    
    private var generator = WeatherForecastGenerator()
    
    init(location: CLLocation) {
        self.location = location
    }
    
    var body: some View {
        VStack(spacing: 24) {
            if let address = address {
                Text(address)
                    .font(.title)
                    .bold()
                    .tracking(2)
                    .multilineTextAlignment(.center)
                    .foregroundStyle(Color.white)
            }
            
            if !generator.forecasts.isEmpty {
                DailyForecastView(generator.forecasts.first)
                    .transition(.opacity.combined(with: .slide))
            }
                 
            if !didClickGenerateForecastReportButton {
                Text("Click the Generate Forecast Report to view the weather forecast.")
                    .font(.body)
                    .bold()
                    .tracking(1)
                    .multilineTextAlignment(.center)
                    .foregroundStyle(Color.white)
                    .transition(.opacity.combined(with: .slide))
                    .padding(.horizontal, 16)
            }
            
            Spacer()
            
            if !didClickGenerateForecastReportButton {
                Button {
                    Task {
                        try? await generator.initiateWeatherForecast()
                    }
                    withAnimation {
                        self.didClickGenerateForecastReportButton.toggle()
                    }
                } label: {
                    RoundedRectangle(cornerRadius: 15)
                        .fill(Color.orange)
                        .overlay {
                            Text("GENERATE FORECAST REPORT")
                                .font(.title3)
                                .bold()
                                .tracking(1)
                                .foregroundStyle(Color.white)
                                .padding(.horizontal, 4)
                        }
                        .frame(height: 55)
                }
                .padding(.horizontal, 15)
                .padding(.bottom, 50)
                .transition(.opacity.combined(with: .slide))
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
        .background(
            StarFieldView(starCount: 200)
                // .padding(.horizontal, 0.3)
        )
        .onAppear {
            getAddress(from: location.coordinate.latitude, longitude: location.coordinate.longitude, completion: { self.address = $0 })
        }
        .task {
            try? await generator.setupSession(location: location)
            generator.prewarm()
        }
    }
    
    func getAddress(from latitude: Double, longitude: Double, completion: @escaping (String?) -> Void) {
        let location = CLLocation(latitude: latitude, longitude: longitude)
        let geocoder = CLGeocoder()
        geocoder.reverseGeocodeLocation(location) { placemarks, error in
            if let error = error {
                print("Reverse geocoding failed:", error.localizedDescription)
                completion(nil)
                return
            }
            if let placemark = placemarks?.first {
                // You can customize which part you want:
                let name = placemark.locality       // city
                let state = placemark.administrativeArea
                let country = placemark.country
                let thoroughfare = placemark.thoroughfare  // street
                let subThoroughfare = placemark.subThoroughfare  // street number
                
                // Build a human-readable address:
                let addressParts: [String?] = [
//                    subThoroughfare,
//                    thoroughfare,
                    name,
//                    state,
//                    country
                ]
                let address = addressParts.compactMap { $0 }.joined(separator: ", ")
                completion(address)
            } else {
                completion(nil)
            }
        }
    }
}

#Preview {
    ForecastView(location: CLLocation(latitude: 17.4065, longitude: 78.4772))
}
