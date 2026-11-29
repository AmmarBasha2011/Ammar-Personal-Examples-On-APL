# مثال 980150 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق آخر حرف، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter hasa, map last, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980150-words-hasa-last-revorder.apl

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
تأكد_يساوي(ف("brown brown jumps"), [], "حالة 2")
تأكد_يساوي(ف("tent loop purple night tent"), [], "حالة 3")
تأكد_يساوي(ف("market quick lazy bridge window winter ocean"), ["n", "y", "t"], "حالة 4")
تأكد_يساوي(ف("purple planet planet rocket window stone noon"), ["t", "t"], "حالة 5")
