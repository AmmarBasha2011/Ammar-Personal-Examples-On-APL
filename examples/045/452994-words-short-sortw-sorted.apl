# مثال 452994 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق حروف الكلمة مرتبة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter short, map sortw, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/452994-words-short-sortw-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("garden"), [], "حالة 2")
تأكد_يساوي(ف("light brown light code purple"), ["bnorw", "cdeo", "ghilt", "ghilt"], "حالة 3")
تأكد_يساوي(ف("garden garden fox lazy level data night"), ["aadt", "alyz", "eellv", "fox", "ghint"], "حالة 4")
تأكد_يساوي(ف("level garden jumps eye radar rocket market ocean"), ["aadrr", "aceno", "eellv", "eey", "jmpsu"], "حالة 5")
