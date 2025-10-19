//
//  ContentView.swift
//  CustomWeeklyCalendar
//
//  Created by Hafiz Rahmadhani on 19/10/25.
//

import SwiftUI

struct ContentView: View {
    
    @State var showCalendar = true
    
    var body: some View {
        Button {
            showCalendar.toggle()
        } label: {
            Text("Calendar")
        }.sheet(isPresented: $showCalendar) {
            CalendarView()
                .presentationDetents([.fraction(0.20)])
                .presentationDragIndicator(.visible)
                .presentationCornerRadius(40)
        }
    }
}

#Preview {
    ContentView()
}
