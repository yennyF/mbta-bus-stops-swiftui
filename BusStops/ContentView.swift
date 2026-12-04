//
//  ContentView.swift
//  BusStops
//
//  Created by Yenny on 12/3/26.
//

import SwiftUI

private let animationDelay: Double = 0.5
private let animationDuration: Double = 1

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
                .easeOut(duration: animationDuration).delay(animationDelay)
            ) {
                opacity = 1
            }
        }
    }
}

struct EnterButton: View {
    @State private var opacity: Double = 0.0
    @State private var bgOpacity: Double = 0.0

    var body: some View {
        Button("ENTER") {}
            .buttonStyle(BlockButtonStyle(bgOpacity: bgOpacity))
            .padding(.horizontal, 42)
            .opacity(opacity)
            .onAppear {
                withAnimation(.easeOut(duration: animationDuration).delay(animationDelay)) {
                    opacity = 1
                }
                withAnimation(
                    .bouncy(duration: animationDuration).delay(animationDelay)
                ) {
                    bgOpacity = 0.5
                }
            }
    }
}

struct ContentView: View {
    @State private var scaleX: CGFloat = 1

    var body: some View {
        ZStack {
            SplashLayer(foreground: .black, background: .white)  // bottom
            SplashLayer(foreground: .white, background: .black)  // top
                .mask {  // cut in half the top layer
                    Rectangle()
                        .scaleEffect(x: scaleX, y: 1.0, anchor: .leading)
                        .animation(
                            .easeOut(duration: 1).delay(animationDelay),
                            value: scaleX
                        )
                        .ignoresSafeArea()
                        .onAppear {
                            scaleX = 0.5
                        }
                }

        }
        .safeAreaInset(edge: .bottom) {
            EnterButton()
        }

    }
}

#Preview {
    ContentView()
}
