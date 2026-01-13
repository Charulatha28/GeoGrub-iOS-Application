//
//  Recipe+CoreDataProperties.swift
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

extension Recipe {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<Recipe> {
        return NSFetchRequest<Recipe>(entityName: "Recipe")
    }

    @NSManaged public var id: UUID?
    @NSManaged public var name: String?
    @NSManaged public var regionTag: String?
    @NSManaged public var ingredients: [String]?
    @NSManaged public var instructions: String?
    @NSManaged public var carbs: Double
    @NSManaged public var protein: Double
    @NSManaged public var fat: Double
    @NSManaged public var imageName: String?
    @NSManaged public var isFavorite: Bool
}

extension Recipe: Identifiable { }
