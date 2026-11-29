# مثال 981055 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق العكس بحروف كبيرة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter late, map revup, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/981055-words-late-revup-join.apl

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
      r.أضف(w[::-1].علوي())
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("level loop yellow"), "WOLLEY", "حالة 2")
تأكد_يساوي(ف("jumps banana apple bridge"), "", "حالة 3")
تأكد_يساوي(ف("lazy ocean window kayak quick"), "NAECO WODNIW KCIUQ", "حالة 4")
تأكد_يساوي(ف("winter banana level cloud stone level cloud list"), "RETNIW ENOTS", "حالة 5")
