# مثال 191457 — جملة: ناخد الكلمات غير the، نطبّق حروف الكلمة مرتبة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter nothe, map sortw, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191457-words-nothe-sortw-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("forest"), ["eforst"], "حالة 2")
تأكد_يساوي(ف("lazy light item ocean yellow"), ["aceno", "alyz", "eimt", "ellowy", "ghilt"], "حالة 3")
تأكد_يساوي(ف("level brown loop code noon eye"), ["bnorw", "cdeo", "eellv", "eey", "loop", "nnoo"], "حالة 4")
تأكد_يساوي(ف("data garden level window loop window dog banana light"), ["aaabnn", "aadt", "adegnr", "dgo", "dinoww", "dinoww", "eellv", "ghilt", "loop"], "حالة 5")
