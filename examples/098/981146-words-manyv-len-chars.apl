# مثال 981146 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق طول الكلمة كنص، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter manyv, map len, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/981146-words-manyv-len-chars.apl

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
    لو طول([c لكل c في w لو c في "aeiou"]) > 1:
      r.أضف(str(طول(w)))
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("banana orange"), 2, "حالة 2")
تأكد_يساوي(ف("tree item fox yellow summer"), 4, "حالة 3")
تأكد_يساوي(ف("summer noon star data star item summer"), 5, "حالة 4")
تأكد_يساوي(ف("planet dog river moon apple pencil banana garden yellow"), 8, "حالة 5")
