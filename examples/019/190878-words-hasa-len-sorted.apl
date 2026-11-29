# مثال 190878 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق طول الكلمة كنص، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter hasa, map len, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190878-words-hasa-len-sorted.apl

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
    لو "a" في w:
      r.أضف(str(طول(w)))
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("orange cloud yellow"), ["6"], "حالة 2")
تأكد_يساوي(ف("light winter rocket moon"), [], "حالة 3")
تأكد_يساوي(ف("forest orange purple brown market forest pencil"), ["6", "6"], "حالة 4")
تأكد_يساوي(ف("winter loop code apple stone rocket loop river window"), ["5"], "حالة 5")
