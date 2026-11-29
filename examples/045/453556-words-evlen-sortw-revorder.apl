# مثال 453556 — جملة: ناخد الكلمات طولها زوجي، نطبّق حروف الكلمة مرتبة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter evlen, map sortw, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453556-words-evlen-sortw-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("dog"), [], "حالة 2")
تأكد_يساوي(ف("bridge apple pencil kayak dog"), ["ceilnp", "bdegir"], "حالة 3")
تأكد_يساوي(ف("list quick list silver market fox"), ["aekmrt", "eilrsv", "ilst", "ilst"], "حالة 4")
تأكد_يساوي(ف("over orange light noon yellow over window data pencil"), ["ceilnp", "aadt", "dinoww", "eorv", "ellowy", "nnoo", "aegnor", "eorv"], "حالة 5")
