# مثال 716850 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق التحويل لكبير، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter hasa, map upper, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716850-words-hasa-upper-revorder.apl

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
      r.أضف(w.علوي())
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("brown banana"), ["BANANA"], "حالة 2")
تأكد_يساوي(ف("quick winter ocean tent data"), ["DATA", "OCEAN"], "حالة 3")
تأكد_يساوي(ف("loop eye tent market level data over"), ["DATA", "MARKET"], "حالة 4")
تأكد_يساوي(ف("over bridge tree summer banana silver stone"), ["BANANA"], "حالة 5")
