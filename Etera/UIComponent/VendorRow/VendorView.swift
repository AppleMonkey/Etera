//
//  VendorRow.swift
//  Etera
//
//  Created by Ahmad Al-Attal on 23/12/2025.
//

import SwiftUI

struct VendorView: View {
    let vendorModel: VendorModel
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(vendorModel.name)
                .font(.title2)
                .fontWeight(.bold)
                .foregroundColor(.white)
                .padding(.leading, 16)
            
            HStack(spacing: 8) {
                HStack(spacing: 4) {
                    Text(String(format: "%.2f", vendorModel.rating))
                        .fontWeight(.semibold)
                    Image(systemName: "star.fill")
                        .foregroundColor(.yellow)
                }
                
                // Separator
                Text("|")
                    .foregroundColor(.gray)
                
                // Category
                Text(vendorModel.category)
                
                // Separator
                Text("|")
                    .foregroundColor(.gray)
                
                // Location
                Text(vendorModel.location)
            }
            .font(.subheadline)
            .foregroundColor(.gray)
            .padding(.leading, 16)
            
            // Status and Distance
            HStack(spacing: 8) {
                Circle()
                    .fill(Color.green)
                    .frame(width: 8, height: 8)
                
                Text(vendorModel.status)
                
                // Separator
                Text("•")
                    .foregroundColor(.gray)
                
                Text(vendorModel.distance)
            }
            .font(.subheadline)
            .foregroundColor(.gray50)
            .padding(.leading, 16)
            
            // Horizontal Image ScrollView
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    ForEach(vendorModel.imageNames, id: \.self) { imageName in
                        Rectangle()
                            .fill(Color.gray.opacity(0.5))
                            .frame(width: 150, height: 100)
                            .cornerRadius(8)
                            .overlay(
                                Text("Image Placeholder")
                                    .foregroundColor(.white)
                                    .font(.caption)
                            )
                    }
                }
            }.contentMargins(.horizontal, 16)
            
            Text(vendorModel.reviewQuote)
                .italic()
                .foregroundColor(.gray)
                .padding(.horizontal, 16)
            
            HStack(spacing: 15) {
                Button(action: {}) {
                    HStack {
                        Image(systemName: "calendar")
                        Text("Book now")
                    }
                    .padding(.horizontal, 15)
                    .background(Color.gray.opacity(0.2))
                    .cornerRadius(20)
                    .foregroundColor(.white)
                }
                
                Button(action: {}) {
                    HStack {
                        Image(systemName: "list.bullet.rectangle.portrait")
                        Text("Menu")
                    }
                    .padding(.horizontal, 15)
                    .padding(.vertical, 8)
                    .background(Color.gray.opacity(0.2))
                    .cornerRadius(20)
                    .foregroundColor(.white)
                }
            }.padding(.horizontal, 15)
        }
    }
}

#Preview {
    VendorView(vendorModel: VendorModel(
        name: "Entrecôte Café de Paris - The Dubai Mall",
        rating: 4.87,
        category: "African restaurant",
        location: "Jumeriah",
        status: "Open now - Close 3AM",
        distance: "300 m",
        imageNames: ["image1", "image2", "image3"], // Placeholder image names
        reviewQuote: "“The food and the ambience was amazing”"
    ))
}
