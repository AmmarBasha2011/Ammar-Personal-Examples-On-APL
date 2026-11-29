# مثال 453655 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق عكس الكلمة، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter early, map rev, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453655-words-early-rev-last.apl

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
      r.أضف(w[::-1])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("cloud stone kayak"), "kayak", "حالة 2")
تأكد_يساوي(ف("dog yellow cloud night yellow brown"), "nworb", "حالة 3")
تأكد_يساوي(ف("silver bridge data item quick"), "meti", "حالة 4")
تأكد_يساوي(ف("banana the level planet pencil pencil"), "level", "حالة 5")
