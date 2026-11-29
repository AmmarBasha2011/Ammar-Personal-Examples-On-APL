# مثال 980693 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بدون أول حرف، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter nothe, map tail, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980693-words-nothe-tail-join.apl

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
تأكد_يساوي(ف("purple item loop"), "urple tem oop", "حالة 2")
تأكد_يساوي(ف("summer river yellow the"), "ummer iver ellow", "حالة 3")
تأكد_يساوي(ف("brown summer cloud pencil stone"), "rown ummer loud encil tone", "حالة 4")
تأكد_يساوي(ف("ocean star winter data apple level market dog window"), "cean tar inter ata pple evel arket og indow", "حالة 5")
