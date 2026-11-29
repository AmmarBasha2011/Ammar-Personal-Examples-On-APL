# مثال 190875 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق طول الكلمة كنص، ونطلع العدد (نسخة بقيم مختلفة)
# words filter hasa, map len, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190875-words-hasa-len-count.apl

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
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("banana noon ocean"), 2, "حالة 2")
تأكد_يساوي(ف("loop brown brown moon bridge"), 0, "حالة 3")
تأكد_يساوي(ف("river market radar market market eye river"), 4, "حالة 4")
تأكد_يساوي(ف("stone cloud jumps garden river ocean lazy radar"), 4, "حالة 5")
