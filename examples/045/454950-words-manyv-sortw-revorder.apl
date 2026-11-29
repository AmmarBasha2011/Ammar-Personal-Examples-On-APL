# مثال 454950 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق حروف الكلمة مرتبة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter manyv, map sortw, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454950-words-manyv-sortw-revorder.apl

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
    لو طول([c لكل c في w لو c في "aeiou"]) > 1:
      r.أضف("".ضم(sorted(w)))
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("level star lazy"), ["eellv"], "حالة 2")
تأكد_يساوي(ف("window silver night rocket cloud quick"), ["cikqu", "cdlou", "cekort", "eilrsv", "dinoww"], "حالة 3")
تأكد_يساوي(ف("tent kayak moon light list jumps radar"), ["aadrr", "mnoo", "aakky"], "حالة 4")
تأكد_يساوي(ف("level item winter garden window list"), ["dinoww", "adegnr", "einrtw", "eimt", "eellv"], "حالة 5")
