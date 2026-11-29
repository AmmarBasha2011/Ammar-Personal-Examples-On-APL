# مثال 716854 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter hasa, map upper, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716854-words-hasa-upper-desc.apl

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
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("moon"), [], "حالة 2")
تأكد_يساوي(ف("pencil radar ocean banana"), ["RADAR", "OCEAN", "BANANA"], "حالة 3")
تأكد_يساوي(ف("orange yellow pencil banana data stone orange moon"), ["ORANGE", "ORANGE", "DATA", "BANANA"], "حالة 4")
تأكد_يساوي(ف("ocean brown list banana garden moon"), ["OCEAN", "GARDEN", "BANANA"], "حالة 5")
