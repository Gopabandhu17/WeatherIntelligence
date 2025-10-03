import SwiftUI

fileprivate struct Star: Identifiable {
    let id = UUID()
    let x: CGFloat
    let y: CGFloat
    let size: CGFloat
    let twinkleDelay: Double
    let twinkleDuration: Double
    let driftX: CGFloat
    let driftY: CGFloat
    let minOpacity: Double
}

struct StarFieldView: View {
    let starCount: Int
    let twinkleRange: ClosedRange<Double> = 1.0...3.0
    
    // Small but visible drops
    let minStarSize: CGFloat = 3.0
    let maxStarSize: CGFloat = 8.0
    
    @State private var stars: [Star] = []
    @State private var animate = false
    
    init(starCount: Int = 150) {
        self.starCount = starCount
    }
    
    var body: some View {
        GeometryReader { geo in
            ZStack {
                Color.black.ignoresSafeArea()
                
                ForEach(stars) { star in
                    Image(systemName: "star.fill")
                        .resizable()
                        .scaledToFit()
                        .frame(width: star.size, height: star.size)
                        .foregroundColor(.blue)
                        .position(x: star.x * geo.size.width, y: star.y * geo.size.height)
                        .opacity(animate ? 1.0 : star.minOpacity)
                        .shadow(color: .white.opacity(0.8), radius: star.size * 0.4)
                        .offset(x: animate ? star.driftX : -star.driftX,
                                y: animate ? star.driftY : -star.driftY)
                        .animation(
                            Animation.spring(duration: star.twinkleDuration)
                                .repeatForever(autoreverses: true)
                                .delay(star.twinkleDelay),
                            value: animate
                        )
                        .animation(
                            Animation.easeInOut(duration: star.twinkleDuration * 1.8)
                                .repeatForever(autoreverses: true)
                                .delay(star.twinkleDelay / 1.5),
                            value: animate
                        )
                }
            }
            .onAppear {
                if stars.isEmpty {
                    stars = generateStars(in: geo.size, count: starCount)
                }
                DispatchQueue.main.async {
                    animate = true
                }
            }
            .onChange(of: geo.size) { newSize in
                if !stars.isEmpty {
                    stars = generateStars(in: newSize, count: starCount)
                }
            }
        }
    }
    
    private func generateStars(in size: CGSize, count: Int) -> [Star] {
        var result: [Star] = []
        result.reserveCapacity(count)
        
        for _ in 0..<count {
            let x = CGFloat.random(in: 0...1)
            let y = CGFloat.random(in: 0...1)
            let sizeValue = CGFloat.random(in: minStarSize...maxStarSize)
            
            let twinkleDuration = Double.random(in: twinkleRange)
            let twinkleDelay = Double.random(in: 0...3)
            
            let driftX = CGFloat.random(in: -4...4)
            let driftY = CGFloat.random(in: -2...2)
            
            let minOpacity = Double.random(in: 0.2...0.6)
            
            let star = Star(
                x: x,
                y: y,
                size: sizeValue,
                twinkleDelay: twinkleDelay,
                twinkleDuration: twinkleDuration,
                driftX: driftX,
                driftY: driftY,
                minOpacity: minOpacity
            )
            result.append(star)
        }
        return result
    }
}
