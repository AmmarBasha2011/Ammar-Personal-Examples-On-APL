# مثال 454358 — جملة: ناخد الكلمات غير the، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter nothe, map rev, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454358-words-nothe-rev-desc.apl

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
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("apple"), ["elppa"], "حالة 2")
تأكد_يساوي(ف("loop over jumps jumps river radar"), ["spmuj", "spmuj", "revo", "revir", "radar", "pool"], "حالة 3")
تأكد_يساوي(ف("pencil data yellow apple ocean"), ["wolley", "naeco", "licnep", "elppa", "atad"], "حالة 4")
تأكد_يساوي(ف("lazy quick bridge light data pencil"), ["yzal", "thgil", "licnep", "kciuq", "egdirb", "atad"], "حالة 5")
