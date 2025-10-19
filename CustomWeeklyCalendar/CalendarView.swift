//
//  CalendarView.swift
//  CustomWeeklyCalendar
//
//  Created by Hafiz Rahmadhani on 19/10/25.
//

import SwiftUI

struct CalendarView: View {
    
    @State var displayedWeek: Date = Calendar.current.startOfWeek(for: Date())
    let calendar = Calendar.current
    @State private var selectedDate: Date = Date()
    
    var body: some View {
        
        VStack{
            HStack{
                Text(weekdaySymbol(for: Date()).capitalized)
                    .font(.largeTitle.bold())
                
                Spacer()
                
                Text(weekTitle(for: selectedDate))
                    .font(.title3.bold())
            }
            .padding(.bottom, 8)
            
            
            ScrollViewReader { proxy in
                ScrollView(.horizontal) {
                    HStack(spacing: 20) {
                        ForEach(weeks,id:\.self) { weekStart in
                            let days = weekGrid(for: weekStart)
                            VStack(spacing: 4) {
                                LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 5), count: 7), spacing: 2) {
                                    ForEach(days, id: \.self) { date in
                                        let isSelected = calendar.isDate(selectedDate, inSameDayAs: date)
                                        let isToday = calendar.isDateInToday(date)
                                        let symbol = weekdaySymbol(for: date)
                                        
                                        VStack(spacing: 4) {
                                            Text("\(calendar.component(.day, from:date))")
                                                .font(.system(size: 24).bold())
                                                .frame(maxWidth: .infinity, minHeight: 45)
                                            Text(symbol)
                                                .font(.system(size: 11))
                                                .frame(maxWidth: .infinity)
                                        }
                                        .padding(.bottom, 8)
                                        .opacity(isSelected || isToday ? 1 : 0.3)
                                        .background(isSelected ? .gray.opacity(0.3) : .gray.opacity(0.1), in: .rect(cornerRadius: 8))
                                        .overlay {
                                            RoundedRectangle(cornerRadius: 8).stroke(lineWidth: 1)
                                                .foregroundStyle(isSelected ? Color.primary : .clear)
                                                .padding(1)
                                        }
                                        .onTapGesture {
                                            selectedDate = date
                                        }
                                    }
                                }
                                .containerRelativeFrame(.horizontal)
                            }
                            .id(weekStart)
                        }
                    }
                    .onAppear() {
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                            proxy.scrollTo(displayedWeek, anchor: .center)
                        }
                    }
                    .scrollTargetLayout()
                }
                .scrollTargetBehavior(.viewAligned)
                .scrollIndicators(.hidden)
            }
            
        }
        .safeAreaPadding(20)
        .padding(.top, 20)
    }
    
    private func weekdaySymbol(for date: Date) -> String {
        let weekdayIndex = calendar.component(.weekday, from: date) - 1
        return calendar.shortWeekdaySymbols[weekdayIndex].prefix(3).uppercased()
    }
    
    private var weeks: [Date] {
        let current = Date()
        var result: [Date] = []
        
        for i in -12...12 {
            if let weekStart = calendar.date(byAdding: .weekOfYear, value: i, to: calendar.startOfWeek(for: current)) {
                result.append(weekStart)
            }
        }
        return result
    }
    
    private func weekTitle(for date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMMM d"
        return formatter.string(from: date)
    }
    
    private func weekGrid(for weekStart: Date) -> [Date] {
        return (0..<7).compactMap {
            calendar.date(byAdding: .day, value: $0, to: weekStart)
        }
    }
    
}

extension Calendar {
    func startOfWeek(for date: Date) -> Date {
        let components = dateComponents([.yearForWeekOfYear, .weekOfYear], from: date)
        return self.date(from: components) ?? date
    }
}

#Preview {
    CalendarView()
}
