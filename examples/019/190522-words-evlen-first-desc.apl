# مثال 190522 — جملة: ناخد الكلمات طولها زوجي، نطبّق أول حرف، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter evlen, map first, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190522-words-evlen-first-desc.apl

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
      r.أضف(w[0])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("jumps noon tree"), ["t", "n"], "حالة 2")
تأكد_يساوي(ف("eye star item kayak"), ["s", "i"], "حالة 3")
تأكد_يساوي(ف("brown forest bridge bridge loop window quick code"), ["w", "l", "f", "c", "b", "b"], "حالة 4")
تأكد_يساوي(ف("window noon code river rocket forest window window"), ["w", "w", "w", "r", "n", "f", "c"], "حالة 5")
