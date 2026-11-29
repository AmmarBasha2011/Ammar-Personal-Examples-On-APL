# مثال 980043 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق العكس بحروف كبيرة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter early, map revup, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980043-words-early-revup-join.apl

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
تأكد_يساوي(ف("garden the"), "NEDRAG", "حالة 2")
تأكد_يساوي(ف("the bridge light yellow purple"), "EGDIRB THGIL", "حالة 3")
تأكد_يساوي(ف("planet kayak kayak over quick tent light"), "KAYAK KAYAK THGIL", "حالة 4")
تأكد_يساوي(ف("apple banana bridge item level moon"), "ELPPA ANANAB EGDIRB METI LEVEL", "حالة 5")
