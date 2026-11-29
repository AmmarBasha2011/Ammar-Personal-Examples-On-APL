# مثال 453795 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الكلمة بين نجمتين، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter early, map stars, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453795-words-early-stars-cat.apl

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
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("purple"), "", "حالة 2")
تأكد_يساوي(ف("winter level fox summer pencil"), "*level**fox*", "حالة 3")
تأكد_يساوي(ف("loop rocket rocket over banana apple"), "*loop**banana**apple*", "حالة 4")
تأكد_يساوي(ف("river silver summer eye purple cloud jumps bridge"), "*eye**cloud**jumps**bridge*", "حالة 5")
