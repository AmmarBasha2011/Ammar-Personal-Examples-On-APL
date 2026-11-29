# مثال 980655 — جملة: ناخد الكلمات غير the، نطبّق آخر حرف، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter nothe, map last, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980655-words-nothe-last-cat.apl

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
    لو w != "the":
      r.أضف(w[-1])
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("silver cloud"), "rd", "حالة 2")
تأكد_يساوي(ف("river rocket list jumps jumps"), "rttss", "حالة 3")
تأكد_يساوي(ف("item star cloud winter pencil eye the forest"), "mrdrlet", "حالة 4")
تأكد_يساوي(ف("banana jumps dog banana light forest window data"), "asgattwa", "حالة 5")
