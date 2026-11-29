# مثال 190637 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter evlen, map stars, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190637-words-evlen-stars-sorted.apl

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
      r.أضف("*" + w + "*")
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("lazy"), ["*lazy*"], "حالة 2")
تأكد_يساوي(ف("ocean tree eye market fox rocket"), ["*market*", "*rocket*", "*tree*"], "حالة 3")
تأكد_يساوي(ف("light brown code item level bridge"), ["*bridge*", "*code*", "*item*"], "حالة 4")
تأكد_يساوي(ف("bridge market brown rocket fox data summer night river"), ["*bridge*", "*data*", "*market*", "*rocket*", "*summer*"], "حالة 5")
