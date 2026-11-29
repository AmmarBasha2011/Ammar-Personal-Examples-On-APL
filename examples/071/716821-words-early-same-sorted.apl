# مثال 716821 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter early, map same, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716821-words-early-same-sorted.apl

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
      r.أضف(w)
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("bridge"), ["bridge"], "حالة 2")
تأكد_يساوي(ف("banana item forest tent"), ["banana", "forest", "item"], "حالة 3")
تأكد_يساوي(ف("data jumps summer night forest fox yellow"), ["data", "forest", "fox", "jumps"], "حالة 4")
تأكد_يساوي(ف("market pencil loop orange pencil orange radar"), ["loop"], "حالة 5")
