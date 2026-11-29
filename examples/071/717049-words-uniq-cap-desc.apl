# مثال 717049 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الحرف الأول كبير، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter uniq, map cap, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717049-words-uniq-cap-desc.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف(w[0].علوي() + w[1:])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("dog"), ["Dog"], "حالة 2")
تأكد_يساوي(ف("river rocket the pencil"), ["The", "Rocket", "Pencil"], "حالة 3")
تأكد_يساوي(ف("night garden brown loop dog"), ["Night", "Garden", "Dog", "Brown"], "حالة 4")
تأكد_يساوي(ف("purple tent forest stone level tree river kayak jumps"), ["Stone", "Jumps", "Forest"], "حالة 5")
