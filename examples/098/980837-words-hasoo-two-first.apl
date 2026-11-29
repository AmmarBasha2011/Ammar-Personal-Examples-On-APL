# مثال 980837 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق أول حرفين، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter hasoo, map two, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980837-words-hasoo-two-first.apl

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
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("planet eye dog"), "", "حالة 2")
تأكد_يساوي(ف("winter star level tent moon moon"), "mo", "حالة 3")
تأكد_يساوي(ف("noon code lazy list noon market summer brown"), "no", "حالة 4")
تأكد_يساوي(ف("ocean planet window fox list eye garden loop stone"), "lo", "حالة 5")
