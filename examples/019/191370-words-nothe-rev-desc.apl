# مثال 191370 — جملة: ناخد الكلمات غير the، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter nothe, map rev, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191370-words-nothe-rev-desc.apl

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
تأكد_يساوي(ف("banana stone winter"), ["retniw", "enots", "ananab"], "حالة 2")
تأكد_يساوي(ف("window tree bridge item pencil"), ["wodniw", "meti", "licnep", "egdirb", "eert"], "حالة 3")
تأكد_يساوي(ف("summer garden planet market jumps window"), ["wodniw", "tenalp", "tekram", "spmuj", "remmus", "nedrag"], "حالة 4")
تأكد_يساوي(ف("pencil purple tree fox the loop tree"), ["xof", "pool", "licnep", "elprup", "eert", "eert"], "حالة 5")
