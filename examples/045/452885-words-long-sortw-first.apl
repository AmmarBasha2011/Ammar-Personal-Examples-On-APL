# مثال 452885 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق حروف الكلمة مرتبة، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter long, map sortw, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/452885-words-long-sortw-first.apl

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
    لو طول(w) > 4:
      r.أضف("".ضم(sorted(w)))
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("rocket rocket"), "cekort", "حالة 2")
تأكد_يساوي(ف("quick banana list banana item quick"), "cikqu", "حالة 3")
تأكد_يساوي(ف("code market noon quick eye radar tree"), "aekmrt", "حالة 4")
تأكد_يساوي(ف("yellow river brown fox star rocket"), "ellowy", "حالة 5")
