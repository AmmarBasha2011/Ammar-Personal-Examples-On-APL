# مثال 716517 — جملة: ناخد الكلمات طولها زوجي، نطبّق طول الكلمة كنص، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter evlen, map len, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716517-words-evlen-len-chars.apl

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
    لو طول(w) % 2 == 0:
      r.أضف(str(طول(w)))
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("the planet"), 1, "حالة 2")
تأكد_يساوي(ف("kayak bridge planet dog apple planet"), 3, "حالة 3")
تأكد_يساوي(ف("stone market apple summer orange silver"), 4, "حالة 4")
تأكد_يساوي(ف("moon purple kayak quick purple list night brown tent"), 5, "حالة 5")
