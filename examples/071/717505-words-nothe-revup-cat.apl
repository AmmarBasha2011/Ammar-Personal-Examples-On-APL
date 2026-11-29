# مثال 717505 — جملة: ناخد الكلمات غير the، نطبّق العكس بحروف كبيرة، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter nothe, map revup, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717505-words-nothe-revup-cat.apl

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
      r.أضف(w[::-1].علوي())
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("rocket"), "TEKCOR", "حالة 2")
تأكد_يساوي(ف("over list river noon light"), "REVOTSILREVIRNOONTHGIL", "حالة 3")
تأكد_يساوي(ف("yellow pencil fox kayak radar garden banana tree"), "WOLLEYLICNEPXOFKAYAKRADARNEDRAGANANABEERT", "حالة 4")
تأكد_يساوي(ف("kayak jumps code lazy tent radar tent winter"), "KAYAKSPMUJEDOCYZALTNETRADARTNETRETNIW", "حالة 5")
