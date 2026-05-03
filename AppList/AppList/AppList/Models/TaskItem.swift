//
//  TaskItem.swift
//  AppList
//
//  Created by Berg Limma on 26/04/26.
//

import Foundation

struct TaskItem: Identifiable {
    let id: String
    let title: String
    var isDone: Bool
    let createdAt: Date
}
