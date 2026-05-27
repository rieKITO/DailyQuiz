//
//  MockQuizData.swift
//  DailyQuiz
//
//  Локальные мок-данные для викторин на русском языке.
//  Используются вместо QuizDataService (сетевой слой остаётся, но не вызывается).
//
//  Структура данных:
//  - для каждой темы (QuizCategory) и каждой сложности (QuizDifficulty)
//    хранится 4 викторины, в каждой по 5 вопросов;
//  - каждый вопрос имеет 1 правильный и 3 неправильных ответа,
//    как и ответ API (type = "multiple").
//

import Foundation

enum MockQuizData {

    // MARK: - Public

    /// Все 4 мок-викторины (по 5 вопросов) для заданной темы и сложности.
    static func quizzes(for category: QuizCategory, difficulty: QuizDifficulty) -> [[QuizQuestion]] {
        switch category {
        case .generalKnowledge: return generalKnowledge(difficulty)
        case .books:            return books(difficulty)
        case .film:             return film(difficulty)
        case .music:            return music(difficulty)
        case .science:          return science(difficulty)
        case .sports:           return sports(difficulty)
        }
    }

    /// Случайная викторина (одна из четырёх) под выбранные фильтры.
    /// Значения по умолчанию повторяют поведение сетевого сервиса:
    /// тема — «Общие знания», сложность — «Лёгкая».
    static func randomQuiz(for filters: QuizFilters) -> [QuizQuestion] {
        let category = filters.category.flatMap(QuizCategory.init(rawValue:)) ?? .generalKnowledge
        let difficulty = filters.difficulty.flatMap(QuizDifficulty.init(rawValue:)) ?? .easy
        return quizzes(for: category, difficulty: difficulty).randomElement() ?? []
    }

    // MARK: - Builder

    /// Возвращает замыкание, собирающее вопрос с уже подставленными темой и сложностью,
    /// чтобы в файлах с контентом каждый вопрос занимал одну читаемую строку.
    static func makeQuestion(
        _ category: QuizCategory,
        _ difficulty: QuizDifficulty
    ) -> (_ question: String, _ correct: String, _ incorrect: [String]) -> QuizQuestion {
        { question, correct, incorrect in
            QuizQuestion(
                type: "multiple",
                difficulty: difficulty.rawValue,
                category: category.displayName,
                question: question,
                correctAnswer: correct,
                incorrectAnswers: incorrect
            )
        }
    }
}
