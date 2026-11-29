# مثال 980734 — جملة: ناخد الكلمات غير the، نطبّق العكس بحروف كبيرة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter nothe, map revup, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980734-words-nothe-revup-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("brown purple"), "NWORB ELPRUP", "حالة 2")
تأكد_يساوي(ف("loop silver dog brown list"), "POOL REVLIS GOD NWORB TSIL", "حالة 3")
تأكد_يساوي(ف("orange noon kayak winter tent loop list"), "EGNARO NOON KAYAK RETNIW TNET POOL TSIL", "حالة 4")
تأكد_يساوي(ف("stone tent apple dog stone rocket"), "ENOTS TNET ELPPA GOD ENOTS TEKCOR", "حالة 5")
