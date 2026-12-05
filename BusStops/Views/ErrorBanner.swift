//
//  Error.swift
//  BusStops
//
//  Created by Yenny on 12/5/26.
//

import SwiftUI

struct ErrorBanner: View {
    var message = "The bus data missed its stop. Pull to refresh."

    var body: some View {
        Label(
            message,
            systemImage: "exclamationmark.triangle"
        )
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(.red, in: .rect(cornerRadius: 12))
        .padding(.horizontal)
    }
}
