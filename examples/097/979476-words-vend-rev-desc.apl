# مثال 979476 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter vend, map rev, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979476-words-vend-rev-desc.apl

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
    لو w[-1] في "aeiou":
      r.أضف(w[::-1])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("eye lazy"), ["eye"], "حالة 2")
تأكد_يساوي(ف("code eye lazy cloud data the"), ["eye", "eht", "edoc", "atad"], "حالة 3")
تأكد_يساوي(ف("market data apple market jumps item data"), ["elppa", "atad", "atad"], "حالة 4")
تأكد_يساوي(ف("light tent eye jumps bridge radar code star brown"), ["eye", "egdirb", "edoc"], "حالة 5")
