# مثال 454588 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق حروف الكلمة مرتبة، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter hasoo, map sortw, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454588-words-hasoo-sortw-chars.apl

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
    لو any([w[i] == w[i + 1] لكل i في range(طول(w) - 1)]):
      r.أضف("".ضم(sorted(w)))
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("jumps market"), 0, "حالة 2")
تأكد_يساوي(ف("bridge tree tent dog market"), 4, "حالة 3")
تأكد_يساوي(ف("cloud cloud over item purple radar yellow"), 6, "حالة 4")
تأكد_يساوي(ف("planet orange night ocean bridge jumps noon the apple"), 9, "حالة 5")
