# مثال 191582 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق أول حرفين، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter hasoo, map two, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191582-words-hasoo-two-revorder.apl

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
      r.أضف(w[:2])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("yellow apple list"), ["ap", "ye"], "حالة 2")
تأكد_يساوي(ف("radar brown rocket summer stone"), ["su"], "حالة 3")
تأكد_يساوي(ف("list kayak winter tree dog kayak"), ["tr"], "حالة 4")
تأكد_يساوي(ف("eye data jumps data window jumps kayak light jumps"), [], "حالة 5")
