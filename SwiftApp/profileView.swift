//
//  profileView.swift
//  SwiftApp
//
//  Created by LORSOLD PRADON Alyssia on 03/11/2025.
//




import SwiftUI
@Observable
class Profil {
    var firstName = "Raphael";
    var lastName = "CapOuPasCap";
   
}
struct profileView: View {
    @State var profil = Profil()
    var body: some View {
        VStack(alignment: .center, spacing: 10){
            HStack(spacing : 20 ){
                Text("Profil")
                    .font(.title)
                    .bold()
                Spacer()
                Button("Modifier") {}
                    .buttonStyle(.borderedProminent)
            }
            Image(systemName: "person")
                .resizable()
                .scaledToFit()
                .frame(height : 100)
            List {
                Text("Prénom : \(profil.firstName)")
                Text ("Nom : \(profil.lastName)")
            }
        }
        .padding()
    }
}

#Preview {
    profileView()
}
