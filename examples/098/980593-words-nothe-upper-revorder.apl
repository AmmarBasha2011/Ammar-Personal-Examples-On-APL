# مثال 980593 — جملة: ناخد الكلمات غير the، نطبّق التحويل لكبير، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter nothe, map upper, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980593-words-nothe-upper-revorder.apl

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
تأكد_يساوي(ف("the loop"), ["LOOP"], "حالة 2")
تأكد_يساوي(ف("fox forest kayak light fox"), ["FOX", "LIGHT", "KAYAK", "FOREST", "FOX"], "حالة 3")
تأكد_يساوي(ف("the brown apple lazy star apple"), ["APPLE", "STAR", "LAZY", "APPLE", "BROWN"], "حالة 4")
تأكد_يساوي(ف("kayak ocean bridge over garden night"), ["NIGHT", "GARDEN", "OVER", "BRIDGE", "OCEAN", "KAYAK"], "حالة 5")
