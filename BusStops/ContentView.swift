//
//  ContentView.swift
//  BusStops
//
//  Created by Yenny on 12/3/26.
//

import SwiftUI

struct SplashLayer: View {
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
        }
        .foregroundStyle(foreground)
        .padding(.horizontal, 24)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(background)
    }
}

struct ContentView: View {
    @State private var scaleX: CGFloat = 1

    var body: some View {
        ZStack {
            SplashLayer(foreground: .black, background: .white) // bottom
            SplashLayer(foreground: .white, background: .black) // top
                .mask { // cut in half the top layer
                    Rectangle()
                        .scaleEffect(x: scaleX, y: 1.0, anchor: .leading)
                        .animation(.easeOut(duration: 1), value: scaleX)
                        .onAppear {
                            scaleX = 0.5
                        }
                        .ignoresSafeArea()
                }
                
        }
        .safeAreaInset(edge: .bottom) {
            Button("ENTER") {}
                .buttonStyle(BlockButtonStyle())
                .padding(.horizontal, 42)
        }
    }
    
}

#Preview {
    ContentView()
}
