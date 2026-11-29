# مثال 716426 — جملة: ناخد الكلمات المتماثلة، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter pal, map twice, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716426-words-pal-twice-desc.apl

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
    لو w == w[::-1]:
      r.أضف(w + w)
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("fox silver lazy"), [], "حالة 2")
تأكد_يساوي(ف("silver summer banana star yellow over"), [], "حالة 3")
تأكد_يساوي(ف("star orange list silver radar"), ["radarradar"], "حالة 4")
تأكد_يساوي(ف("silver radar lazy eye data night brown data night"), ["radarradar", "eyeeye"], "حالة 5")
