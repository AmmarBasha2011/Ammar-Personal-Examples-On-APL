# مثال 453359 — جملة: ناخد الكلمات المتماثلة، نطبّق آخر حرف، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter pal, map last, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453359-words-pal-last-sorted.apl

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
      r.أضف(w[-1])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("level bridge fox"), ["l"], "حالة 2")
تأكد_يساوي(ف("yellow apple winter garden list"), [], "حالة 3")
تأكد_يساوي(ف("tree the river yellow silver code"), [], "حالة 4")
تأكد_يساوي(ف("silver stone noon moon data rocket dog list"), ["n"], "حالة 5")
