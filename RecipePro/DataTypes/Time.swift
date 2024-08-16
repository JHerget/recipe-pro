//
//  Time.swift
//  RecipePro
//
//  Created by Jordan Herget on 8/14/24.
//

import Foundation

struct Time: Codable {
    var hour: Int = 0
    var min: Int = 0
    
    var hasValue: Bool {
        hour > 0 || min > 0
    }
    
    var string: String {
        var timeStrings = [String]()
        
        if hour > 0 {
            timeStrings.append("\(hour)hr")
        }
        
        if min > 0 {
            timeStrings.append("\(min)min")
        }
        
        return timeStrings.joined(separator: " ")
    }
    
    mutating func reset() {
        hour = 0
        min = 0
    }
}

extension Time: Equatable, Comparable {
    static func ==(lhs: Time, rhs: Time) -> Bool {
        lhs.hour == rhs.hour && lhs.min == rhs.min
    }
    
    static func <(lhs: Time, rhs: Time) -> Bool {
        (lhs.hour*60 + lhs.min) < (rhs.hour*60 + rhs.min)
    }
}
