# مثال 980805 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق طول الكلمة كنص، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter hasoo, map len, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980805-words-hasoo-len-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("silver pencil noon"), "4", "حالة 2")
تأكد_يساوي(ف("banana winter jumps kayak level lazy"), "", "حالة 3")
تأكد_يساوي(ف("cloud brown radar apple night winter star level"), "5", "حالة 4")
تأكد_يساوي(ف("summer eye banana loop list forest cloud item kayak"), "6 4", "حالة 5")
