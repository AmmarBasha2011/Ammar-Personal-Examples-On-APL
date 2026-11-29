# مثال 717474 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter nothe, map tail, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717474-words-nothe-tail-desc.apl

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
    لو w != "the":
      r.أضف(w[1:])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("planet"), ["lanet"], "حالة 2")
تأكد_يساوي(ف("lazy over night apple"), ["ver", "pple", "ight", "azy"], "حالة 3")
تأكد_يساوي(ف("lazy eye over light the"), ["ye", "ver", "ight", "azy"], "حالة 4")
تأكد_يساوي(ف("silver tree kayak planet loop tent"), ["ree", "oop", "lanet", "ilver", "ent", "ayak"], "حالة 5")
