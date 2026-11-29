# مثال 980988 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق أول حرفين، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter late, map two, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980988-words-late-two-join.apl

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
      r.أضف(w[:2])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("purple item"), "pu", "حالة 2")
تأكد_يساوي(ف("market quick winter window cloud jumps"), "ma qu wi wi", "حالة 3")
تأكد_يساوي(ف("banana star light orange over noon pencil ocean"), "st or ov no pe oc", "حالة 4")
تأكد_يساوي(ف("kayak pencil window summer brown jumps forest tree"), "pe wi su tr", "حالة 5")
