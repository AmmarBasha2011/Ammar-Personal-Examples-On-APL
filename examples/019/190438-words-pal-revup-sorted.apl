# مثال 190438 — جملة: ناخد الكلمات المتماثلة، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter pal, map revup, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190438-words-pal-revup-sorted.apl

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
      r.أضف(w[::-1].علوي())
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("cloud"), [], "حالة 2")
تأكد_يساوي(ف("fox tent jumps forest moon orange"), [], "حالة 3")
تأكد_يساوي(ف("market silver garden over the bridge kayak"), ["KAYAK"], "حالة 4")
تأكد_يساوي(ف("kayak planet purple eye item eye garden loop"), ["EYE", "EYE", "KAYAK"], "حالة 5")
