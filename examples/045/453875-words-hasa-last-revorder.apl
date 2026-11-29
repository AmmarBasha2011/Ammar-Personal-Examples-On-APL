# مثال 453875 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق آخر حرف، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter hasa, map last, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453875-words-hasa-last-revorder.apl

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
      r.أضف(w[-1])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("market planet"), ["t", "t"], "حالة 2")
تأكد_يساوي(ف("apple loop purple over tree lazy"), ["y", "e"], "حالة 3")
تأكد_يساوي(ف("orange tent bridge window tent the noon"), ["e"], "حالة 4")
تأكد_يساوي(ف("star jumps loop noon jumps star stone market"), ["t", "r", "r"], "حالة 5")
