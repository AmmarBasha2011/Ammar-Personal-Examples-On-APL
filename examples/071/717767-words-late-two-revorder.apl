# مثال 717767 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق أول حرفين، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter late, map two, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717767-words-late-two-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("night forest rocket"), ["ro", "ni"], "حالة 2")
تأكد_يساوي(ف("jumps lazy over tent brown ocean"), ["oc", "te", "ov"], "حالة 3")
تأكد_يساوي(ف("over ocean lazy night banana purple fox"), ["pu", "ni", "oc", "ov"], "حالة 4")
تأكد_يساوي(ف("pencil loop purple dog over over dog"), ["ov", "ov", "pu", "pe"], "حالة 5")
