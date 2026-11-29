# مثال 979207 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق الكلمة بين نجمتين، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter long, map stars, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979207-words-long-stars-cat.apl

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
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("quick moon winter"), "*quick**winter*", "حالة 2")
تأكد_يساوي(ف("winter garden market night light window"), "*winter**garden**market**night**light**window*", "حالة 3")
تأكد_يساوي(ف("code tent data orange ocean yellow"), "*orange**ocean**yellow*", "حالة 4")
تأكد_يساوي(ف("purple stone rocket eye light summer pencil"), "*purple**stone**rocket**light**summer**pencil*", "حالة 5")
