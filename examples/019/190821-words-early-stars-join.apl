# مثال 190821 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الكلمة بين نجمتين، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter early, map stars, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190821-words-early-stars-join.apl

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
    لو w[0] < "m":
      r.أضف("*" + w + "*")
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("window yellow planet"), "", "حالة 2")
تأكد_يساوي(ف("winter code lazy code banana loop"), "*code* *lazy* *code* *banana* *loop*", "حالة 3")
تأكد_يساوي(ف("purple planet stone cloud summer"), "*cloud*", "حالة 4")
تأكد_يساوي(ف("data rocket list orange ocean light dog list rocket"), "*data* *list* *light* *dog* *list*", "حالة 5")
