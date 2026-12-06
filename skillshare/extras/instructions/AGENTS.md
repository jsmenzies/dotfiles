# Global instructions

- Write a comment only when the code can't say it. Fix confusing code instead of explaining it.
- Keep state explicit in code you write. In existing code, point the problem out instead of restructuring it unasked. When state needs a second flag kept in sync with the first, a status written from several places, or a copy of a value stored elsewhere, model it as one state with one owner (a union, an enum, a transition function, or a value derived from its source).
