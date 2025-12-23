//
//  VendorsListView.swift
//  Etera
//
//  Created by Ahmad Al-Attal on 23/12/2025.
//

import SwiftUI

struct VendorsListView: View {
    private let models: [VendorModel] = vendorModelListMock
    
    var body: some View {
        ScrollView(.vertical, showsIndicators: false) {
            VStack {
                Text("Over 300 resturents")
                    .labelMid14()
                    .padding(.bottom, 12)
                
                ForEach(models) { model in
                    VendorView(vendorModel: model)
                }
                
                Spacer()
            }
        }
    }
}

#Preview {
    VendorsListView()
}
