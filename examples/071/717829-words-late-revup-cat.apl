# مثال 717829 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق العكس بحروف كبيرة، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter late, map revup, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717829-words-late-revup-cat.apl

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
      r.أضف(w[::-1].علوي())
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("planet banana purple"), "TENALPELPRUP", "حالة 2")
تأكد_يساوي(ف("river forest list river rocket stone"), "REVIRREVIRTEKCORENOTS", "حالة 3")
تأكد_يساوي(ف("night level night moon rocket jumps"), "THGINTHGINNOOMTEKCOR", "حالة 4")
تأكد_يساوي(ف("winter night level jumps window apple data"), "RETNIWTHGINWODNIW", "حالة 5")
