⍝ Question 2: Everyone Has Someone, Does Someone Have Everyone?

⎕IO ← 1

⍝ Part B: Logic to APL
⍝ R[i;j] means person i knows person j.
⍝ Each expression must work for any nonempty square Boolean matrix R
⍝ and return a scalar Boolean.

R ← 3 3⍴1 1 0  0 1 0  1 0 1

⍝ 1. Everyone knows someone: ∀x ∃y R(x,y)
⍝ TODO: expression
⍝ Result on original matrix: TODO

⍝ 2. Someone knows everyone: ∃x ∀y R(x,y)
⍝ TODO: expression
⍝ Result on original matrix: TODO

⍝ 3. Someone is known by everyone: ∃y ∀x R(x,y)
⍝ TODO: expression
⍝ Result on original matrix: TODO

⍝ Use Your Expressions: 
⍝ Change as few entries of the original R as possible so someone knows
⍝ everyone, but nobody is known by everyone. Keep diagonal entries as 1.

⍝ TODO: assign your modified matrix to R and display it.

⍝ Changed entries (row, column) and number of changes: TODO

⍝ Run the same three expressions on the modified R.

⍝ Everyone knows someone:
⍝ TODO: expression
⍝ Result: TODO

⍝ Someone knows everyone:
⍝ TODO: expression
⍝ Result: TODO

⍝ Someone is known by everyone:
⍝ TODO: expression
⍝ Result: TODO


⍝ Explanation (2-3 sentences (short))
⍝ How do your expressions distinguish "someone knows everyone" from
⍝ "someone is known by everyone"?
⍝ TODO:
⍝
⍝

