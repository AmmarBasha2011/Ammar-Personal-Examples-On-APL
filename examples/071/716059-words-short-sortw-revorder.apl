# مثال 716059 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق حروف الكلمة مرتبة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter short, map sortw, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716059-words-short-sortw-revorder.apl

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
    لو طول(w) < 6:
      r.أضف("".ضم(sorted(w)))
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("dog eye"), ["eey", "dgo"], "حالة 2")
تأكد_يساوي(ف("pencil moon loop level yellow window"), ["eellv", "loop", "mnoo"], "حالة 3")
تأكد_يساوي(ف("tree silver list market banana brown noon"), ["nnoo", "bnorw", "ilst", "eert"], "حالة 4")
تأكد_يساوي(ف("eye cloud brown brown market the star"), ["arst", "eht", "bnorw", "bnorw", "cdlou", "eey"], "حالة 5")
