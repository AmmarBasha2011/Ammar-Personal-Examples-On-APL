# مثال 454713 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق أول حرفين، ونطلع العدد (نسخة بقيم مختلفة)
# words filter late, map two, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454713-words-late-two-count.apl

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
    لو w[0] >= "m":
      r.أضف(w[:2])
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("winter noon bridge"), 2, "حالة 2")
تأكد_يساوي(ف("dog jumps eye market code tree"), 2, "حالة 3")
تأكد_يساوي(ف("level silver dog data yellow purple banana forest"), 3, "حالة 4")
تأكد_يساوي(ف("apple loop over garden bridge rocket"), 2, "حالة 5")
