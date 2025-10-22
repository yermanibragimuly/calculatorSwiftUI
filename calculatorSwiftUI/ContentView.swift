//
//  ContentView.swift
//  calculatorSwiftUI
//
//  Created by Yerman Ibragimuly on 21.10.2025.
//

import SwiftUI

struct ContentView: View {
    @State private var firstNumber: String = ""
    @State private var secondNumber: String = ""
    @State private var result: String = "Calculator"
    
    var body: some View {
        VStack {
            HStack {
                Text(result)
                    .font(.largeTitle)
                    .foregroundStyle(.green)
                    .bold()
                    .padding()
            }
            HStack {
                TextField("Введите первое число", text: $firstNumber)
            }
            .frame(height: 24)
            .padding(.all, 24)
            .keyboardType(.numberPad)
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .stroke(Color.blue, lineWidth: 1)
            )
            HStack{
                TextField("Введите второе число", text: $secondNumber)
            }
            .frame(height: 24)
            .padding(.all, 24)
            .keyboardType(.numberPad)
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .stroke(Color.blue, lineWidth: 1)
            )
            HStack {
                Button(action: {
                    var number1 = Int(firstNumber) ?? 0
                    var number2 = Int(secondNumber) ?? 0
                    result = "\(number1 + number2)"
                }) {
                    Image(systemName: "plus")
                }
                .frame(width: 60, height: 60)
                .padding(.all, 24)
                .background(.red)
                .foregroundStyle(.white)
                .cornerRadius(24)
                .bold()
                
                Button(action: {
                    var number1 = Int(firstNumber) ?? 0
                    var number2 = Int(secondNumber) ?? 0
                    result = "\(number1 - number2)"
                }) {
                    Image(systemName: "minus")
                }
                .frame(width: 60, height: 60)
                .padding(.all, 24)
                .background(.red)
                .foregroundStyle(.white)
                .cornerRadius(24)
                .bold()
            }
            HStack {
                Button(action: {
                    var number1 = Int(firstNumber) ?? 0
                    var number2 = Int(secondNumber) ?? 0
                    result = "\(number1 / number2)"
                }) {
                    Image(systemName: "divide")
                }
                .frame(width: 60, height: 60)
                .padding(.all, 24)
                .background(.red)
                .foregroundStyle(.white)
                .cornerRadius(24)
                .bold()
                
                Button(action: {
                    var number1 = Int(firstNumber) ?? 0
                    var number2 = Int(secondNumber) ?? 0
                    result = "\(number1 * number2)"
                }) {
                    Image(systemName: "multiply")
                }
                .frame(width: 60, height: 60)
                .padding(.all, 24)
                .background(.red)
                .foregroundStyle(.white)
                .cornerRadius(24)
                .bold()
            }
            
        }
        Spacer()
    }
}

#Preview {
    ContentView()
}
