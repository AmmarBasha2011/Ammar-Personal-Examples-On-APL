# مثال 453512 — جملة: ناخد الكلمات طولها زوجي، نطبّق أول حرفين، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter evlen, map two, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453512-words-evlen-two-sorted.apl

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
      r.أضف(w[:2])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("the"), [], "حالة 2")
تأكد_يساوي(ف("pencil pencil window winter data"), ["da", "pe", "pe", "wi", "wi"], "حالة 3")
تأكد_يساوي(ف("night the pencil light pencil"), ["pe", "pe"], "حالة 4")
تأكد_يساوي(ف("list planet banana fox item bridge list cloud"), ["ba", "br", "it", "li", "li", "pl"], "حالة 5")
