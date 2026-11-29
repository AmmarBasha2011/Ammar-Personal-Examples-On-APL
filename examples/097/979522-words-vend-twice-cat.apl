# مثال 979522 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق تكرار الكلمة، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter vend, map twice, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979522-words-vend-twice-cat.apl

# نقسم الجملة لكلمات
# نفلتر ونحوّل ونجمع

دالة تأكد_يساوي(فعلي, متوقع, اسم):
  لو فعلي != متوقع:
    اطبع "فشل:", اسم
    اطبع "  متوقع:", متوقع
    اطبع "  فعلي:", فعلي
    قياسي_نظام_اخرج(1)
  اطبع "ناجح:", اسم

دالة ف(s):
  r = []
  لكل w في s.تقسيم():
    لو w[-1] في "aeiou":
      r.أضف(w + w)
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("radar"), "", "حالة 2")
تأكد_يساوي(ف("rocket tree noon fox code"), "treetreecodecode", "حالة 3")
تأكد_يساوي(ف("over apple radar window radar"), "appleapple", "حالة 4")
تأكد_يساوي(ف("apple code kayak market apple eye pencil"), "appleapplecodecodeappleappleeyeeye", "حالة 5")
