# Design Documentation

## 1. Overview

This folder contains the design documentation for the Digital Controller project developed as part of the SWYNEX VLSI Design Internship.

The documentation describes the expected logical behavior of the controller and the assumptions considered during RTL implementation and simulation.

## 2. Documentation Files

### 2.1 truth_table.md

This file contains the truth table of the digital controller.

It describes the relationship between:
- Reset
- Enable
- Input A
- Input B
- Expected output

It also explains the priority of reset and enable conditions.

### 2.2 clock_reset_assumptions.md

This file documents the operating assumptions of the design, including:

- Clock signal characteristics.
- Positive-edge-triggered operation.
- Active-high synchronous reset.
- Reset priority.
- Enable behavior.
- Registered output behavior.
- Design limitations and simulation environment.

## 3. Design Behavior Summary

The controller follows the conditions below:

| Condition | Output |
|---|---|
| Reset = 1 | 0 |
| Reset = 0, Enable = 0 | 0 |
| Reset = 0, Enable = 1, A = 0, B = 0 | 0 |
| Reset = 0, Enable = 1, A = 0, B = 1 | 0 |
| Reset = 0, Enable = 1, A = 1, B = 0 | 0 |
| Reset = 0, Enable = 1, A = 1, B = 1 | 1 |

The output is updated only at the positive edge of the clock.

## 4. Verification Reference

The functional verification results are maintained separately in:

`Validation/validation_results.csv`

Simulation screenshots and supporting evidence are maintained in:

`Evidence/`

## 5. Purpose

These documents provide the design specifications and operating assumptions required to understand, reproduce, and review the Digital Controller implementation.