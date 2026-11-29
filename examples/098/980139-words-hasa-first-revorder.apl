# مثال 980139 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق أول حرف، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter hasa, map first, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980139-words-hasa-first-revorder.apl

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
      r.أضف(w[0])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("banana summer level"), ["b"], "حالة 2")
تأكد_يساوي(ف("dog noon brown radar radar radar"), ["r", "r", "r"], "حالة 3")
تأكد_يساوي(ف("over bridge planet apple rocket tent radar"), ["r", "a", "p"], "حالة 4")
تأكد_يساوي(ف("star stone loop summer brown over"), ["s"], "حالة 5")
