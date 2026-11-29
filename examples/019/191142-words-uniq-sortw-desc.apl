# مثال 191142 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق حروف الكلمة مرتبة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter uniq, map sortw, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191142-words-uniq-sortw-desc.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف("".ضم(sorted(w)))
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("over yellow"), ["eorv"], "حالة 2")
تأكد_يساوي(ف("the pencil star the banana"), ["eht", "eht", "ceilnp", "arst"], "حالة 3")
تأكد_يساوي(ف("purple forest over market orange"), ["eorv", "eforst", "aekmrt", "aegnor"], "حالة 4")
تأكد_يساوي(ف("ocean window dog cloud over lazy"), ["eorv", "dgo", "cdlou", "alyz", "aceno"], "حالة 5")
