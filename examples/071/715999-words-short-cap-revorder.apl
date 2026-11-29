# مثال 715999 — جملة: ناخد الكلمات الكلمات الأقصر من 5 حروف، نطبّق الحرف الأول كبير، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter short, map cap, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/715999-words-short-cap-revorder.apl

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
    لو طول(w) < 5:
      r.أضف(w[0].علوي() + w[1:])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("data"), ["Data"], "حالة 2")
تأكد_يساوي(ف("garden planet forest river"), [], "حالة 3")
تأكد_يساوي(ف("star kayak noon loop summer code"), ["Code", "Loop", "Noon", "Star"], "حالة 4")
تأكد_يساوي(ف("moon window ocean stone tent rocket night lazy kayak"), ["Lazy", "Tent", "Moon"], "حالة 5")
