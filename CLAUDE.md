# Parking Lot Management System

## Purpose

This project is a learning exercise for Swift programming language using Test-Driven Development (TDD) principles. The goal is to build a CLI parking lot management system while exploring Swift programming paradigms, patterns, best practices, and language-specific details.

## Problem Statement

Building an automated ticketing system for a multi-storey parking lot that:
- Allocates nearest available slots to entering cars
- Issues tickets with car registration and color information
- Tracks parked cars and available slots
- Provides government-required reporting capabilities
- Supports both interactive CLI and file-based input

## Learning Objectives Achieved

- ✅ Swift syntax, semantics, and conventions
- ✅ TDD methodology in Swift using XCTest
- ✅ Value types vs reference types (struct vs class)
- ✅ Error handling with throwing functions and custom error types
- ✅ Access control and encapsulation patterns
- ✅ Optionals and nil safety (`?`, `!`, optional chaining)
- ✅ Protocol-oriented programming (`Equatable` with automatic synthesis)
- ✅ Collections and functional programming (`enumerated()`, `firstIndex(of:)`, `map`)
- ✅ Modern Swift features (regex literals, property observers)
- ✅ Domain modeling and value objects with validation

## Implementation Complete

**Core Domain Models:**
- `ParkingLot` - Main parking lot with configurable floors and spots
- `Car` - Vehicle with color and validated license plate
- `LicensePlate` - Value object with regex validation
- `PositiveNumber` - Reusable value object for positive integers
- `ParkingReceipt` - Immutable ticket with location and timestamp

**Key Features Implemented:**
- ✅ Park cars in nearest available spots
- ✅ Vacate spots with receipt validation
- ✅ Comprehensive error handling and validation
- ✅ Full test coverage with edge cases
- ✅ Memory-safe 2D array management
- ✅ Immutable value objects with encapsulation

**Remaining Features** (from SPEC.md):
- Find cars by color
- Find car location by license plate
- Find parking slots by car color
- CLI interface
- File input processing

See SPEC.md for complete requirements.