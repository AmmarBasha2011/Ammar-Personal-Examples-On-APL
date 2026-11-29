# مثال 715992 — جملة: ناخد الكلمات الكلمات الأقصر من 4 حروف، نطبّق التحويل لكبير، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter short, map upper, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/715992-words-short-upper-revorder.apl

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
    لو طول(w) < 4:
      r.أضف(w.علوي())
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("star star"), [], "حالة 2")
تأكد_يساوي(ف("moon level moon yellow lazy"), [], "حالة 3")
تأكد_يساوي(ف("loop silver stone garden orange dog stone rocket"), ["DOG"], "حالة 4")
تأكد_يساوي(ف("garden forest pencil code tree fox lazy"), ["FOX"], "حالة 5")
