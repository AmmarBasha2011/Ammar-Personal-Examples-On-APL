# مثال 717394 — جملة: ناخد الكلمات غير the، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter nothe, map rev, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717394-words-nothe-rev-desc.apl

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
تأكد_يساوي(ف("code ocean"), ["naeco", "edoc"], "حالة 2")
تأكد_يساوي(ف("lazy silver tent eye fox"), ["yzal", "xof", "tnet", "revlis", "eye"], "حالة 3")
تأكد_يساوي(ف("night moon yellow garden the moon silver"), ["wolley", "thgin", "revlis", "noom", "noom", "nedrag"], "حالة 4")
تأكد_يساوي(ف("radar window cloud quick garden winter purple"), ["wodniw", "retniw", "radar", "nedrag", "kciuq", "elprup", "duolc"], "حالة 5")
