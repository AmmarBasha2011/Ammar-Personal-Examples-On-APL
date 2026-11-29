# مثال 717515 — جملة: ناخد الكلمات غير the، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter nothe, map revup, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717515-words-nothe-revup-desc.apl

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
      r.أضف(w[::-1].علوي())
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("orange light the"), ["THGIL", "EGNARO"], "حالة 2")
تأكد_يساوي(ف("forest night rocket data light star"), ["TSEROF", "THGIN", "THGIL", "TEKCOR", "RATS", "ATAD"], "حالة 3")
تأكد_يساوي(ف("fox the market pencil summer window dog"), ["XOF", "WODNIW", "TEKRAM", "REMMUS", "LICNEP", "GOD"], "حالة 4")
تأكد_يساوي(ف("level market level stone fox lazy banana loop dog"), ["YZAL", "XOF", "TEKRAM", "POOL", "LEVEL", "LEVEL", "GOD", "ENOTS", "ANANAB"], "حالة 5")
