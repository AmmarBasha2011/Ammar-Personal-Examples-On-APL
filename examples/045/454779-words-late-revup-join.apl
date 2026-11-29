# مثال 454779 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق العكس بحروف كبيرة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter late, map revup, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454779-words-late-revup-join.apl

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
تأكد_يساوي(ف("brown noon code"), "NOON", "حالة 2")
تأكد_يساوي(ف("noon yellow window jumps purple fox"), "NOON WOLLEY WODNIW ELPRUP", "حالة 3")
تأكد_يساوي(ف("apple window lazy ocean tent"), "WODNIW NAECO TNET", "حالة 4")
تأكد_يساوي(ف("orange night light moon quick quick planet"), "EGNARO THGIN NOOM KCIUQ KCIUQ TENALP", "حالة 5")
