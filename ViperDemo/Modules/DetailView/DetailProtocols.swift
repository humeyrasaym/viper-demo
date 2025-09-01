//
//  DetailProtocols.swift
//  ViperDemo
//
//  Created by Hümeyra SAYIM on 8/28/24.
//

import Foundation
import UIKit

protocol DetailViewToPresenterProtocol: AnyObject {
    var data: Array<JSONDatas>? {get set}
    var view: DetailPresenterToViewProtocol? {get set}
    var interactor: DetailPresenterToInteractorProtocol? {get set}
    var router: DetailPresenterToRouter? {get set}
    func startFetchData()
}

protocol DetailPresenterToRouter: AnyObject {
    static func createModule() -> DetailView
}

protocol DetailPresenterToViewProtocol: AnyObject {
    func showData()
    func showError()
}

protocol DetailPresenterToInteractorProtocol: AnyObject {
    var presenter: DetailInteractorToPresenterProtocol? {get set}
    func fetchData()
}

protocol DetailInteractorToPresenterProtocol: AnyObject {
    func fetchSuccess(data:Array<JSONDatas>)
    func fetchFailed()
}
