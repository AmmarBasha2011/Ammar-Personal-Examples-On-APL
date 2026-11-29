# مثال 454132 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق العكس بحروف كبيرة، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter uniq, map revup, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454132-words-uniq-revup-cat.apl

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
تأكد_يساوي(ف("brown"), "NWORB", "حالة 2")
تأكد_يساوي(ف("purple quick moon quick list"), "KCIUQKCIUQTSIL", "حالة 3")
تأكد_يساوي(ف("apple window rocket night garden"), "TEKCORTHGINNEDRAG", "حالة 4")
تأكد_يساوي(ف("kayak star over moon fox lazy"), "RATSREVOXOFYZAL", "حالة 5")
