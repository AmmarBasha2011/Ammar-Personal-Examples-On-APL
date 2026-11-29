# مثال 190904 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق آخر حرف، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter hasa, map last, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190904-words-hasa-last-revorder.apl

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
تأكد_يساوي(ف("fox apple"), ["e"], "حالة 2")
تأكد_يساوي(ف("rocket over stone level"), [], "حالة 3")
تأكد_يساوي(ف("purple brown code kayak winter winter bridge purple"), ["k"], "حالة 4")
تأكد_يساوي(ف("cloud winter noon night silver kayak yellow"), ["k"], "حالة 5")
