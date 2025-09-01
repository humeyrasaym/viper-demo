//
//  ResponseModel.swift
//  ViperDemo
//
//  Created by Hümeyra SAYIM on 8/27/24.
//

import Foundation


struct JSONDatas: Decodable {
    let userId: Int
    let id: Int
    let title: String
    let body: String
}
