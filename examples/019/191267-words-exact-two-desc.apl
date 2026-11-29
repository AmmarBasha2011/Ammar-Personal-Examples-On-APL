# مثال 191267 — جملة: ناخد الكلمات اللي طولها 5 بالظبط، نطبّق أول حرفين، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter exact, map two, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191267-words-exact-two-desc.apl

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
    لو طول(w) == 5:
      r.أضف(w[:2])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("night"), ["ni"], "حالة 2")
تأكد_يساوي(ف("bridge rocket moon over jumps"), ["ju"], "حالة 3")
تأكد_يساوي(ف("silver window quick pencil winter radar planet"), ["ra", "qu"], "حالة 4")
تأكد_يساوي(ف("dog river dog banana level radar tree apple stone"), ["st", "ri", "ra", "le", "ap"], "حالة 5")
