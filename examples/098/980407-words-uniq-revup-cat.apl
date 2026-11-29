# مثال 980407 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق العكس بحروف كبيرة، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter uniq, map revup, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980407-words-uniq-revup-cat.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف(w[::-1].علوي())
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("purple dog rocket"), "GODTEKCOR", "حالة 2")
تأكد_يساوي(ف("forest brown item winter kayak"), "TSEROFNWORBMETIRETNIW", "حالة 3")
تأكد_يساوي(ف("purple star winter forest tent dog eye"), "RATSRETNIWTSEROFGOD", "حالة 4")
تأكد_يساوي(ف("eye light silver eye market level code"), "THGILREVLISTEKRAMEDOC", "حالة 5")
