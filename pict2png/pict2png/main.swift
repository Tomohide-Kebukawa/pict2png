//
//  main.swift
//  pict2png
//
//  Created by 癸生川知秀 on 2025/09/10.
//
import Foundation
import Cocoa

/// PICT形式の画像をPNG形式に変換します。
/// - Parameters:
///   - inputPath: 変換元のPICTファイルのパス
///   - outputPath: 変換先のPNGファイルのパス
func convertPictToPng(inputPath: String, outputPath: String) {
	// 入力ファイルが存在するか確認
	guard FileManager.default.fileExists(atPath: inputPath) else {
		print("エラー: 入力ファイルが見つかりません。 \(inputPath)")
		return
	}
	
	// PICT形式の画像をNSImageとして読み込み
	guard let image = NSImage(contentsOfFile: inputPath) else {
		print("エラー: PICT画像を読み込めませんでした。 \(inputPath)")
		return
	}
	
	// NSImageからPNGデータを作成
	guard let tiffRepresentation = image.tiffRepresentation,
		  let imageRep = NSBitmapImageRep(data: tiffRepresentation),
		  let pngData = imageRep.representation(using: .png, properties: [:]) else {
		print("エラー: 画像データをPNG形式に変換できませんでした。")
		return
	}
	
	// PNGデータをファイルに書き込み
	do {
		try pngData.write(to: URL(fileURLWithPath: outputPath))
		print("成功: \(inputPath) を \(outputPath) に変換しました。")
	} catch {
		print("エラー: ファイルの書き込みに失敗しました。 \(error.localizedDescription)")
	}
}

// コマンドライン引数の処理
let arguments = CommandLine.arguments

// 引数が不足している場合は使用方法を表示
guard arguments.count == 3 else {
	print("使用方法: swift pict_to_png_converter.swift <入力ファイル.pict> <出力ファイル.png>")
	exit(1)
}

let inputFile = arguments[1]
let outputFile = arguments[2]

// 変換処理を実行
convertPictToPng(inputPath: inputFile, outputPath: outputFile)
