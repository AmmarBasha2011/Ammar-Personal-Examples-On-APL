# مثال 979644 — جملة: ناخد الكلمات المتماثلة، نطبّق أول حرف، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter pal, map first, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979644-words-pal-first-desc.apl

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
    لو w == w[::-1]:
      r.أضف(w[0])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("dog ocean data"), [], "حالة 2")
تأكد_يساوي(ف("level ocean lazy quick brown cloud"), ["l"], "حالة 3")
تأكد_يساوي(ف("noon level loop kayak the garden tent noon"), ["n", "n", "l", "k"], "حالة 4")
تأكد_يساوي(ف("dog tent light banana item list jumps purple"), [], "حالة 5")
