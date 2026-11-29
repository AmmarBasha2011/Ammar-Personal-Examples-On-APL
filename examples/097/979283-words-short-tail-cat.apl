# مثال 979283 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق الكلمة بدون أول حرف، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter short, map tail, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979283-words-short-tail-cat.apl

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
    لو طول(w) < 6:
      r.أضف(w[1:])
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("fox winter"), "ox", "حالة 2")
تأكد_يساوي(ف("data data loop tree banana bridge"), "ataataoopree", "حالة 3")
تأكد_يساوي(ف("the fox summer planet eye jumps window light"), "heoxyeumpsight", "حالة 4")
تأكد_يساوي(ف("orange planet ocean summer moon loop river orange"), "ceanoonoopiver", "حالة 5")
