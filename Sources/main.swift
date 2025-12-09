//
//  main.swift
//  ML
//
//  Created by Paulo Henrique on 29/01/25.
//

import Foundation
import MLX
import MLXLinalg
import MLXNN


func cleasingText(_ text: String) -> String {
    var processedText = text
    
    let pattern = "[!@#$£'(),\n\"%^*-?\\.:;~`0-9]"
    processedText = processedText.replacingOccurrences(of: pattern, with: " ", options: .regularExpression)
    
    processedText = processedText.replacingOccurrences(of: "\\[|\\]", with: " ", options: .regularExpression)
    
    processedText = processedText.lowercased()
    
    return processedText
    
}

let stopWords: Set<String> = [
    "i", "me", "my", "myself", "we", "our", "ours", "ourselves", "you", "your", "yours", "yourself",
    "yourselves", "he", "him", "his", "himself", "she", "her", "hers", "herself", "it", "its", "itself",
    "they", "them", "their", "theirs", "themselves", "what", "which", "who", "whom", "this", "that", "these",
    "those", "am", "is", "are", "was", "were", "be", "been", "being", "have", "has", "had", "having", "do",
    "does", "did", "doing", "a", "an", "the", "and", "but", "if", "or", "because", "as", "until", "while",
    "of", "at", "by", "for", "with", "about", "against", "between", "into", "through", "during", "before",
    "after", "above", "below", "to", "from", "up", "down", "in", "out", "on", "off", "over", "under", "again",
    "further", "then", "once"
]

func removeStopwords(from text: String) -> String {
    let words = text.lowercased().components(separatedBy: .whitespacesAndNewlines)
    return words.filter { !stopWords.contains($0) }.joined(separator: " ")
}


// Dados de treinamento e rótulos
let trainTexts = [
    "The government announced a new policy reform.", // Política
    "The local team won the championship last night.", // Esportes
    "The president signed a new economic agreement.",  // Política
    "The soccer player scored a hat-trick.", // Esportes
    "The Senate passed a new law to increase healthcare funding.",  // Política
    "The national football team is preparing for the World Cup qualifiers.", // Esportes
    "The prime minister addressed the nation on economic growth strategies.",  // Política
    "The tennis player won the Grand Slam after an intense final.", // Esportes
    "The government introduced new tax regulations aimed at the wealthy.", // Política
    "The basketball team secured a place in the finals with a dominant performance.", // Esportes
    "A major political debate is scheduled for next week regarding climate change policies.",  // Política
    "The marathon was won by an athlete who set a new world record.", // Esportes
    "The president announced a new environmental protection initiative.",  // Política
    "The hockey team is celebrating their victory after the finals.", // Esportes
    "The government is investing in renewable energy sources for the future.",  // Política
    "A new sports league is being introduced with international teams.", // Esportes
    "The economy saw significant growth following the new government reforms.",  // Política
    "The political party proposed new reforms in education and healthcare.",  // Política
    "The government discussed measures to reduce unemployment in the country.",  // Política
    "The basketball team won the championship after a thrilling final match.", // Esportes
    "New education bill sparks controversy in Congress.", // Política
    "Star quarterback signs record-breaking contract extension.", // Esportes
    "Government announces new sanctions against rival nation.", // Política
    "Local cycling team wins international competition.", // Esportes
    "Debate intensifies over proposed healthcare legislation.", // Política
    "World-renowned swimmer breaks own world record.", // Esportes
    "President to visit key allies in upcoming foreign trip.", // Política
    "Major league announces expansion to new city.", // Esportes
    "Parliament votes on controversial immigration policy.", // Política
    "Young prodigy wins national chess championship.", // Esportes
    "City council approves new budget plan.", // Política
    "Formula 1 driver secures pole position for tomorrow's race.", // Esportes
    "Opposition party calls for early elections.", // Política
    "Golf superstar wins major tournament after playoff.", // Esportes
    "International summit focuses on trade and security.", // Política
    "Record attendance at national sporting event.", // Esportes
    "New legislation aims to combat online misinformation.", // Política
    "Surprise victory for underdog team in playoffs.", // Esportes
    "Minister resigns amidst corruption allegations.", // Política
    "Breaking: Team wins gold in final seconds of game.", // Esportes
    "Senate confirms new Supreme Court justice.", // Política
    "Champion boxer prepares for upcoming title defense.", // Esportes
    "Tax cuts proposal faces strong opposition.", // Política
    "National team qualifies for global tournament.", // Esportes
    "Diplomatic talks aim to resolve border dispute.", // Política
    "Cycling team dominates national championship.", // Esportes
    "Controversial law passes final parliamentary hurdle.", // Política
    "Football club announces signing of international star.", // Esportes
    "Government unveils new infrastructure spending plan.", // Política
    "American runner wins Olympic gold in track and field.", // Esportes
    "Economic indicators show signs of recovery.", // Política
    "Baseball team clinches division title.", // Esportes
    "Political scandal erupts after leaked documents.", // Política
    "Basketball player breaks all-time scoring record.", // Esportes
    "Leaders meet to discuss climate change crisis.", // Política
    "Local swimmer wins multiple medals at regional meet.", // Esportes
    "New regulations on tech industry announced.", // Política
    "Tennis player announces retirement tour.", // Esportes
    "President addresses nation on economic challenges.", // Política
    "Soccer team advances to cup final after thrilling victory.", // Esportes
    "French Minister makes agreement with Brazilian government" // Política

]


let labels = ["Política", "Esportes"]

let trainLabels = [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 0, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0] // 0: Política, 1: Esportes

// Dados de teste
let testTexts = [
    "The senator introduced a bill to reform education policies.", // 0 Política
    "The baseball team won their first championship in over a decade.", // 1 Esportes
    "A new international agreement was signed to combat climate change.", // 0 Política
    "The Olympic Games will feature new sports disciplines next year.", // 1 Esportes
    "The president held a press conference about national security measures.", // 0 Política
    "Real Madrid player announces retirement", // 1 Esportes
    "Government coalition in danger of collapse after key vote.", // 0 Política
    "Tennis star announces comeback after injury.", // 1 Esportes
    "Economic stimulus package debated in parliament.", // 0 Política
    "Local hero wins gold medal at international games.", // 1 Esportes
    "Prime Minister faces confidence vote next week.", // 0 Política
    "New franchise breaks attendance records in debut season." // 1 Esportes
]

let testTrueLabels = [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1]



// Processamento dos textos
actor TokenProcessor {
    var allTokens: [String] = []

    func processTexts(_ texts: [String]) async -> [[String]] {
        return await withTaskGroup(of: [String].self) { group in
            for text in texts {
                group.addTask {
                    let cleaned = cleasingText(removeStopwords(from: text))
                    let tokens = cleaned.split(separator: " ").map { String($0) }
                    return tokens
                }
            }

            var result: [[String]] = []
            for await tokens in group {
                await self.addTokens(tokens)
                result.append(tokens)
            }
            return result
        }
    }

    func addTokens(_ tokens: [String]) async {
        allTokens.append(contentsOf: tokens)
    }
}

let tokenProcessor = TokenProcessor()

// Processando treino e teste
let processedTrainTexts = await tokenProcessor.processTexts(trainTexts)
let processedTestTexts = await tokenProcessor.processTexts(testTexts)


// Criando vocabulário
let uniqueWords = Array(Set(await tokenProcessor.allTokens))
let wordToIndex = Dictionary(uniqueWords.enumerated().map { ($1, $0) }, uniquingKeysWith: { $1 })

// Convertendo textos em índices
func convertToIndex(_ texts: [[String]]) -> [[Int]] {
    return texts.map { tokens in tokens.map { wordToIndex[$0]! } }
}

let indexedTrainTexts = convertToIndex(processedTrainTexts)
let indexedTestTexts = convertToIndex(processedTestTexts)


// Criando MLXArrays
let trainArray = indexedTrainTexts.map { MLXArray($0) }
let testArray = indexedTestTexts.map { MLXArray($0) }

// Embedding
let embeddingDim = 4
let embeddingLayer = Embedding(embeddingCount: uniqueWords.count, dimensions: embeddingDim)

let embeddedTrainVectors = trainArray.map {
    let embeddings = embeddingLayer($0)
    return embeddings.mean(axes: [0]).reshaped([1, embeddingDim])
}
let embeddedTestVectors = testArray.map {
    let embeddings = embeddingLayer($0)
    return embeddings.mean(axes: [0]).reshaped([1, embeddingDim])
}

let trainMLXArray = concatenated(embeddedTrainVectors, axis: 0)
let testMLXArray = concatenated(embeddedTestVectors, axis: 0)

let trainLabelsMLX = MLXArray(trainLabels)

var correctPredictions = 0
var testPredictions: [Int] = []

for (i, testVector) in testMLXArray.enumerated() {

    let distances = norm(trainMLXArray - testVector, axes: [1])
    let k = 3

    let kNearestIndices = argSort(distances)[..<k]
    let kNearestLabels = trainLabelsMLX[kNearestIndices]

    let prediction = {
        let count = MLXArray.zeros([2], dtype: .int32)
        for label in kNearestLabels {
            count[label] = count[label] + 1
        }
        return count.argMax().item(Int.self)
    }()

    testPredictions.append(prediction)

    let trueLabel = testTrueLabels[i]
    let predictionLabelName = labels[prediction]
    let trueLabelName = labels[trueLabel]

    var predictionResult = "Incorreta"
    if prediction == trueLabel {
        correctPredictions += 1
        predictionResult = "Correta"
    }

    print("Notícia \(i+1) - Predição: \(predictionLabelName), Real: \(trueLabelName) - Classificação: \(predictionResult)")
}

let accuracy = Double(correctPredictions) / Double(testTexts.count)
print("\nAcurácia do KNN nos dados de teste: \(accuracy * 100)%")
