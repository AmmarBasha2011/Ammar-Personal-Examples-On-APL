# مثال 191256 — جملة: ناخد الكلمات اللي طولها 4 بالظبط، نطبّق آخر حرف، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter exact, map last, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191256-words-exact-last-desc.apl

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
    لو طول(w) == 4:
      r.أضف(w[-1])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("orange stone orange"), [], "حالة 2")
تأكد_يساوي(ف("banana the level item eye noon"), ["n", "m"], "حالة 3")
تأكد_يساوي(ف("night purple yellow ocean banana pencil purple list"), ["t"], "حالة 4")
تأكد_يساوي(ف("ocean fox list window jumps fox"), ["t"], "حالة 5")
