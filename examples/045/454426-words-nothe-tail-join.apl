# مثال 454426 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بدون أول حرف، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter nothe, map tail, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454426-words-nothe-tail-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("stone"), "tone", "حالة 2")
تأكد_يساوي(ف("summer tree summer eye"), "ummer ree ummer ye", "حالة 3")
تأكد_يساوي(ف("forest banana window brown planet orange"), "orest anana indow rown lanet range", "حالة 4")
تأكد_يساوي(ف("eye list garden quick eye list the pencil"), "ye ist arden uick ye ist encil", "حالة 5")
