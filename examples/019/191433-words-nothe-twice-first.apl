# مثال 191433 — جملة: ناخد الكلمات غير the، نطبّق تكرار الكلمة، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter nothe, map twice, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191433-words-nothe-twice-first.apl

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
    لو w != "the":
      r.أضف(w + w)
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("tree garden"), "treetree", "حالة 2")
تأكد_يساوي(ف("apple winter over list the quick"), "appleapple", "حالة 3")
تأكد_يساوي(ف("purple dog cloud bridge cloud forest item"), "purplepurple", "حالة 4")
تأكد_يساوي(ف("kayak jumps the pencil quick list yellow planet the"), "kayakkayak", "حالة 5")
