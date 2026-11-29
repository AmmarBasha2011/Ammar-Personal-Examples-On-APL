# مثال 717615 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق تكرار الكلمة، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter hasoo, map twice, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717615-words-hasoo-twice-chars.apl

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
      r.أضف(w + w)
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("lazy noon garden"), 8, "حالة 2")
تأكد_يساوي(ف("quick lazy tent data light lazy"), 0, "حالة 3")
تأكد_يساوي(ف("moon orange silver tree window over jumps orange"), 16, "حالة 4")
تأكد_يساوي(ف("eye rocket planet window forest fox ocean"), 0, "حالة 5")
