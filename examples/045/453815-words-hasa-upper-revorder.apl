# مثال 453815 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق التحويل لكبير، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter hasa, map upper, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453815-words-hasa-upper-revorder.apl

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
تأكد_يساوي(ف("lazy data"), ["DATA", "LAZY"], "حالة 2")
تأكد_يساوي(ف("ocean rocket lazy silver"), ["LAZY", "OCEAN"], "حالة 3")
تأكد_يساوي(ف("apple brown loop ocean lazy noon item"), ["LAZY", "OCEAN", "APPLE"], "حالة 4")
تأكد_يساوي(ف("item orange tent bridge tent tent over purple"), ["ORANGE"], "حالة 5")
