# مثال 190413 — جملة: ناخد الكلمات المتماثلة، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter pal, map twice, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190413-words-pal-twice-desc.apl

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
تأكد_يساوي(ف("night radar"), ["radarradar"], "حالة 2")
تأكد_يساوي(ف("bridge yellow data dog"), [], "حالة 3")
تأكد_يساوي(ف("bridge list list brown pencil"), [], "حالة 4")
تأكد_يساوي(ف("apple noon window tent banana ocean silver tree apple"), ["noonnoon"], "حالة 5")
