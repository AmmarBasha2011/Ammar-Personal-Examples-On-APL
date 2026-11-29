# مثال 454488 — جملة: ناخد الكلمات غير the، نطبّق الكلمة كما هي، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter nothe, map same, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454488-words-nothe-same-chars.apl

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
      r.أضف(w)
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("moon"), 4, "حالة 2")
تأكد_يساوي(ف("orange lazy the noon"), 14, "حالة 3")
تأكد_يساوي(ف("dog moon quick radar over forest window radar"), 38, "حالة 4")
تأكد_يساوي(ف("yellow rocket apple market loop kayak river bridge"), 43, "حالة 5")
