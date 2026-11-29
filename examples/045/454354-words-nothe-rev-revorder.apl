# مثال 454354 — جملة: ناخد الكلمات غير the، نطبّق عكس الكلمة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter nothe, map rev, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454354-words-nothe-rev-revorder.apl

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
      r.أضف(w[::-1])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("kayak apple the"), ["elppa", "kayak"], "حالة 2")
تأكد_يساوي(ف("pencil yellow light planet apple"), ["elppa", "tenalp", "thgil", "wolley", "licnep"], "حالة 3")
تأكد_يساوي(ف("apple brown rocket code night loop silver light"), ["thgil", "revlis", "pool", "thgin", "edoc", "tekcor", "nworb", "elppa"], "حالة 4")
تأكد_يساوي(ف("star star silver tent star yellow stone loop eye"), ["eye", "pool", "enots", "wolley", "rats", "tnet", "revlis", "rats", "rats"], "حالة 5")
