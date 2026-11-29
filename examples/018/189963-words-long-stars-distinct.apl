# مثال 189963 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق الكلمة بين نجمتين، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter long, map stars, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/018/189963-words-long-stars-distinct.apl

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
    لو طول(w) > 3:
      r.أضف("*" + w + "*")
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("the planet window"), 2, "حالة 2")
تأكد_يساوي(ف("planet lazy the forest noon"), 4, "حالة 3")
تأكد_يساوي(ف("level forest forest stone rocket eye"), 4, "حالة 4")
تأكد_يساوي(ف("window fox yellow kayak orange quick level garden"), 7, "حالة 5")
