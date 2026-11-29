# مثال 452817 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter long, map rev, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/452817-words-long-rev-desc.apl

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
    لو طول(w) > 3:
      r.أضف(w[::-1])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("ocean forest moon"), ["tserof", "noom", "naeco"], "حالة 2")
تأكد_يساوي(ف("moon over over summer purple"), ["revo", "revo", "remmus", "noom", "elprup"], "حالة 3")
تأكد_يساوي(ف("loop brown market forest lazy"), ["yzal", "tserof", "tekram", "pool", "nworb"], "حالة 4")
تأكد_يساوي(ف("data level dog over jumps tent market window summer"), ["wodniw", "tnet", "tekram", "spmuj", "revo", "remmus", "level", "atad"], "حالة 5")
