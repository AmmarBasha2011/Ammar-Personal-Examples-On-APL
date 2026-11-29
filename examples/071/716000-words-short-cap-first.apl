# مثال 716000 — جملة: ناخد الكلمات الكلمات الأقصر من 4 حروف، نطبّق الحرف الأول كبير، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter short, map cap, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716000-words-short-cap-first.apl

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
      r.أضف(w[0].علوي() + w[1:])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("lazy tree summer"), "", "حالة 2")
تأكد_يساوي(ف("radar rocket tree silver moon radar"), "", "حالة 3")
تأكد_يساوي(ف("item winter pencil moon the summer tent"), "The", "حالة 4")
تأكد_يساوي(ف("data eye brown silver tent data stone planet silver"), "Eye", "حالة 5")
