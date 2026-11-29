# مثال 980828 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق آخر حرف، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter hasoo, map last, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980828-words-hasoo-last-last.apl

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
      r.أضف(w[-1])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("forest pencil"), "", "حالة 2")
تأكد_يساوي(ف("night banana moon purple stone the"), "n", "حالة 3")
تأكد_يساوي(ف("planet apple level night silver window"), "e", "حالة 4")
تأكد_يساوي(ف("market garden eye star list star jumps bridge bridge"), "", "حالة 5")
