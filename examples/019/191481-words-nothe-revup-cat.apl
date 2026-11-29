# مثال 191481 — جملة: ناخد الكلمات غير the، نطبّق العكس بحروف كبيرة، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter nothe, map revup, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191481-words-nothe-revup-cat.apl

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
تأكد_يساوي(ف("night banana"), "THGINANANAB", "حالة 2")
تأكد_يساوي(ف("winter jumps market over moon pencil"), "RETNIWSPMUJTEKRAMREVONOOMLICNEP", "حالة 3")
تأكد_يساوي(ف("lazy winter silver forest cloud apple over"), "YZALRETNIWREVLISTSEROFDUOLCELPPAREVO", "حالة 4")
تأكد_يساوي(ف("ocean code tent cloud purple orange garden quick brown"), "NAECOEDOCTNETDUOLCELPRUPEGNARONEDRAGKCIUQNWORB", "حالة 5")
