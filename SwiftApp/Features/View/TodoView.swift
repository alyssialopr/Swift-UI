//
//  server.swift
//  SwiftApp
//
//  Created by LORSOLD PRADON Alyssia on 03/11/2025.
//

import SwiftUI
import PhotosUI


struct Todo: Codable, Identifiable {
    let id: Int
    let title: String
    let completed: Bool
}


struct TodoView: View {
    @State var todoModel = TodoModel()

    var body: some View {
        VStack(spacing: 20) {
            Text("Counter : \(todoModel.counter)")
                .font(.largeTitle)

            HStack(spacing: 20) {
                Button("-1") {
                    Task {
                        await todoModel.decrement()
                    }
                }
                .buttonStyle(.borderedProminent)

                Button("+1") {
                    Task {
                        await todoModel.increment()
                    }
                }
                .buttonStyle(.borderedProminent)

                Button("Reset") {
                    Task {
                        await todoModel.reset()
                    }
                }
                .buttonStyle(.bordered)
            }

            Divider()

            if let todo = todoModel.todo {
                VStack(spacing: 10) {
                    Text("To-Do :")
                        .font(.headline)
                    Text("ID: \(todo.id)")
                    Text("Titre: \(todo.title)")
                    Text("Description: \(todo.completed.description)")
                }
            } else {
                Text("Chargement du todo...")
                    .foregroundColor(.gray)
            }
        }
        .padding()
  
        .task {
            await todoModel.fetchTodo()
        }
    }
}

#Preview {
    TodoView()
}

