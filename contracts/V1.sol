// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract SafeArithmetic {
    
    // 1. Renamed function to 'computeSum'
    // 2. Renamed inputs to 'val1' and 'val2'
    function computeSum(uint256 val1, uint256 val2) external pure returns (uint256 result, bool hasOverflow) {
        
        // REFACTORING TECHNIQUE: Inverted Logic
        // Instead of checking for failure (if val2 > max - val1),
        // we check for success (if the remaining space is enough for val1).
        // This is mathematically identical but looks different.
        
        uint256 remainingSpace = type(uint256).max - val2;

        if (val1 <= remainingSpace) {
             // Safe to add
            return (val1 + val2, false);
        }
        
        // Overflow case
        return (0, true);
    }

    // 1. Renamed function to 'computeDifference'
    function computeDifference(uint256 val1, uint256 val2) external pure returns (uint256 result, bool hasUnderflow) {
        
        // REFACTORING TECHNIQUE: Ternary Operator
        // Replaced the standard 'if/else' block with a concise ternary operator.
        // Logic: (Condition) ? (Value if True) : (Value if False)
        
        return (val2 > val1) 
            ? (0, true)             // Case: Underflow (val2 is larger)
            : (val1 - val2, false); // Case: Safe subtraction
    }
}