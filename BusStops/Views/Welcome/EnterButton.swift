//
//  ContentView.swift
//  BusStops
//
//  Created by Yenny on 12/3/26.
//

import SwiftUI

struct EnterButton: View {
    @State private var opacity: Double = 0.0

    var body: some View {
        NavigationLink {
            StopListView()
                .navigationBarBackButtonHidden()
        } label: {
            Text("ENTER")
        }
        .buttonStyle(.glass)
        .buttonSizing(.flexible)
        .controlSize(.large)
        .padding(.horizontal, 42)
        .opacity(opacity)
        .onAppear {
            withAnimation(.easeIn.delay(WelcomeAnimation.delay)) {
                opacity = 1
            }
        }
    }
}

#Preview {
    EnterButton()
}
