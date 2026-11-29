# مثال 980762 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بين نجمتين، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter nothe, map stars, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980762-words-nothe-stars-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("radar list"), "*radar* *list*", "حالة 2")
تأكد_يساوي(ف("orange forest cloud kayak"), "*orange* *forest* *cloud* *kayak*", "حالة 3")
تأكد_يساوي(ف("the banana cloud moon bridge code"), "*banana* *cloud* *moon* *bridge* *code*", "حالة 4")
تأكد_يساوي(ف("rocket brown stone code item moon market"), "*rocket* *brown* *stone* *code* *item* *moon* *market*", "حالة 5")
