# مثال 189959 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق الكلمة بين نجمتين، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter long, map stars, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/018/189959-words-long-stars-join.apl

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
      r.أضف("*" + w + "*")
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("over tree"), "", "حالة 2")
تأكد_يساوي(ف("eye level ocean level radar"), "*level* *ocean* *level* *radar*", "حالة 3")
تأكد_يساوي(ف("dog radar yellow tree tree fox market list"), "*radar* *yellow* *market*", "حالة 4")
تأكد_يساوي(ف("kayak market orange list forest dog silver"), "*kayak* *market* *orange* *forest* *silver*", "حالة 5")
