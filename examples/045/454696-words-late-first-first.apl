# مثال 454696 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق أول حرف، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter late, map first, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454696-words-late-first-first.apl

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
    لو w[0] >= "m":
      r.أضف(w[0])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("star quick level"), "s", "حالة 2")
تأكد_يساوي(ف("eye brown market moon river"), "m", "حالة 3")
تأكد_يساوي(ف("level pencil orange garden moon forest"), "p", "حالة 4")
تأكد_يساوي(ف("garden noon stone item bridge level bridge market noon"), "n", "حالة 5")
