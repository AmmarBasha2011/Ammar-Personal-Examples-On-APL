# مثال 979359 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق أول حرف، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter vstart, map first, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979359-words-vstart-first-first.apl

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
      r.أضف(w[0])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("star market rocket"), "", "حالة 2")
تأكد_يساوي(ف("tree star eye summer"), "e", "حالة 3")
تأكد_يساوي(ف("orange over jumps list planet brown dog radar"), "o", "حالة 4")
تأكد_يساوي(ف("the stone item lazy silver night moon the"), "i", "حالة 5")
