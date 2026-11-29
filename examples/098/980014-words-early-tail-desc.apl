# مثال 980014 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter early, map tail, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980014-words-early-tail-desc.apl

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
تأكد_يساوي(ف("dog stone garden"), ["og", "arden"], "حالة 2")
تأكد_يساوي(ف("fox light apple bridge eye"), ["ye", "ridge", "pple", "ox", "ight"], "حالة 3")
تأكد_يساوي(ف("yellow night tent item item bridge loop"), ["tem", "tem", "ridge", "oop"], "حالة 4")
تأكد_يساوي(ف("silver banana pencil tree code stone"), ["ode", "anana"], "حالة 5")
