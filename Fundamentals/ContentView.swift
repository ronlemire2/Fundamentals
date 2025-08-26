//
//  ContentView.swift
//  Fundamentals
//
//  Created by Ron Lemire on 8/25/25.
//

import SwiftUI

// Setup Challenge
struct ContentView0: View {
    var body: some View {
        VStack {
            Image(systemName: "swift")
                .resizable()
                .scaledToFit()
                .foregroundColor(.orange)
            
            Text("You Are Awesome!")
                .font(.largeTitle)
                .fontWeight(.black)
                .foregroundStyle(.red)
        }
        .padding()
    }
}

// .border - alignment - order matters
struct ContentView1: View {
    var body: some View {
        VStack(alignment: .leading) {
            Image(systemName: "swift")
                .resizable()
                .scaledToFit()
                .foregroundColor(.orange)
                .border(.orange)
            
            Text("You Are Awesome!")
                .font(.largeTitle)
                .fontWeight(.black)
                .foregroundStyle(.red)
                .border(.red)
        }
        .padding()
        .border(.purple)
    }
}

// .padding - attributes inspector - order matters
struct ContentView2: View {
    var body: some View {
        VStack {
            Image(systemName: "swift")
                .resizable()
                .scaledToFit()
                .foregroundColor(.orange)
                .padding(.trailing, 30.0)
                .padding(.bottom, 100.0)
            
            Text("You Are Awesome!")
                .font(.largeTitle)
                .fontWeight(.black)
                .foregroundStyle(.red)
        }
        .padding()
    }
}

// .background(_ style:) - order matters
struct ContentView3: View {
    var body: some View {
        VStack {
            Image(systemName: "swift")
                .resizable()
                .scaledToFit()
                .foregroundColor(.orange)
                .padding(.trailing, 30.0) // colors padding blue
                .background(Color.blue)
                .padding(.bottom, 100.0)
            
            Text("You Are Awesome!")
                .font(.largeTitle)
                .fontWeight(.black)
                .foregroundStyle(.red)
                .padding()
                .background(.yellow)
        }
    }
}

// Image in Circle using .background(in: Shape) - .<color>.gradient - .scaleEffect
struct ContentView: View {
    var body: some View {
        VStack {
            Image(systemName: "swift")
                .resizable()
                .scaledToFit()
                .scaleEffect(0.6)
                .foregroundColor(.orange)
                .background(in: .circle)
                .backgroundStyle(.blue.gradient)
            
            Text("You Are Awesome!")
                .font(.largeTitle)
                .fontWeight(.black)
                .foregroundStyle(.red)
        }
        .padding()
    }
}

// Image in Circle using ZStack instead of .background(in: Shape)
struct ContentView5: View {
    var body: some View {
        VStack {
            ZStack { // Views are shown back to front (Cirle in back, Image in front)
                Circle()
                    .fill(.blue.gradient)
                    //.fill(.blue.gradient).stroke(.red, lineWidth: 10)
                
                Image(systemName: "swift")
                    .resizable()
                    .scaledToFit()
                    .scaleEffect(0.6)
                    .foregroundColor(.orange)
                    //.offset(x: 40, y: 40) // positive x moves image right, negative moves left
                    //.offset(y: -25) // positive y moves image down, negative moves up
            }
            .frame(width: 300, height: 300)
            
            Text("You Are Awesome!")
                .font(.largeTitle)
                .fontWeight(.black)
                .foregroundStyle(.red)

        }
        .padding()
    }
}

#Preview {
    ContentView()
}

