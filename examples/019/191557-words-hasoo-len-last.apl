# مثال 191557 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق طول الكلمة كنص، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter hasoo, map len, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191557-words-hasoo-len-last.apl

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
      r.أضف(str(طول(w)))
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("light loop"), "4", "حالة 2")
تأكد_يساوي(ف("river brown banana tree brown winter"), "4", "حالة 3")
تأكد_يساوي(ف("purple summer radar over jumps summer noon banana"), "4", "حالة 4")
تأكد_يساوي(ف("the summer ocean radar stone pencil purple garden quick"), "6", "حالة 5")
