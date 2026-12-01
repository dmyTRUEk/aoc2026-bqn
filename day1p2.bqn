path ← ⊑ •args
# path ← "day1.example"
#text ← •FChars path
text ← •FLines path
input ← •ParseFloat¨ text

# ⍷ - dedup
# answer ← ⌽⍉∨⍉(⊒≍⊣)∧input
# answer ← (⍷≍((/⁼)⊒∧))input
# answer ← 3↑∨⍉⌽(⍷≍/⁼∘⊐)input
# answer ← ×´3↑1⊏⍉∨⍉⌽(⍷≍/⁼∘⊐)input
answer ← ×´3↑⌽1⊏⍉∨⍉⌽(⍷≍/⁼∘⊐)input

# answer ← 0

#•Out answer
•Show answer
