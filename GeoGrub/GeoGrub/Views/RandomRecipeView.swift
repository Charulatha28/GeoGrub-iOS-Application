//
//  RandomRecipeView.swift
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

struct RandomRecipeView: View {
    @StateObject var viewModel = RecipeViewModel()
    @EnvironmentObject var locationManager: LocationManager
    @State private var isShowingAllRecipes = false
    var preloadedRecipe: Recipe? = nil

    var body: some View {
        NavigationStack {
            ZStack(alignment: .bottom) {
                ScrollView {
                    VStack(spacing: 20) {
                        Text("GeoGrub")
                            .font(.title)
                            .bold()

                        Text("Region: \(locationManager.currentRegion)")
                            .font(.headline)
                            .foregroundColor(.gray)

                        if let recipe = viewModel.currentRecipe {
                            if let imageName = recipe.imageName, !imageName.isEmpty {
                                Image(imageName)
                                    .resizable()
                                    .scaledToFit()
                                    .frame(height: 200)
                            }

                            Text(recipe.name ?? "Unknown Recipe")
                                .font(.title2)
                                .padding(.bottom, 5)

                            VStack(alignment: .leading, spacing: 10) {
                                Text("**Ingredients:**")
                                ForEach(recipe.ingredients ?? [], id: \.self) { ingredient in
                                    Text("- \(ingredient)")
                                }

                                Text("**Instructions:**")
                                    .padding(.top, 10)
                                Text(recipe.instructions ?? "No Instructions")
                            }
                            .padding(.horizontal)
                            .frame(maxWidth: .infinity, alignment: .leading)

                        } else {
                            Text("No recipes available.")
                                .foregroundColor(.red)
                        }

                        Spacer(minLength: 80) 
                    }
                    .padding(.top)
                }

                HStack(spacing: 40) {
                    Button(action: {
                        if let recipe = viewModel.currentRecipe {
                            viewModel.toggleFavorite(for: recipe)
                        }
                    }) {
                        Image(systemName: viewModel.currentRecipe?.isFavorite == true ? "heart.fill" : "heart")
                            .font(.largeTitle)
                    }

                    NavigationLink(destination: MacroChartsView(recipe: viewModel.currentRecipe)) {
                        Image(systemName: "chart.pie.fill")
                            .font(.largeTitle)
                    }

                    Button(action: {
                        isShowingAllRecipes = true
                    }) {
                        Image(systemName: "list.bullet")
                            .font(.largeTitle)
                    }
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.white.ignoresSafeArea(edges: .bottom))
            }
            .onAppear {
                DataSeeder.seedRecipesIfNeeded()

         
                viewModel.currentRegion = locationManager.currentRegion
                viewModel.fetchRecipes()

                if let preloaded = preloadedRecipe {
                    viewModel.currentRecipe = preloaded
                } else {
                    viewModel.pickRandomRecipe()
                }
            }

            .onShake {
                viewModel.pickRandomRecipe()
            }
            .navigationDestination(isPresented: $isShowingAllRecipes) {
                AllRecipesListView(viewModel: viewModel)
            }
        }
    }
}
