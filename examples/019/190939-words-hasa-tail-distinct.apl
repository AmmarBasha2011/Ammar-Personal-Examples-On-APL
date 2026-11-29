# مثال 190939 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق الكلمة بدون أول حرف، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter hasa, map tail, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190939-words-hasa-tail-distinct.apl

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
    لو "a" في w:
      r.أضف(w[1:])
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("pencil dog brown"), 0, "حالة 2")
تأكد_يساوي(ف("noon loop moon ocean brown"), 1, "حالة 3")
تأكد_يساوي(ف("dog banana orange data tree"), 3, "حالة 4")
تأكد_يساوي(ف("forest ocean planet planet brown cloud noon radar list"), 3, "حالة 5")
