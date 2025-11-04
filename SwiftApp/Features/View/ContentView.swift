//
//  ContentView.swift
//  SwiftApp
//
//  Created by LORSOLD PRADON Alyssia on 03/11/2025.
//

import SwiftUI

struct AledView: View {
    var body: some View {
        NavigationStack {
            NavigationLink("Aller aux détails") {
                AledView()
            }
            .navigationTitle("Accueil")
        }
    }
}

#Preview {
    AledView()
}
