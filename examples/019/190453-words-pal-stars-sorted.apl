# مثال 190453 — جملة: ناخد الكلمات المتماثلة، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter pal, map stars, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190453-words-pal-stars-sorted.apl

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
      r.أضف("*" + w + "*")
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("radar banana banana"), ["*radar*"], "حالة 2")
تأكد_يساوي(ف("ocean quick the planet data item"), [], "حالة 3")
تأكد_يساوي(ف("stone ocean pencil cloud tree rocket the"), [], "حالة 4")
تأكد_يساوي(ف("bridge star level planet eye noon"), ["*eye*", "*level*", "*noon*"], "حالة 5")
