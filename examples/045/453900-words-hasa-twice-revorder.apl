# مثال 453900 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق تكرار الكلمة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter hasa, map twice, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453900-words-hasa-twice-revorder.apl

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
      r.أضف(w + w)
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("window orange"), ["orangeorange"], "حالة 2")
تأكد_يساوي(ف("rocket eye rocket level"), [], "حالة 3")
تأكد_يساوي(ف("star stone bridge kayak bridge garden purple loop"), ["gardengarden", "kayakkayak", "starstar"], "حالة 4")
تأكد_يساوي(ف("cloud lazy banana lazy bridge apple fox"), ["appleapple", "lazylazy", "bananabanana", "lazylazy"], "حالة 5")
