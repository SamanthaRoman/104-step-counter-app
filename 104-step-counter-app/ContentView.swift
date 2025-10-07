//
//  ContentView.swift
//  104-step-counter-app
//
//  Created by Samantha Roman on 10/6/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
//        HStack {
            
            
            VStack {
                Text("🎉 You did it!!")
                    .font(.largeTitle)
                    .padding()
                
                VStack {
                    Text("Progress")
                        .font(.title)
                    Text("Steps:\nCalories: \nGoal:")
                } // End Progress VStack
                
            } // End Main VStack
            .padding()
        }
//    }
}

#Preview {
    ContentView()
}
