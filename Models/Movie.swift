//
//  Movie.swift
//  Movies_Team11_Morning
//
//  Created by dana on 16/07/1447 AH.
//
import Foundation

struct Movie: Identifiable {
    let id = UUID()
    let title: String
    let poster: String
    let rating: Double
    let category: String
}
