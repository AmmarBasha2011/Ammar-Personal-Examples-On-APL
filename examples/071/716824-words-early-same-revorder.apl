# مثال 716824 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الكلمة كما هي، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter early, map same, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716824-words-early-same-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("fox market"), ["fox"], "حالة 2")
تأكد_يساوي(ف("jumps noon fox river moon"), ["fox", "jumps"], "حالة 3")
تأكد_يساوي(ف("planet banana dog brown loop cloud apple"), ["apple", "cloud", "loop", "brown", "dog", "banana"], "حالة 4")
تأكد_يساوي(ف("code planet cloud radar river banana stone"), ["banana", "cloud", "code"], "حالة 5")
