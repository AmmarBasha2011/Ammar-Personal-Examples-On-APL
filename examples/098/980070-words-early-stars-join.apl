# مثال 980070 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الكلمة بين نجمتين، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter early, map stars, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980070-words-early-stars-join.apl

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
تأكد_يساوي(ف("summer star"), "", "حالة 2")
تأكد_يساوي(ف("data garden night orange"), "*data* *garden*", "حالة 3")
تأكد_يساوي(ف("dog tent rocket dog cloud data kayak"), "*dog* *dog* *cloud* *data* *kayak*", "حالة 4")
تأكد_يساوي(ف("loop pencil window orange planet banana yellow"), "*loop* *banana*", "حالة 5")
