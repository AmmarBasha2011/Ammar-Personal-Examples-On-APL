# مثال 979557 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق حروف الكلمة مرتبة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter vend, map sortw, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979557-words-vend-sortw-desc.apl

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
    لو w[-1] في "aeiou":
      r.أضف("".ضم(sorted(w)))
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("brown"), [], "حالة 2")
تأكد_يساوي(ف("bridge silver night lazy quick"), ["bdegir"], "حالة 3")
تأكد_يساوي(ف("stone tent noon item level"), ["enost"], "حالة 4")
تأكد_يساوي(ف("night bridge rocket light brown orange the window eye"), ["eht", "eey", "bdegir", "aegnor"], "حالة 5")
