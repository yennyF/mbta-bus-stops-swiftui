//
//
//  ContentView.swift
//  BusStops
//
//  Created by Yenny on 12/3/26.
//

import SwiftUI

struct SplashLayer: View {
    @State private var opacity: Double = 0.0
    let foreground: Color
    let background: Color

    var body: some View {
        VStack(spacing: 10) {
            HStack(alignment: .firstTextBaseline, spacing: 0) {
                Text("bus")
                    .font(.custom("BodoniModa-Italic", size: 48))
                Text("STOPS")
                    .font(.custom("BodoniModa-Regular", size: 45))
            }
            Text("Listing Bus Stops Near You")
                .font(.system(size: 17))
                .opacity(opacity)
        }
        .foregroundStyle(foreground)
        .padding(.horizontal, 24)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(background)
        .onAppear {
            withAnimation(
                .easeOut(duration: WelcomeAnimation.duration).delay(WelcomeAnimation.delay)
            ) {
                opacity = 1
            }
        }
    }
}

#Preview {
    SplashLayer(foreground: .black, background: .white)
}
