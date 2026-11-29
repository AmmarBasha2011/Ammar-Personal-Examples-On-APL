# مثال 191312 — جملة: ناخد الكلمات اللي طولها 6 بالظبط، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter exact, map revup, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191312-words-exact-revup-desc.apl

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
    لو طول(w) == 6:
      r.أضف(w[::-1].علوي())
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("quick yellow light"), ["WOLLEY"], "حالة 2")
تأكد_يساوي(ف("data pencil jumps lazy market"), ["TEKRAM", "LICNEP"], "حالة 3")
تأكد_يساوي(ف("item forest quick eye brown light rocket kayak"), ["TSEROF", "TEKCOR"], "حالة 4")
تأكد_يساوي(ف("purple moon level silver light tent cloud kayak window"), ["WODNIW", "REVLIS", "ELPRUP"], "حالة 5")
