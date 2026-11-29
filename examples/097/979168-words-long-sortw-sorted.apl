# مثال 979168 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق حروف الكلمة مرتبة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter long, map sortw, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979168-words-long-sortw-sorted.apl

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
    لو طول(w) > 3:
      r.أضف("".ضم(sorted(w)))
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("night planet market"), ["aekmrt", "aelnpt", "ghint"], "حالة 2")
تأكد_يساوي(ف("loop fox radar winter"), ["aadrr", "einrtw", "loop"], "حالة 3")
تأكد_يساوي(ف("eye banana eye tent silver cloud kayak planet"), ["aaabnn", "aakky", "aelnpt", "cdlou", "eilrsv", "entt"], "حالة 4")
تأكد_يساوي(ف("data light star tent dog purple"), ["aadt", "arst", "elppru", "entt", "ghilt"], "حالة 5")
