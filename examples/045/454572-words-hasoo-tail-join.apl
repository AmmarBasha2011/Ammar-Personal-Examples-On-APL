# مثال 454572 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق الكلمة بدون أول حرف، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter hasoo, map tail, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454572-words-hasoo-tail-join.apl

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
      r.أضف(w[1:])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("brown yellow silver"), "ellow", "حالة 2")
تأكد_يساوي(ف("dog rocket jumps cloud garden ocean"), "", "حالة 3")
تأكد_يساوي(ف("noon night jumps item code apple brown winter"), "oon pple", "حالة 4")
تأكد_يساوي(ف("data tent over tree kayak night eye moon bridge"), "ree oon", "حالة 5")
