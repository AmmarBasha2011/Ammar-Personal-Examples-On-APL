# مثال 717587 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق أول حرف، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter hasoo, map first, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717587-words-hasoo-first-initials.apl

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
      r.أضف(w[0])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("orange jumps rocket"), "", "حالة 2")
تأكد_يساوي(ف("data yellow garden apple radar"), "ya", "حالة 3")
تأكد_يساوي(ف("silver winter purple light silver light purple dog"), "", "حالة 4")
تأكد_يساوي(ف("dog planet data pencil forest noon dog"), "n", "حالة 5")
