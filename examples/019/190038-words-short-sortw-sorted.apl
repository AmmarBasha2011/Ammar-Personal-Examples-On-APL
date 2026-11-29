# مثال 190038 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق حروف الكلمة مرتبة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter short, map sortw, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190038-words-short-sortw-sorted.apl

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
تأكد_يساوي(ف("kayak radar"), ["aadrr", "aakky"], "حالة 2")
تأكد_يساوي(ف("summer apple banana forest forest"), ["aelpp"], "حالة 3")
تأكد_يساوي(ف("purple code jumps over window brown tent winter"), ["bnorw", "cdeo", "entt", "eorv", "jmpsu"], "حالة 4")
تأكد_يساوي(ف("forest silver market star jumps fox tree"), ["arst", "eert", "fox", "jmpsu"], "حالة 5")
