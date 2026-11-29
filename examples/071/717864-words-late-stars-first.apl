# مثال 717864 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الكلمة بين نجمتين، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter late, map stars, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717864-words-late-stars-first.apl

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
      r.أضف("*" + w + "*")
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("level quick"), "*quick*", "حالة 2")
تأكد_يساوي(ف("winter summer orange over light window"), "*winter*", "حالة 3")
تأكد_يساوي(ف("river moon kayak light banana stone"), "*river*", "حالة 4")
تأكد_يساوي(ف("fox fox orange level apple light"), "*orange*", "حالة 5")
