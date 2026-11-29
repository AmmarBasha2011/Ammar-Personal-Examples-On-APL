# مثال 717191 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter uniq, map same, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717191-words-uniq-same-sorted.apl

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
      r.أضف(w)
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("night"), ["night"], "حالة 2")
تأكد_يساوي(ف("pencil bridge forest list yellow"), ["bridge", "forest", "list", "pencil"], "حالة 3")
تأكد_يساوي(ف("garden quick night fox rocket kayak the"), ["fox", "garden", "night", "quick", "rocket", "the"], "حالة 4")
تأكد_يساوي(ف("fox winter noon forest night stone brown light data"), ["brown", "forest", "fox", "light", "night", "stone", "winter"], "حالة 5")
