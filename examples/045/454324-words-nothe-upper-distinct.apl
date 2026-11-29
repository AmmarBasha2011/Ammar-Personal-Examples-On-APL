# مثال 454324 — جملة: ناخد الكلمات غير the، نطبّق التحويل لكبير، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter nothe, map upper, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454324-words-nothe-upper-distinct.apl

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
      r.أضف(w.علوي())
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("level loop lazy"), 3, "حالة 2")
تأكد_يساوي(ف("tent lazy cloud yellow"), 4, "حالة 3")
تأكد_يساوي(ف("market market noon window pencil"), 4, "حالة 4")
تأكد_يساوي(ف("kayak list garden level pencil banana"), 6, "حالة 5")
