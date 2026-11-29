# مثال 190407 — جملة: ناخد الكلمات المتماثلة، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter pal, map twice, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190407-words-pal-twice-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("planet"), [], "حالة 2")
تأكد_يساوي(ف("bridge forest loop radar market ocean"), ["radarradar"], "حالة 3")
تأكد_يساوي(ف("forest purple eye quick orange"), ["eyeeye"], "حالة 4")
تأكد_يساوي(ف("the bridge night planet apple bridge fox"), [], "حالة 5")
