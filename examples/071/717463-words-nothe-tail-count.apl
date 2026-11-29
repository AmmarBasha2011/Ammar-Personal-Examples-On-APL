# مثال 717463 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بدون أول حرف، ونطلع العدد (نسخة بقيم مختلفة)
# words filter nothe, map tail, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717463-words-nothe-tail-count.apl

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
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("loop"), 1, "حالة 2")
تأكد_يساوي(ف("eye orange silver loop summer"), 5, "حالة 3")
تأكد_يساوي(ف("apple star purple the light tent noon river"), 7, "حالة 4")
تأكد_يساوي(ف("market rocket window river summer jumps ocean light"), 8, "حالة 5")
