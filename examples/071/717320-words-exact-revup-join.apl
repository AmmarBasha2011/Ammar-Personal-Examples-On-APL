# مثال 717320 — جملة: ناخد الكلمات اللي طولها 5 بالظبط، نطبّق العكس بحروف كبيرة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter exact, map revup, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717320-words-exact-revup-join.apl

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
    لو طول(w) == 5:
      r.أضف(w[::-1].علوي())
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("purple jumps cloud"), "SPMUJ DUOLC", "حالة 2")
تأكد_يساوي(ف("loop dog dog winter banana rocket"), "", "حالة 3")
تأكد_يساوي(ف("summer winter loop light data jumps"), "THGIL SPMUJ", "حالة 4")
تأكد_يساوي(ف("code rocket stone list jumps ocean"), "ENOTS SPMUJ NAECO", "حالة 5")
