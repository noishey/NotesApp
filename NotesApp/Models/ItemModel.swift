//
//  ItemModel.swift
//  NotesApp
//
//  Created by Arjun Shenoy on 09/12/25.
//

import Foundation

struct ItemModel: Identifiable{
    let id: String = UUID().uuidString
    let title: String
    let isCompleted: Bool
}
