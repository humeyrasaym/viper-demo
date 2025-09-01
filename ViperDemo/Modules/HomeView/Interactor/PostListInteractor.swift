//
//  PostListInteractor.swift
//  ViperDemo
//
//  Created by Hümeyra SAYIM on 8/27/24.
//

import Foundation
import Alamofire

class PostListInteractor: PresenterToInteractorProtocol {
    var presenter: (any InteractorToPresenterProtocol)?
    
    let jsonURL = "https://jsonplaceholder.typicode.com/posts"
    
    func fetchData() {
        AF.request(jsonURL).response { response in
            if let safeData = response.data {
                do {
                    self.presenter?.fetchSuccess(data: try self.parseJSON(dummyData: safeData))
                } catch {
                    self.presenter?.fetchFailed()
                }
            } else {
                self.presenter?.fetchFailed()
            }
            
        }
    }
    
    func parseJSON(dummyData: Data) throws -> Array<JSONDatas> {
        let decoder = JSONDecoder()
        let decodedData = try decoder.decode(Array<JSONDatas>.self, from: dummyData)
        return decodedData
    }
    
}
