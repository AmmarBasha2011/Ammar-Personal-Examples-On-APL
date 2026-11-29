# مثال 453486 — جملة: ناخد الكلمات طولها زوجي، نطبّق أول حرف، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter evlen, map first, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453486-words-evlen-first-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("level tree ocean"), ["t"], "حالة 2")
تأكد_يساوي(ف("orange jumps data garden item level"), ["d", "g", "i", "o"], "حالة 3")
تأكد_يساوي(ف("dog fox noon rocket market star"), ["m", "n", "r", "s"], "حالة 4")
تأكد_يساوي(ف("night window winter winter winter brown winter night noon"), ["n", "w", "w", "w", "w", "w"], "حالة 5")
