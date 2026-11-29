# مثال 454375 — جملة: ناخد الكلمات غير the، نطبّق أول حرف، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter nothe, map first, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454375-words-nothe-first-cat.apl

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
      r.أضف(w[0])
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("over over list"), "ool", "حالة 2")
تأكد_يساوي(ف("moon data window quick"), "mdwq", "حالة 3")
تأكد_يساوي(ف("light the orange loop code moon quick"), "lolcmq", "حالة 4")
تأكد_يساوي(ف("cloud kayak the noon item purple item"), "cknipi", "حالة 5")
