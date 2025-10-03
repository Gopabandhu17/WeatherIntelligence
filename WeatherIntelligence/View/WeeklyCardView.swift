//
//  WeeklyCardView.swift
//  WeatherIntelligence
//
//  Created by Gopabandhu Dash on 02/10/25.
//

import SwiftUI

struct WeeklyCardView: View {
    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                ForEach(0..<5) { _ in
                    cardView()
                }
            }
            .padding(.vertical, 8)
        }
    }
    
    @ViewBuilder
    private func cardView() -> some View {
        HStack(alignment: .top) {
            VStack(alignment: .leading, spacing: 4) {
                Text("19°")
                    .font(.system(size: 75, weight: .semibold))
                
                HStack {
                    Text("H: 25°")
                    Text("L: 19°")
                }
                .padding(.top, 16)
                Text("Wed, 01 Sep 2025")
            }
            .fontWeight(.semibold)
            
            Spacer()
            
            VStack(spacing: 32) {
                Image(systemName: "cloud.bolt.rain.fill")
                    .resizable()
                    .frame(width: 100, height: 100)
                
                Text("Mostly Clear")
                    .fontWeight(.semibold)
            }
        }
        .foregroundStyle(Color.white)
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 15)
                .fill(Color.black.opacity(0.75))
                .shadow(color: .white, radius: 2)
        )
        .padding(.horizontal)
    }
}

#Preview {
    WeeklyCardView()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(
            Color.black
        )
}
