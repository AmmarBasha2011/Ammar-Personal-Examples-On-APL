# مثال 716089 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق الكلمة بين نجمتين، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter short, map stars, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716089-words-short-stars-join.apl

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
      r.أضف("*" + w + "*")
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("night market"), "*night*", "حالة 2")
تأكد_يساوي(ف("kayak lazy cloud silver summer"), "*kayak* *lazy* *cloud*", "حالة 3")
تأكد_يساوي(ف("orange list item orange forest"), "*list* *item*", "حالة 4")
تأكد_يساوي(ف("fox apple loop planet level yellow moon"), "*fox* *apple* *loop* *level* *moon*", "حالة 5")
