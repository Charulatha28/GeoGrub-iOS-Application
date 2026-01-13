//
//  DataSeeder.swift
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

struct RecipeData: Decodable {
    let id: String
    let name: String
    let regionTag: String
    let ingredients: [String]
    let instructions: String
    let carbs: Double
    let protein: Double
    let fat: Double
    let imageName: String
    let isFavorite: Bool
}


class DataSeeder {
    static func seedRecipesIfNeeded() {
        let context = CoreDataManager.shared.context
        let fetchRequest = NSFetchRequest<Recipe>(entityName: "Recipe")
        
        do {
            let count = try context.count(for: fetchRequest)
            if count == 0 {
                guard let url = Bundle.main.url(forResource: "geo_recipes", withExtension: "json") else {
                    print("⚠️ JSON file not found.")
                    return
                }
                
                let data = try Data(contentsOf: url)
                let decoder = JSONDecoder()
                let recipeList = try decoder.decode([RecipeData].self, from: data)
                
                for entry in recipeList {
                    let recipe = Recipe(context: context)
                    recipe.id = UUID(uuidString: entry.id)
                    recipe.name = entry.name
                    recipe.regionTag = entry.regionTag
                    recipe.ingredients = entry.ingredients
                    recipe.instructions = entry.instructions
                    recipe.carbs = entry.carbs
                    recipe.protein = entry.protein
                    recipe.fat = entry.fat
                    recipe.imageName = entry.imageName
                    recipe.isFavorite = entry.isFavorite
                }
                
                CoreDataManager.shared.save()
                print("✅ Seeded \(recipeList.count) recipes from JSON.")
            }
        } catch {
            print("❌ Failed to seed from JSON: \(error)")
        }
    }

}


// Helper to apply multiple property settings nicely
extension NSObject {
    func apply(_ block: (Self) -> Void) -> Self {
        block(self)
        return self
    }
}
