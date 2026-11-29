# مثال 190793 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق العكس بحروف كبيرة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter early, map revup, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190793-words-early-revup-join.apl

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
      r.أضف(w[::-1].علوي())
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("quick"), "", "حالة 2")
تأكد_يساوي(ف("window apple lazy data river data"), "ELPPA YZAL ATAD ATAD", "حالة 3")
تأكد_يساوي(ف("fox night purple ocean night silver"), "XOF", "حالة 4")
تأكد_يساوي(ف("garden item pencil fox eye the code pencil"), "NEDRAG METI XOF EYE EDOC", "حالة 5")
