# مثال 190764 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter early, map tail, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190764-words-early-tail-desc.apl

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
    لو w[0] < "m":
      r.أضف(w[1:])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("kayak lazy summer"), ["azy", "ayak"], "حالة 2")
تأكد_يساوي(ف("stone fox fox stone banana code"), ["ox", "ox", "ode", "anana"], "حالة 3")
تأكد_يساوي(ف("light purple winter market the star item quick"), ["tem", "ight"], "حالة 4")
تأكد_يساوي(ف("apple market lazy dog summer planet winter"), ["pple", "og", "azy"], "حالة 5")
