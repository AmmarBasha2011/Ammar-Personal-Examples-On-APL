# مثال 717172 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق العكس بحروف كبيرة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter uniq, map revup, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717172-words-uniq-revup-join.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف(w[::-1].علوي())
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("river banana summer"), "", "حالة 2")
تأكد_يساوي(ف("silver silver apple orange tent"), "REVLIS REVLIS EGNARO", "حالة 3")
تأكد_يساوي(ف("kayak jumps market over code night silver over"), "SPMUJ TEKRAM REVO EDOC THGIN REVLIS REVO", "حالة 4")
تأكد_يساوي(ف("quick bridge level brown star night dog"), "KCIUQ EGDIRB NWORB RATS THGIN GOD", "حالة 5")
