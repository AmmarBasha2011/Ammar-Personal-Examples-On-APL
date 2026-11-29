# مثال 191498 — جملة: ناخد الكلمات غير the، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter nothe, map same, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191498-words-nothe-same-sorted.apl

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
      r.أضف(w)
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("night star"), ["night", "star"], "حالة 2")
تأكد_يساوي(ف("list radar cloud apple summer"), ["apple", "cloud", "list", "radar", "summer"], "حالة 3")
تأكد_يساوي(ف("tent night code code fox moon cloud"), ["cloud", "code", "code", "fox", "moon", "night", "tent"], "حالة 4")
تأكد_يساوي(ف("item winter loop bridge silver market"), ["bridge", "item", "loop", "market", "silver", "winter"], "حالة 5")
