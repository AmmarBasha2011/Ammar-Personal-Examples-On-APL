# مثال 717855 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الكلمة بين نجمتين، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter late, map stars, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717855-words-late-stars-join.apl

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
    لو w[0] >= "m":
      r.أضف("*" + w + "*")
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("apple lazy window"), "*window*", "حالة 2")
تأكد_يساوي(ف("planet moon summer winter planet pencil"), "*planet* *moon* *summer* *winter* *planet* *pencil*", "حالة 3")
تأكد_يساوي(ف("data window winter banana night window light jumps"), "*window* *winter* *night* *window*", "حالة 4")
تأكد_يساوي(ف("river apple brown garden data data light banana noon"), "*river* *noon*", "حالة 5")
