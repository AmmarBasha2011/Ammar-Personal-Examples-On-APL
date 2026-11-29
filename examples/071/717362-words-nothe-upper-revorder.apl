# مثال 717362 — جملة: ناخد الكلمات غير the، نطبّق التحويل لكبير، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter nothe, map upper, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717362-words-nothe-upper-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("dog data"), ["DATA", "DOG"], "حالة 2")
تأكد_يساوي(ف("quick radar level planet"), ["PLANET", "LEVEL", "RADAR", "QUICK"], "حالة 3")
تأكد_يساوي(ف("lazy data loop night brown loop jumps"), ["JUMPS", "LOOP", "BROWN", "NIGHT", "LOOP", "DATA", "LAZY"], "حالة 4")
تأكد_يساوي(ف("code forest lazy tent light rocket jumps light dog"), ["DOG", "LIGHT", "JUMPS", "ROCKET", "LIGHT", "TENT", "LAZY", "FOREST", "CODE"], "حالة 5")
