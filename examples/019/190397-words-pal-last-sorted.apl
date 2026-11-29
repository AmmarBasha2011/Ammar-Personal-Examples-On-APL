# مثال 190397 — جملة: ناخد الكلمات المتماثلة، نطبّق آخر حرف، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter pal, map last, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190397-words-pal-last-sorted.apl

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
تأكد_يساوي(ف("noon pencil eye"), ["e", "n"], "حالة 2")
تأكد_يساوي(ف("code bridge ocean rocket"), [], "حالة 3")
تأكد_يساوي(ف("bridge river code orange radar summer orange tent"), ["r"], "حالة 4")
تأكد_يساوي(ف("item moon quick code moon data apple ocean light"), [], "حالة 5")
