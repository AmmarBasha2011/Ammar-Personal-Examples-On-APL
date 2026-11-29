# مثال 453700 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق أول حرفين، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter early, map two, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453700-words-early-two-cat.apl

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
    لو w[0] < "m":
      r.أضف(w[:2])
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("pencil noon yellow"), "", "حالة 2")
تأكد_يساوي(ف("summer tent ocean loop market"), "lo", "حالة 3")
تأكد_يساوي(ف("summer window dog forest window star tree"), "dofo", "حالة 4")
تأكد_يساوي(ف("quick lazy pencil winter summer star noon orange stone"), "la", "حالة 5")
