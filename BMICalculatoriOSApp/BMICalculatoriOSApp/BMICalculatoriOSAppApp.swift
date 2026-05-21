//
//  BMICalculatoriOSAppApp.swift
//  BMICalculatoriOSApp
//
//  Created by Khalid Adriouch on 5/20/26.
//

import SwiftUI

@main
struct BMICalculatoriOSAppApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}


struct ResultView: View {
    var weight: Double
    var height: Double
    var gender: String

    var body: some View {
        let calculator = BMICalculator(
            weight: weight, height: height, gender: gender)
        let bmi      = calculator.calculateBMI()
        let category = calculator.getCategory()

        VStack(spacing: 30) {
            Text("Your BMI Result")
                .font(.largeTitle).bold().padding(.top, 40)

            Text(String(format: "BMI: %.1f", bmi))
                .font(.title)

            // Switch-case to determine message and color
            switch category {
            case .underweight:
                Text("You are Underweight")
                    .foregroundColor(.red)
                    .font(.title2).bold()
            case .normal:
                Text("Your Weight is Normal")
                    .foregroundColor(.green)
                    .font(.title2).bold()
            case .overweight:
                Text("You are Overweight")
                    .foregroundColor(.red)
                    .font(.title2).bold()
            }

            Text("Gender: \(gender)")
                .foregroundColor(.gray)

            Spacer()
        }
        .padding()
    }
}
