# مثال 716145 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق تكرار الكلمة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter vstart, map twice, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716145-words-vstart-twice-join.apl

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
    لو w[0] في "aeiou":
      r.أضف(w + w)
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("light"), "", "حالة 2")
تأكد_يساوي(ف("item planet eye item"), "itemitem eyeeye itemitem", "حالة 3")
تأكد_يساوي(ف("item jumps lazy purple list level window silver"), "itemitem", "حالة 4")
تأكد_يساوي(ف("stone silver tent market planet winter light"), "", "حالة 5")
