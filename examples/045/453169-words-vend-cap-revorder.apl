# مثال 453169 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق الحرف الأول كبير، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter vend, map cap, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453169-words-vend-cap-revorder.apl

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
    لو w[-1] في "aeiou":
      r.أضف(w[0].علوي() + w[1:])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("light night pencil"), [], "حالة 2")
تأكد_يساوي(ف("market kayak data over loop dog"), ["Data"], "حالة 3")
تأكد_يساوي(ف("apple winter tree data river cloud fox code"), ["Code", "Data", "Tree", "Apple"], "حالة 4")
تأكد_يساوي(ف("dog eye level the moon orange apple level"), ["Apple", "Orange", "The", "Eye"], "حالة 5")
