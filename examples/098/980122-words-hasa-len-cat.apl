# مثال 980122 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق طول الكلمة كنص، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter hasa, map len, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980122-words-hasa-len-cat.apl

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
    لو "a" في w:
      r.أضف(str(طول(w)))
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("orange banana"), "66", "حالة 2")
تأكد_يساوي(ف("silver night stone radar silver"), "5", "حالة 3")
تأكد_يساوي(ف("pencil tent radar night rocket tent tree lazy"), "54", "حالة 4")
تأكد_يساوي(ف("apple forest rocket brown pencil winter kayak cloud kayak"), "555", "حالة 5")
