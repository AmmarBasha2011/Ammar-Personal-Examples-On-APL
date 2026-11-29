# مثال 717590 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق آخر حرف، ونطلع العدد (نسخة بقيم مختلفة)
# words filter hasoo, map last, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717590-words-hasoo-last-count.apl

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
      r.أضف(w[-1])
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("quick jumps tent"), 0, "حالة 2")
تأكد_يساوي(ف("loop pencil rocket kayak lazy"), 1, "حالة 3")
تأكد_يساوي(ف("light night kayak forest loop lazy summer"), 2, "حالة 4")
تأكد_يساوي(ف("tree apple planet silver pencil list purple"), 2, "حالة 5")
