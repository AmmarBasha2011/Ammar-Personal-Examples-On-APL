# مثال 717628 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق الكلمة بدون أول حرف، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter hasoo, map tail, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717628-words-hasoo-tail-initials.apl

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
      r.أضف(w[1:])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("lazy banana"), "", "حالة 2")
تأكد_يساوي(ف("radar night level moon banana planet"), "o", "حالة 3")
تأكد_يساوي(ف("over tree list brown apple loop night level"), "rpo", "حالة 4")
تأكد_يساوي(ف("forest jumps noon star noon star bridge stone"), "oo", "حالة 5")
