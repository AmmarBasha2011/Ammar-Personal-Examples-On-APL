# مثال 191464 — جملة: ناخد الكلمات غير the، نطبّق حروف الكلمة مرتبة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter nothe, map sortw, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191464-words-nothe-sortw-desc.apl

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
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("fox"), ["fox"], "حالة 2")
تأكد_يساوي(ف("fox night fox dog"), ["ghint", "fox", "fox", "dgo"], "حالة 3")
تأكد_يساوي(ف("noon banana jumps market loop night"), ["nnoo", "loop", "jmpsu", "ghint", "aekmrt", "aaabnn"], "حالة 4")
تأكد_يساوي(ف("apple banana over stone window night forest summer"), ["ghint", "eorv", "enost", "emmrsu", "eforst", "dinoww", "aelpp", "aaabnn"], "حالة 5")
