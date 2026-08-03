//
//  ContentView.swift
//  Clicker
//
//  Created by CET on 30/7/26.
//

import SwiftUI

struct ContentView: View {
    //previously was @State
    @AppStorage("counter") var counter = 0 //step 1: add a state variable
    
    var body: some View {
        VStack {
            
            Spacer()
            
            // Middle Block
            Text("\(counter) cups of coffee")//2: embed the var in text
            Button("One more cup") {
                counter += 1 //3: increment counter when tapped
            }
            
            .buttonStyle(.borderedProminent)
            .tint(.blue)
            
            //Lower Block
            Button("One less cup!"){
                if counter > 0 {
                    counter -= 1
                }
            }
            .buttonStyle(.borderedProminent)
            .tint(.red)
            
            Spacer()
            
            // Text at the bottom
            if counter >= 20 {
                Text("I'm calling the ambulance!!!")
            } else if counter >= 10 {
                Text("That's a lot of coffee!!!")
            }
           
        }
        
    }
}
#Preview {
    ContentView()
}
