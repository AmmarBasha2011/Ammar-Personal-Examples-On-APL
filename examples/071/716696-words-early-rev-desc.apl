# مثال 716696 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter early, map rev, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716696-words-early-rev-desc.apl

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
      r.أضف(w[::-1])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("planet night window"), [], "حالة 2")
تأكد_يساوي(ف("code eye river kayak quick"), ["kayak", "eye", "edoc"], "حالة 3")
تأكد_يساوي(ف("moon tree moon brown lazy purple window fox"), ["yzal", "xof", "nworb"], "حالة 4")
تأكد_يساوي(ف("moon code code pencil ocean river night apple yellow"), ["elppa", "edoc", "edoc"], "حالة 5")
