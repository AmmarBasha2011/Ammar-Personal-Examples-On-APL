# مثال 453765 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق العكس بحروف كبيرة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter early, map revup, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453765-words-early-revup-join.apl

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
    لو w[0] < "m":
      r.أضف(w[::-1].علوي())
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("moon"), "", "حالة 2")
تأكد_يساوي(ف("level item orange dog"), "LEVEL METI GOD", "حالة 3")
تأكد_يساوي(ف("planet over summer ocean kayak noon summer"), "KAYAK", "حالة 4")
تأكد_يساوي(ف("banana item bridge jumps river rocket forest cloud"), "ANANAB METI EGDIRB SPMUJ TSEROF DUOLC", "حالة 5")
