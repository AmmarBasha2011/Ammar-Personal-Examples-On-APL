# مثال 191513 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بين نجمتين، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter nothe, map stars, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191513-words-nothe-stars-distinct.apl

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
      r.أضف("*" + w + "*")
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("item star"), 2, "حالة 2")
تأكد_يساوي(ف("banana list bridge market forest ocean"), 6, "حالة 3")
تأكد_يساوي(ف("winter silver item tent quick tent code"), 6, "حالة 4")
تأكد_يساوي(ف("eye brown pencil eye code pencil"), 4, "حالة 5")
