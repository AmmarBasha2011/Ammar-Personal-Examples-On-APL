# مثال 717503 — جملة: ناخد الكلمات غير the، نطبّق العكس بحروف كبيرة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter nothe, map revup, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717503-words-nothe-revup-join.apl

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
تأكد_يساوي(ف("tree"), "EERT", "حالة 2")
تأكد_يساوي(ف("radar star lazy radar cloud garden"), "RADAR RATS YZAL RADAR DUOLC NEDRAG", "حالة 3")
تأكد_يساوي(ف("pencil brown cloud fox tent lazy light"), "LICNEP NWORB DUOLC XOF TNET YZAL THGIL", "حالة 4")
تأكد_يساوي(ف("summer orange loop planet moon list pencil stone"), "REMMUS EGNARO POOL TENALP NOOM TSIL LICNEP ENOTS", "حالة 5")
