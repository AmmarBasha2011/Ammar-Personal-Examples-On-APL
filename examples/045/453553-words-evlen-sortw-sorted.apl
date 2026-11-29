# مثال 453553 — جملة: ناخد الكلمات طولها زوجي، نطبّق حروف الكلمة مرتبة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter evlen, map sortw, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453553-words-evlen-sortw-sorted.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("lazy lazy cloud"), ["alyz", "alyz"], "حالة 2")
تأكد_يساوي(ف("kayak dog cloud cloud"), [], "حالة 3")
تأكد_يساوي(ف("lazy window kayak night forest purple tree"), ["alyz", "dinoww", "eert", "eforst", "elppru"], "حالة 4")
تأكد_يساوي(ف("banana planet yellow quick orange noon loop the over"), ["aaabnn", "aegnor", "aelnpt", "ellowy", "eorv", "loop", "nnoo"], "حالة 5")
