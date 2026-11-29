# مثال 717356 — جملة: ناخد الكلمات غير the، نطبّق التحويل لكبير، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter nothe, map upper, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717356-words-nothe-upper-cat.apl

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
    لو w != "the":
      r.أضف(w.علوي())
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("forest"), "FOREST", "حالة 2")
تأكد_يساوي(ف("list radar ocean cloud quick"), "LISTRADAROCEANCLOUDQUICK", "حالة 3")
تأكد_يساوي(ف("tent list garden kayak eye river river"), "TENTLISTGARDENKAYAKEYERIVERRIVER", "حالة 4")
تأكد_يساوي(ف("banana level eye purple fox over forest"), "BANANALEVELEYEPURPLEFOXOVERFOREST", "حالة 5")
