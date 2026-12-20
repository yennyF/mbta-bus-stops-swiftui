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
            HStack {
                Text("bus")
                    .font(.custom("BodoniModa-Italic", size: 50))
                Text("STOPS")
                    .font(.custom("BodoniModa-Regular", size: 50))
            }
            .padding(.leading, 18)  // add padding to prevent where the black and white sides meet from appearing within a letter
            Text("Listing Bus Stops Near You")
                .font(.system(size: 18))
                .opacity(opacity)
                .padding(.leading, 34)  // add padding to prevent where the black and white sides meet from appearing within a letter
        }
        .foregroundStyle(foreground)
        .padding(.horizontal, 24)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(background)
        .onAppear {
            withAnimation(
                .easeOut(duration: WelcomeAnimation.duration).delay(
                    WelcomeAnimation.delay
                )
            ) {
                opacity = 1
            }
        }
    }
}
#Preview {
    SplashLayer(foreground: .black, background: .white)
}
