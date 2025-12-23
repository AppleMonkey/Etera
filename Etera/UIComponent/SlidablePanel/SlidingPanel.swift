//
//  SlidingPanel.swift
//  Etera
//
//  Created by Ahmad Al-Attal on 21/12/2025.
//

import SwiftUI

struct SlidingPanel<ContentView: View, S: SlidableState>: View {
    @Binding var state: S
    
    let content: ContentView
    var handleHeight: Double = 70
    
    @State private var dragOffset: Double = 0
    
    init(state: Binding<S>, @ViewBuilder content: () -> ContentView) {
        self._state = state
        self.content = content()
    }
    
    /***
     The sliding handle should be visible at all times, considering this, if the slidable view is hidden.
     handleHeight should be considered
     */
    private func visibleAreaOffsetWithHandle(containerHeight height: Double) -> Double {
        let stateOffset = state.visibleAreaOffset(containerHeight: height)
        let maxOffset = height - handleHeight
        return min(maxOffset, stateOffset)
    }
    
    var body: some View {
        GeometryReader { geometry in
            let height = geometry.size.height
            VStack {
                SlidingPanelHandler()
                self.content
            }
            .ignoresSafeArea(edges: .bottom)
            .frame(height: height)
            .background(Color.black)
            .clipShape(
                UnevenRoundedRectangle(
                    topLeadingRadius: 20,
                    bottomLeadingRadius: 0,
                    bottomTrailingRadius: 0,
                    topTrailingRadius: 20
                )
            )
            .shadow(radius: 5)
            .offset(
                y: self
                    .visibleAreaOffsetWithHandle(
                        containerHeight: height
                    ) + dragOffset
            )
            .gesture(
                DragGesture()
                    .onChanged { value in
                        self.dragOffset = value.translation.height
                    }
                    .onEnded { value in
                        let finalOffset = self.visibleAreaOffsetWithHandle(
                            containerHeight: height
                        ) + value.predictedEndTranslation.height
                        let finalState = S(offset: finalOffset, containerHeight: height)
                        withAnimation(
                            .spring(
                                response: 0.4,
                                dampingFraction: 0.8,
                            )
                        ) {
                            self.state = finalState
                            self.dragOffset = 0
                        }
                    }
            )
        }
    }
}

struct SlidingPanelHandler: View {
    var body: some View {
        RoundedRectangle(cornerRadius: 3.0)
            .frame(width: 40, height: 6)
            .foregroundColor(Color.secondary.opacity(0.5))
            .shadow(radius: 5.0)
            .padding(.vertical, 12)
    }
}

extension View {
    func slidingPanel<S: SlidableState> (state: Binding<S>, @ViewBuilder panel: () -> some View) -> some View {
        ZStack {
            self.ignoresSafeArea()
            SlidingPanel(state: state) { panel() }
            .ignoresSafeArea(edges: .bottom)
        }
    }
}

#Preview {
    @Previewable @State var panelState: PanelState = .partial
    
    SlidingPanel(state: $panelState) {
        VStack {
            Text("Simple Preview Content")
                .padding()
            Color.blue.frame(height: 100).cornerRadius(10)
            Spacer()
        }
        
    }
}
