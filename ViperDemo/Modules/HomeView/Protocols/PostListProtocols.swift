//
//  PostListProtocols.swift
//  ViperDemo
//
//  Created by Hümeyra SAYIM on 8/27/24.
//

import Foundation
import UIKit

protocol ViewToPresenterProtocol: AnyObject {
    var data: Array<JSONDatas>? {get set}
    var view: PresenterToViewProtocol? {get set}
    var interactor: PresenterToInteractorProtocol? {get set}
    var router: PresenterToRouterProtocol? {get set}
    func startFetchData()
}

protocol PresenterToViewProtocol: AnyObject {
    func showData()
    func showError()
}

protocol PresenterToRouterProtocol: AnyObject {
    static func createModule() -> PostListViewController
}

protocol PresenterToInteractorProtocol: AnyObject {
    var presenter: InteractorToPresenterProtocol? {get set}
    func fetchData()
}

protocol InteractorToPresenterProtocol: AnyObject {
    func fetchSuccess(data:Array<JSONDatas>)
    func fetchFailed()
}



