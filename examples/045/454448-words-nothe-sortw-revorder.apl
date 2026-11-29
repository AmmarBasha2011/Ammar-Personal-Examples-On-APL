# مثال 454448 — جملة: ناخد الكلمات غير the، نطبّق حروف الكلمة مرتبة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter nothe, map sortw, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454448-words-nothe-sortw-revorder.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("list garden jumps"), ["jmpsu", "adegnr", "ilst"], "حالة 2")
تأكد_يساوي(ف("quick rocket orange stone list"), ["ilst", "enost", "aegnor", "cekort", "cikqu"], "حالة 3")
تأكد_يساوي(ف("light noon orange purple data kayak tree"), ["eert", "aakky", "aadt", "elppru", "aegnor", "nnoo", "ghilt"], "حالة 4")
تأكد_يساوي(ف("banana loop market quick quick window river garden cloud"), ["cdlou", "adegnr", "eirrv", "dinoww", "cikqu", "cikqu", "aekmrt", "loop", "aaabnn"], "حالة 5")
