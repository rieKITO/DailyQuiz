//
//  MockQuizDataService.swift
//  DailyQuiz
//
//  Мок-замена QuizDataService. Повторяет его публичный интерфейс
//  (@Published quizQuestions + getQuizData(filters:)), поэтому подменяется
//  в QuizViewModel одной строкой без изменения остальной логики.
//
//  Сетевой QuizDataService остаётся в проекте, но больше не используется.
//

import Foundation
import Combine

final class MockQuizDataService {

    // MARK: - Published

    @Published
    var quizQuestions: [QuizQuestion] = []

    // MARK: - Init

    init() { }

    // MARK: - Public Methods

    /// Подбирает случайную локальную викторину под выбранные фильтры.
    /// В отличие от сетевого сервиса работает синхронно — задержка показа
    /// загрузчика обеспечивается на стороне QuizViewModel.
    func getQuizData(filters: QuizFilters) {
        quizQuestions = MockQuizData.randomQuiz(for: filters)
    }
}
