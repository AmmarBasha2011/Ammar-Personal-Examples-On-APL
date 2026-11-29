# مثال 980527 — جملة: ناخد الكلمات اللي طولها 6 بالظبط، نطبّق الكلمة بدون أول حرف، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter exact, map tail, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980527-words-exact-tail-join.apl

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
      r.أضف(w[1:])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("yellow stone brown"), "ellow", "حالة 2")
تأكد_يساوي(ف("code radar rocket lazy radar"), "ocket", "حالة 3")
تأكد_يساوي(ف("dog window rocket planet over"), "indow ocket lanet", "حالة 4")
تأكد_يساوي(ف("tent banana ocean eye data forest radar light brown"), "anana orest", "حالة 5")
