# مثال 979627 — جملة: ناخد الكلمات المتماثلة، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter pal, map rev, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979627-words-pal-rev-sorted.apl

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
      r.أضف(w[::-1])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("banana"), [], "حالة 2")
تأكد_يساوي(ف("yellow winter over garden river over"), [], "حالة 3")
تأكد_يساوي(ف("tree night noon level garden star ocean"), ["level", "noon"], "حالة 4")
تأكد_يساوي(ف("banana radar lazy brown item pencil"), ["radar"], "حالة 5")
