# مثال 454291 — جملة: ناخد الكلمات اللي طولها 6 بالظبط، نطبّق العكس بحروف كبيرة، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter exact, map revup, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454291-words-exact-revup-cat.apl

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
    لو طول(w) == 6:
      r.أضف(w[::-1].علوي())
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("ocean cloud"), "", "حالة 2")
تأكد_يساوي(ف("eye ocean yellow tree dog ocean"), "WOLLEY", "حالة 3")
تأكد_يساوي(ف("dog winter market brown bridge"), "RETNIWTEKRAMEGDIRB", "حالة 4")
تأكد_يساوي(ف("orange window code tree level bridge"), "EGNAROWODNIWEGDIRB", "حالة 5")
