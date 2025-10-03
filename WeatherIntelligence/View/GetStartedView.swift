//
//  GetStartedView.swift
//  WeatherIntelligence
//
//  Created by Gopabandhu Dash on 30/09/25.
//

import SwiftUI
import CoreLocation

struct GetStartedView: View {
    
    private let locationManager = CLLocationManager()
    @State private var location: CLLocation?
    
    init() {}
    
    func getUserLocation() async throws {
        locationManager.requestWhenInUseAuthorization()
        if let location = locationManager.location {
            withAnimation {
                self.location = location
            }
        }
    }
    
    var body: some View {
        if let location = self.location {
            ForecastView(location: location)
                .transition(.opacity.combined(with: .symbolEffect))
        } else {
            VStack(spacing: .zero) {
                Text("Discover The Weather In Your City")
                    .tracking(3)
                    .font(.title)
                    .bold()
                    .multilineTextAlignment(.center)
                    .foregroundStyle(Color.white)
                    .padding(.horizontal, 25)
                
                Spacer()
                
                VStack(spacing: 24) {
                    Image(systemName: "cloud.bolt.rain.fill")
                        .resizable()
                        .frame(width: 200, height: 200)
                        .foregroundStyle(Color.orange)
                    
                    Text("Get to know your weather maps and forecasts in real-time.")
                        .tracking(2)
                        .font(.body)
                        .multilineTextAlignment(.center)
                        .bold()
                        .foregroundStyle(Color.white)
                        .padding(.horizontal, 25)
                }
                
                Spacer()
                Spacer()
                
                Button {
                    Task {
                        try? await getUserLocation()
                    }
                } label: {
                    RoundedRectangle(cornerRadius: 15)
                        .fill(Color.orange)
                        .overlay {
                            Text("GET STARTED")
                                .font(.title3)
                                .bold()
                                .foregroundStyle(Color.white)
                        }
                        .frame(height: 55)
                }
                .padding(.horizontal, 25)
            }
            .padding(.vertical, 50)
            .frame(maxWidth: .infinity)
            .background(Color.black)
        }
    }
}

#Preview {
    GetStartedView()
}
