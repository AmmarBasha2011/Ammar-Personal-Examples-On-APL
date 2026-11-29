# مثال 716424 — جملة: ناخد الكلمات المتماثلة، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter pal, map twice, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716424-words-pal-twice-sorted.apl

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
تأكد_يساوي(ف("level"), ["levellevel"], "حالة 2")
تأكد_يساوي(ف("forest lazy apple eye data"), ["eyeeye"], "حالة 3")
تأكد_يساوي(ف("jumps kayak eye over jumps stone market kayak"), ["eyeeye", "kayakkayak", "kayakkayak"], "حالة 4")
تأكد_يساوي(ف("tree banana ocean tent silver quick winter"), [], "حالة 5")
