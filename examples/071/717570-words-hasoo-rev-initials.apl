# مثال 717570 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق عكس الكلمة، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter hasoo, map rev, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717570-words-hasoo-rev-initials.apl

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
      r.أضف(w[::-1])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("level kayak ocean"), "", "حالة 2")
تأكد_يساوي(ف("quick pencil yellow noon cloud eye"), "wn", "حالة 3")
تأكد_يساوي(ف("tent garden kayak dog list radar yellow data"), "w", "حالة 4")
تأكد_يساوي(ف("cloud over list summer ocean list yellow apple window"), "rwe", "حالة 5")
