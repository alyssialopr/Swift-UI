//
//  exo.swift
//  SwiftApp
//
//  Created by LORSOLD PRADON Alyssia on 03/11/2025.
//


import SwiftUI

@Observable
class CounterModel {
    var counter: Int = 0
    func incrementCounter() {
            counter += 1
        }
    func decrementCounter(){
        if counter > 0 {
            counter -= 1
        }
    }
    func resetCounter() {
        counter = 0
    }
}
