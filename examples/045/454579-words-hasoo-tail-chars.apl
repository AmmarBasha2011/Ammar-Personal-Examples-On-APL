# مثال 454579 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق الكلمة بدون أول حرف، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter hasoo, map tail, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454579-words-hasoo-tail-chars.apl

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
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("purple winter"), 0, "حالة 2")
تأكد_يساوي(ف("tent river brown jumps orange rocket"), 0, "حالة 3")
تأكد_يساوي(ف("silver night summer silver tent apple silver level"), 9, "حالة 4")
تأكد_يساوي(ف("window orange eye pencil star yellow forest"), 5, "حالة 5")
