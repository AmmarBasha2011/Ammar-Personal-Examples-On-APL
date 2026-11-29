# مثال 716686 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق عكس الكلمة، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter early, map rev, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716686-words-early-rev-cat.apl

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
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("data level"), "atadlevel", "حالة 2")
تأكد_يساوي(ف("rocket over tent the bridge pencil"), "egdirb", "حالة 3")
تأكد_يساوي(ف("garden yellow level loop night"), "nedraglevelpool", "حالة 4")
تأكد_يساوي(ف("garden yellow bridge list lazy kayak window list"), "nedragegdirbtsilyzalkayaktsil", "حالة 5")
