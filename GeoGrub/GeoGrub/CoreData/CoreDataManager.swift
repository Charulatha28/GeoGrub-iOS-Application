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

class CoreDataManager {
    static let shared = CoreDataManager()
    
    let persistentContainer: NSPersistentContainer
    
    var context: NSManagedObjectContext {
        persistentContainer.viewContext
    }
    
    private init() {
        persistentContainer = NSPersistentContainer(name: "GeoGrub") 
        persistentContainer.loadPersistentStores { (description, error) in
            if let error = error {
                fatalError("Core Data failed to load: \(error)")
            }
        }
    }
    
    func save() {
        if context.hasChanges {
            do {
                try context.save()
            } catch {
                print("Failed saving Core Data: \(error.localizedDescription)")
            }
        }
    }
}
