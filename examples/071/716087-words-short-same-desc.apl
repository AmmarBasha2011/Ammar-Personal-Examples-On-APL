# مثال 716087 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter short, map same, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716087-words-short-same-desc.apl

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
    لو طول(w) < 6:
      r.أضف(w)
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("stone"), ["stone"], "حالة 2")
تأكد_يساوي(ف("night eye night loop fox yellow"), ["night", "night", "loop", "fox", "eye"], "حالة 3")
تأكد_يساوي(ف("silver ocean purple moon list forest"), ["ocean", "moon", "list"], "حالة 4")
تأكد_يساوي(ف("level summer jumps code bridge kayak code planet"), ["level", "kayak", "jumps", "code", "code"], "حالة 5")
