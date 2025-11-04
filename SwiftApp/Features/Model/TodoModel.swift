//
//  server.swift
//  SwiftApp
//
//  Created by LORSOLD PRADON Alyssia on 03/11/2025.
//

import SwiftUI
import PhotosUI

@Observable
class TodoModel {
    var counter: Int = 1
    var todo: Todo?

    func fetchTodo() async {
        guard let url = URL(string: "https://jsonplaceholder.typicode.com/todos/\(counter)") else {
            return
        }

        do {
            let (data, response) = try await URLSession.shared.data(from: url)
            guard let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 else {
                return
            }

            let decoded = try JSONDecoder().decode(Todo.self, from: data)
            todo = decoded
        } catch {
            print("Erreur: \(error)")
        }
    }


    func increment() async {
        counter += 1
        await fetchTodo()
    }


    func decrement() async {
        if counter > 1 {
            counter -= 1
            await fetchTodo()
        }
    }


    func reset() async {
        counter = 1
        await fetchTodo()
    }
}

