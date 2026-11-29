# مثال 716617 — جملة: ناخد الكلمات طولها زوجي، نطبّق العكس بحروف كبيرة، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter evlen, map revup, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716617-words-evlen-revup-cat.apl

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
    لو طول(w) % 2 == 0:
      r.أضف(w[::-1].علوي())
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("tent"), "TNET", "حالة 2")
تأكد_يساوي(ف("purple garden noon light over"), "ELPRUPNEDRAGNOONREVO", "حالة 3")
تأكد_يساوي(ف("stone tree tree quick purple the yellow"), "EERTEERTELPRUPWOLLEY", "حالة 4")
تأكد_يساوي(ف("level yellow tent banana code silver purple"), "WOLLEYTNETANANABEDOCREVLISELPRUP", "حالة 5")
