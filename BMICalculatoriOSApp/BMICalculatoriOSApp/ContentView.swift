//
//  ContentView.swift
//  BMICalculatoriOSApp
//
//  Created by Khalid Adriouch on 5/20/26.
//

import SwiftUI




// MARK: - BMI Category Enum
enum BMICategory {
    case underweight
    case normal
    case overweight
}

// MARK: - BMI Calculator Class (OOP)
class BMICalculator {
    var weight: Double   // kilograms
    var height: Double   // centimeters
    var gender: String

    init(weight: Double, height: Double, gender: String) {
        self.weight = weight
        self.height = height
        self.gender = gender
    }

    func calculateBMI() -> Double {
        let heightInMeters = height / 100
        return weight / (heightInMeters * heightInMeters)
    }

    func getCategory() -> BMICategory {
        let bmi = calculateBMI()
        switch bmi {
        case ..<18.5:          return .underweight
        case 18.5..<25.0:      return .normal
        default:               return .overweight
        }
    }
}

// MARK: - Input Screen
struct ContentView: View {
    @State private var weight: String = ""
    @State private var height: String = ""
    @State private var gender: String = "Male"
    @State private var showResult = false
    let genders = ["Male", "Female", "Other"]

    var body: some View {
        NavigationView {
            VStack(spacing: 24) {
                Text("BMI Calculator")
                    .font(.largeTitle).bold()
                    .padding(.top, 40)

                TextField("Weight (kg)", text: $weight)
                    .keyboardType(.decimalPad)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .padding(.horizontal)

                TextField("Height (cm)", text: $height)
                    .keyboardType(.decimalPad)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .padding(.horizontal)

                Picker("Gender", selection: $gender) {
                    ForEach(genders, id: \.self) { Text($0) }
                }
                .pickerStyle(SegmentedPickerStyle())
                .padding(.horizontal)

                Button("Calculate BMI") { showResult = true }
                    .buttonStyle(.borderedProminent)
                    .disabled(weight.isEmpty || height.isEmpty)

                Spacer()
            }
            .sheet(isPresented: $showResult) {
                ResultView(
                    weight: Double(weight) ?? 0,
                    height: Double(height) ?? 0,
                    gender: gender
                )
            }
        }
    }
}


#Preview {
    ContentView()
}
