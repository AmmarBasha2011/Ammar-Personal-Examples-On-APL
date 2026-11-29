# مثال 717557 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق الحرف الأول كبير، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter hasoo, map cap, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717557-words-hasoo-cap-join.apl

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
      r.أضف(w[0].علوي() + w[1:])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("pencil"), "", "حالة 2")
تأكد_يساوي(ف("winter forest noon kayak apple"), "Noon Apple", "حالة 3")
تأكد_يساوي(ف("the item summer ocean winter summer code"), "Summer Summer", "حالة 4")
تأكد_يساوي(ف("summer planet code banana the night radar forest item"), "Summer", "حالة 5")
