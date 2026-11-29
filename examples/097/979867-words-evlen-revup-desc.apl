# مثال 979867 — جملة: ناخد الكلمات طولها زوجي، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter evlen, map revup, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979867-words-evlen-revup-desc.apl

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
    لو طول(w) % 2 == 0:
      r.أضف(w[::-1].علوي())
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("list fox"), ["TSIL"], "حالة 2")
تأكد_يساوي(ف("lazy moon tree market radar"), ["YZAL", "TEKRAM", "NOOM", "EERT"], "حالة 3")
تأكد_يساوي(ف("window planet apple lazy market river garden"), ["YZAL", "WODNIW", "TENALP", "TEKRAM", "NEDRAG"], "حالة 4")
تأكد_يساوي(ف("the radar lazy list pencil apple night tent"), ["YZAL", "TSIL", "TNET", "LICNEP"], "حالة 5")
