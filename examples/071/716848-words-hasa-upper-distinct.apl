# مثال 716848 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق التحويل لكبير، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter hasa, map upper, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716848-words-hasa-upper-distinct.apl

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
      r.أضف(w.علوي())
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("lazy tree"), 1, "حالة 2")
تأكد_يساوي(ف("window eye market the"), 1, "حالة 3")
تأكد_يساوي(ف("radar bridge data lazy bridge quick rocket apple"), 4, "حالة 4")
تأكد_يساوي(ف("noon quick purple over rocket over window purple planet"), 1, "حالة 5")
