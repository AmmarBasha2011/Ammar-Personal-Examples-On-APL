# مثال 717246 — جملة: ناخد الكلمات اللي طولها 6 بالظبط، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter exact, map rev, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717246-words-exact-rev-desc.apl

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
    لو طول(w) == 6:
      r.أضف(w[::-1])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("planet light"), ["tenalp"], "حالة 2")
تأكد_يساوي(ف("bridge market cloud kayak"), ["tekram", "egdirb"], "حالة 3")
تأكد_يساوي(ف("yellow orange loop silver rocket garden night kayak"), ["wolley", "tekcor", "revlis", "nedrag", "egnaro"], "حالة 4")
تأكد_يساوي(ف("apple river item tree ocean over"), [], "حالة 5")
