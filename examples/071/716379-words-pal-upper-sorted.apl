# مثال 716379 — جملة: ناخد الكلمات المتماثلة، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter pal, map upper, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716379-words-pal-upper-sorted.apl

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
      r.أضف(w.علوي())
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("kayak summer data"), ["KAYAK"], "حالة 2")
تأكد_يساوي(ف("brown yellow level brown river code"), ["LEVEL"], "حالة 3")
تأكد_يساوي(ف("stone item ocean star tent the lazy radar"), ["RADAR"], "حالة 4")
تأكد_يساوي(ف("star summer jumps summer moon noon over winter list"), ["NOON"], "حالة 5")
