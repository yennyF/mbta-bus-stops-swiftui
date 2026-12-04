//
//  ContentView.swift
//  BusStops
//
//  Created by Yenny on 12/3/26.
//

import SwiftUI

struct WelcomeView: View {
    @State private var scaleX: CGFloat = 1

    var body: some View {
        ZStack {
            SplashLayer(foreground: .black, background: .white)  // bottom
            SplashLayer(foreground: .white, background: .black)  // top
                .mask {  // cut in half the top layer
                    Rectangle()
                        .scaleEffect(x: scaleX, y: 1.0, anchor: .leading)
                        .ignoresSafeArea()
                }

        }
        .safeAreaInset(edge: .bottom) {
            EnterButton()
        }
        .onAppear {
            withAnimation(
                .easeOut(duration: WelcomeAnimation.duration).delay(
                    WelcomeAnimation.delay
                )
            ) {
                scaleX = 0.5
            }
        }

    }
}

#Preview {
    WelcomeView()
}
