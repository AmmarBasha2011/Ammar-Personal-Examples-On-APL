# مثال 191491 — جملة: ناخد الكلمات غير the، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter nothe, map revup, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191491-words-nothe-revup-desc.apl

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
تأكد_يساوي(ف("window data"), ["WODNIW", "ATAD"], "حالة 2")
تأكد_يساوي(ف("data dog quick dog night"), ["THGIN", "KCIUQ", "GOD", "GOD", "ATAD"], "حالة 3")
تأكد_يساوي(ف("dog dog loop kayak code brown"), ["POOL", "NWORB", "KAYAK", "GOD", "GOD", "EDOC"], "حالة 4")
تأكد_يساوي(ف("dog bridge garden loop code tent yellow market"), ["WOLLEY", "TNET", "TEKRAM", "POOL", "NEDRAG", "GOD", "EGDIRB", "EDOC"], "حالة 5")
