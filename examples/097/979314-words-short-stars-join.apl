# مثال 979314 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق الكلمة بين نجمتين، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter short, map stars, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979314-words-short-stars-join.apl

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
تأكد_يساوي(ف("brown quick summer"), "*brown* *quick*", "حالة 2")
تأكد_يساوي(ف("dog loop market silver eye cloud"), "*dog* *loop* *eye* *cloud*", "حالة 3")
تأكد_يساوي(ف("bridge tent window noon night light"), "*tent* *noon* *night* *light*", "حالة 4")
تأكد_يساوي(ف("night market apple level planet apple dog"), "*night* *apple* *level* *apple* *dog*", "حالة 5")
