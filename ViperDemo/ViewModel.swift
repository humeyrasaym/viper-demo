//
//  ViewModel.swift
//  ViperDemo
//
//  Created by Hümeyra SAYIM on 8/27/24.
//

import Foundation
import Alamofire

protocol ViewModelDelegate {
    func isLoaded()
}

class ViewModel {
    
    let jsonURL = "https://jsonplaceholder.typicode.com/posts"
    var data: [JSONDatas]?
    var delegate: ViewModelDelegate?
    
    
    func fetchData(loaded: @escaping () -> Void) {
        AF.request(jsonURL).response { response in
            if let safeData = response.data {
                self.parseJSON(dummyData: safeData)
            }
            loaded()
            self.delegate?.isLoaded()
        }
    }
    
    func parseJSON(dummyData: Data) {
        let decoder = JSONDecoder()
        do {
            let decodedData = try decoder.decode(Array<JSONDatas>.self, from: dummyData)
            self.data = decodedData
        } catch {
            print(error)
        }
    }
}
