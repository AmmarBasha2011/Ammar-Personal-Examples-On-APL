# مثال 717091 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق آخر حرف، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter uniq, map last, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717091-words-uniq-last-join.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف(w[-1])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("lazy level item"), "y m", "حالة 2")
تأكد_يساوي(ف("ocean apple level data kayak lazy"), "n y", "حالة 3")
تأكد_يساوي(ف("yellow night bridge banana night purple night"), "t e t t", "حالة 4")
تأكد_يساوي(ف("river rocket silver code river loop banana cloud light"), "t r e d t", "حالة 5")
