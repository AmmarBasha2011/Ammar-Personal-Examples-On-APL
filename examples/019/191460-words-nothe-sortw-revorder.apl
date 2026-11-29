# مثال 191460 — جملة: ناخد الكلمات غير the، نطبّق حروف الكلمة مرتبة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter nothe, map sortw, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191460-words-nothe-sortw-revorder.apl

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
تأكد_يساوي(ف("noon"), ["nnoo"], "حالة 2")
تأكد_يساوي(ف("fox tree silver winter"), ["einrtw", "eilrsv", "eert", "fox"], "حالة 3")
تأكد_يساوي(ف("fox over garden the silver"), ["eilrsv", "adegnr", "eorv", "fox"], "حالة 4")
تأكد_يساوي(ف("light orange list lazy silver apple garden loop loop"), ["loop", "loop", "adegnr", "aelpp", "eilrsv", "alyz", "ilst", "aegnor", "ghilt"], "حالة 5")
