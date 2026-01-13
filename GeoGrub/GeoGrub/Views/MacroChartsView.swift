//
//  MacroChartsView.swift
//
//  Created for Final Project – CSCI B590: Native Mobile App Development – iOS
//  Indiana University Bloomington, Spring 2025
//
//  Team Members:
//  Harish Suresh (hasuresh@iu.edu)
//  Charulatha Sanisetty (chsanise@iu.edu)
//
//  Final Project App Name: GeoGrub
//  GitHub Submission Date: May 7, 2025
//

import Foundation
import SwiftUI
import Charts

struct Macro: Identifiable {
    var id = UUID()
    var name: String
    var value: Double
}

struct MacroChartsView: View {
    var recipe: Recipe?
    
    var macros: [Macro] {
        guard let recipe = recipe else { return [] }
        return [
            Macro(name: "Carbs", value: recipe.carbs),
            Macro(name: "Protein", value: recipe.protein),
            Macro(name: "Fat", value: recipe.fat)
        ]
    }
    
    var body: some View {
        VStack {
            if macros.isEmpty {
                Text("No macros available")
                    .font(.headline)
            } else {
                Text("Macros Breakdown")
                    .font(.title)
                    .padding()
                
                Chart(macros) { macro in
                    SectorMark(
                        angle: .value("Value", macro.value),
                        innerRadius: .ratio(0.5),
                        angularInset: 2.0
                    )
                    .foregroundStyle(by: .value("Name", macro.name))
                }
                .frame(height: 300)
                .padding()
            }
        }
        .navigationTitle("Macros")
        .navigationBarTitleDisplayMode(.inline)
    }
}
