# مثال 979863 — جملة: ناخد الكلمات طولها زوجي، نطبّق العكس بحروف كبيرة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter evlen, map revup, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979863-words-evlen-revup-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("jumps data"), ["ATAD"], "حالة 2")
تأكد_يساوي(ف("level fox brown river"), [], "حالة 3")
تأكد_يساوي(ف("stone level purple eye night"), ["ELPRUP"], "حالة 4")
تأكد_يساوي(ف("river orange ocean purple lazy kayak eye level the"), ["YZAL", "ELPRUP", "EGNARO"], "حالة 5")
