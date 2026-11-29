# مثال 454436 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بدون أول حرف، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter nothe, map tail, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454436-words-nothe-tail-last.apl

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
    لو w != "the":
      r.أضف(w[1:])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("cloud tent pencil"), "encil", "حالة 2")
تأكد_يساوي(ف("the lazy moon purple"), "urple", "حالة 3")
تأكد_يساوي(ف("level over window rocket purple"), "urple", "حالة 4")
تأكد_يساوي(ف("banana garden over code ocean planet radar item brown"), "rown", "حالة 5")
