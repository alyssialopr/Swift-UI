//
//  exo.swift
//  SwiftApp
//
//  Created by LORSOLD PRADON Alyssia on 03/11/2025.
//


import SwiftUI

struct counterView: View {
    @State var countModel = CounterModel()
    
    var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("\(countModel.counter)")
            Button("+"){
                countModel.incrementCounter()
            }
            Button("-"){
                countModel.decrementCounter()
            }
            Button("Reset"){
                countModel.resetCounter()
            }
        }
        .padding()
    }
    
}



#Preview {
    counterView()
}
