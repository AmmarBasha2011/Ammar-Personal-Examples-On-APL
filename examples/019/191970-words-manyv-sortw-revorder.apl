# مثال 191970 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق حروف الكلمة مرتبة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter manyv, map sortw, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191970-words-manyv-sortw-revorder.apl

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
تأكد_يساوي(ف("item moon radar"), ["aadrr", "mnoo", "eimt"], "حالة 2")
تأكد_يساوي(ف("tree garden tree brown stone"), ["enost", "eert", "adegnr", "eert"], "حالة 3")
تأكد_يساوي(ف("fox level jumps radar rocket"), ["cekort", "aadrr", "eellv"], "حالة 4")
تأكد_يساوي(ف("window silver lazy yellow star dog"), ["ellowy", "eilrsv", "dinoww"], "حالة 5")
