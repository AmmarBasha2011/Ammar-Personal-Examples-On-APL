# مثال 454720 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق أول حرفين، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter late, map two, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454720-words-late-two-first.apl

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
      r.أضف(w[:2])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("eye"), "", "حالة 2")
تأكد_يساوي(ف("rocket market star market level over"), "ro", "حالة 3")
تأكد_يساوي(ف("pencil dog level night data planet tent jumps"), "pe", "حالة 4")
تأكد_يساوي(ف("stone night jumps market fox kayak river moon over"), "st", "حالة 5")
