import 'package:flutter/material.dart';

class CardModel {
  final String image;
  final Suit suit;
  final String value;

  CardModel({required this.image, required this.suit, required this.value});

  factory CardModel.fromJson(Map<String, dynamic> json) {
    return CardModel(
      image: json['image'],
      suit: stringToSuit(json['suit']),
      value: json['value'],
    );
  }

  static Suit stringToSuit(String suit) {
    switch (suit.toLowerCase().trim()) {
      case 'hearts':
        return Suit.hearts;
      case 'clubs':
        return Suit.clubs;
      case 'diamonds':
        return Suit.diamonds;
      case 'spades':
        return Suit.spades;
      default:
        throw Exception('Invalid suit: $suit');
    }
  }

  static String suitToString(Suit suit) {
    switch (suit) {
      case Suit.hearts:
        return 'hearts';
      case Suit.clubs:
        return 'clubs';
      case Suit.diamonds:
        return 'diamonds';
      case Suit.spades:
        return 'spades';
    }
  }

  static String suitToUnicode(Suit suit) {
    switch (suit) {
      case Suit.hearts:
        return '♥';
      case Suit.clubs:
        return '♣';
      case Suit.diamonds:
        return '♦';
      case Suit.spades:
        return '♠';
    }
  }

  static Color suitToColor(Suit suit) {
    switch (suit) {
      case Suit.hearts:
      case Suit.diamonds:
        return Colors.red;
      case Suit.clubs:
      case Suit.spades:
        return Colors.black;
    }
  }
}

enum Suit { hearts, clubs, diamonds, spades }
