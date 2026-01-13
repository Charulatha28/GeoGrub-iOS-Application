//
//  CoreDataManager.swift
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
import CoreData

class RecipeViewModel: ObservableObject {
    @Published var allRecipes: [Recipe] = []
    @Published var currentRecipe: Recipe?
    @Published var favoritesOnly: Bool = false
    @Published var currentRegion: String = "General"

    private let context = CoreDataManager.shared.context

    init() {
        fetchRecipes()
        pickRandomRecipe()
    }

    func fetchRecipes() {
        let fetchRequest: NSFetchRequest<Recipe> = Recipe.fetchRequest()
        
        if currentRegion != "General" {
            fetchRequest.predicate = NSPredicate(format: "regionTag CONTAINS[c] %@", currentRegion)
        }

        do {
            allRecipes = try context.fetch(fetchRequest)
        } catch {
            print("Failed to fetch recipes: \(error)")
        }
    }


    func pickRandomRecipe() {
        let filtered = favoritesOnly ? allRecipes.filter { $0.isFavorite } : allRecipes
        guard !filtered.isEmpty else {
            currentRecipe = nil
            return
        }
        currentRecipe = filtered.randomElement()
    }

    func toggleFavorite(for recipe: Recipe) {
        recipe.isFavorite.toggle()
        saveChanges()
    }

    func saveChanges() {
        CoreDataManager.shared.save()
        fetchRecipes()
    }

    func loadFavoritesOnly(_ value: Bool) {
        favoritesOnly = value
        pickRandomRecipe()
    }
}
