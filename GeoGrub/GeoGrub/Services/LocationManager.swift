//
//  LocationManager.swift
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
import CoreLocation

class LocationManager: NSObject, ObservableObject, CLLocationManagerDelegate {
    private let locationManager = CLLocationManager()
    
    @Published var currentRegion: String = "General"
    private var hasSetRegion = false

    override init() {
        super.init()
        locationManager.delegate = self
        locationManager.requestWhenInUseAuthorization()
        locationManager.startUpdatingLocation()
    }

    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        guard let location = locations.first, !hasSetRegion else { return }
        hasSetRegion = true
        fetchRegion(for: location)
        locationManager.stopUpdatingLocation()
    }

    func fetchRegion(for location: CLLocation) {
        let geocoder = CLGeocoder()
        geocoder.reverseGeocodeLocation(location) { placemarks, error in
            if let error = error {
                print("Reverse geocoding failed: \(error.localizedDescription)")
                return
            }

            if let placemark = placemarks?.first {
                DispatchQueue.main.async {
                    let rawRegion = placemark.subAdministrativeArea ?? placemark.locality ?? "General"
                    let region = self.normalizeRegion(rawRegion)
                    print("🌍 Detected Region: \(region)")
                    self.currentRegion = region
                }
            } else {
                print("❌ No placemark found")
            }
        }
    }

    private func normalizeRegion(_ raw: String) -> String {
        let lower = raw.lowercased()

        if lower.contains("bloomington") || lower.contains("monroe") || lower.contains("indiana") {
            return "Midwest"
        } else if lower.contains("india") || lower.contains("chennai") || lower.contains("bangalore") {
            return "Indian"
        } else if lower.contains("italy") || lower.contains("rome") {
            return "Italian"
        } else if lower.contains("china") || lower.contains("beijing") || lower.contains("shanghai") {
            return "Chinese"
        } else if lower.contains("japan") || lower.contains("tokyo") {
            return "Japanese"
        } else if lower.contains("mexico") || lower.contains("guadalajara") {
            return "Mexican"
        } else if lower.contains("thailand") || lower.contains("bangkok") {
            return "Thai"
        } else if lower.contains("greece") || lower.contains("cyprus") || lower.contains("mediterranean") {
            return "Mediterranean"
        }

        return "General"
    }


    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        print("Failed to get user location: \(error.localizedDescription)")
    }
}
