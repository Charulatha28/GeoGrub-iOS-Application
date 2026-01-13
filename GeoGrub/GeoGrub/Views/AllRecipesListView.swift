//
//  AllRecipesListView.swift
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

import SwiftUI

struct AllRecipesListView: View {
    @ObservedObject var viewModel: RecipeViewModel
    
    @State private var showFavoritesOnly = false
    
    var filteredRecipes: [Recipe] {
        if showFavoritesOnly {
            return viewModel.allRecipes.filter { $0.isFavorite }
        } else {
            return viewModel.allRecipes
        }
    }
    
    var body: some View {
        VStack {
            Picker("Filter", selection: $showFavoritesOnly) {
                Text("All").tag(false)
                Text("Favorites").tag(true)
            }
            .pickerStyle(SegmentedPickerStyle())
            .padding()
            
            List {
                ForEach(filteredRecipes) { recipe in
                    NavigationLink(destination: RandomRecipeView(preloadedRecipe: recipe)) {
                        VStack(alignment: .leading) {
                            Text(recipe.name ?? "Unknown")
                                .font(.headline)
                            Text(recipe.regionTag ?? "Unknown Region")
                                .font(.subheadline)
                                .foregroundColor(.gray)
                        }
                    }
                }
            }
            .listStyle(PlainListStyle())
        }
        .navigationTitle("All Recipes")
        .navigationBarTitleDisplayMode(.inline)
    }
}
