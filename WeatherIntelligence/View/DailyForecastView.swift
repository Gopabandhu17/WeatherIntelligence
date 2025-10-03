//
//  DailyForecastView.swift
//  WeatherIntelligence
//
//  Created by Gopabandhu Dash on 01/10/25.
//

import SwiftUI

struct DailyForecastView: View {
    
    @State private var selectedOption = 0
    var forecast: DailyForecast.PartiallyGenerated?
    
    init(_ forecast: DailyForecast.PartiallyGenerated?) {
        self.forecast = forecast
        self.configureSegmentedView()
    }
    
    private func configureSegmentedView() {
        let appearance = UISegmentedControl.appearance()
        // Selected background
        appearance.selectedSegmentTintColor = UIColor.systemOrange
        // Control background (this becomes the "deselected segment" color)
        appearance.backgroundColor = UIColor.white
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
    
    var body: some View {
        
        VStack(spacing: .zero) {
//            Picker("", selection: $selectedOption) {
//                Text("Daily")
//                    .tag(0)
//                Text("Weekly")
//                    .tag(1)
//                
//            }
//            .pickerStyle(.segmented)
//            .padding(.vertical)
//            .padding(.horizontal)
            
            if selectedOption == 0 {
                GeometryReader { proxy in
                    ScrollView {
                        VStack(spacing: .zero) {
                            
                            Spacer()
                            
                            HStack(alignment: .bottom, spacing: 16) {
                                if let maxTemp = forecast?.maxTemp {
                                    VStack(alignment: .center, spacing: .zero) {
                                        Text("\(maxTemp)°")
                                        Text("High")
                                    }
                                    .font(.system(size: 16, weight: .semibold))
                                }
                                
                                if let temp = forecast?.temp {
                                    Text("\(temp)°")
                                        .font(.system(size: 120, weight: .bold))
                                }
                                
                                if let minTemp = forecast?.minTemp {
                                    VStack(alignment: .center, spacing: .zero) {
                                        Text("\(minTemp)°")
                                        Text("Low")
                                    }
                                    .font(.system(size: 16, weight: .semibold))
                                }
                            }
                            
                            Spacer(minLength: 50)
                            
                            VStack(spacing: 16) {
                                if let desc = forecast?.main {
                                    Image(systemName: getImageName(for: desc))
                                        .resizable()
                                        .frame(width: 150, height: 150)
                                        .foregroundStyle(Color.orange)
                                }
                                
                                if let description = forecast?.description {
                                    Text(description)
                                        .font(.system(size: 25, weight: .regular))
                                }
                            }
                            
                            Spacer()
                            Spacer()
                        }
                        .foregroundStyle(Color.white)
                        .frame(minWidth: proxy.size.width, minHeight: proxy.size.height)
                        .padding(.top, 24)
                        
                        //                    ScrollView(.horizontal, showsIndicators: false) {
                        //                        HStack(spacing: 16) {
                        //                            ForEach(1...7, id: \.self) { _ in
                        //                                hourlyView()
                        //                            }
                        //                        }
                        //                        .padding()
                        //                    }
                        //                    .padding(.top, 50)
                    }
                    
                }
            } else {
                WeeklyCardView()
            }
        }
        .background(
            StarFieldView(starCount: 100)
        )
    }
    
    @ViewBuilder
    private func hourlyView() -> some View {
        VStack(spacing: 12) {
            Text("1 AM")
                .font(.system(size: 18))
                .fontWeight(.semibold)
            Image(systemName: "cloud.bolt.rain")
                .resizable()
                .frame(width: 45, height: 45)
                .bold()
                .foregroundStyle(Color.blue)
            Text("19° C")
                .font(.system(size: 18))
                .fontWeight(.semibold)
        }
        .foregroundStyle(Color.black)
        .padding(.horizontal, 12)
        .padding(.vertical, 20)
        .background(
            ZStack {
                RoundedRectangle(cornerRadius: 50)
                    .fill(
                        LinearGradient(colors: [.gray, .orange], startPoint: .topLeading, endPoint: .bottomTrailing)
                    )
                    //.shadow(color: Color.white, radius: 10, x: 0, y: 0)
                RoundedRectangle(cornerRadius: 50)
                    .stroke(Color.white, lineWidth: 2)
            }
        )
    }
}

#Preview {
    // DailyForecastView()
//        .frame(maxWidth: .infinity, maxHeight: .infinity)
//        .background(Color.black)
}
