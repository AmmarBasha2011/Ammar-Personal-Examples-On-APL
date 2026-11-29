# مثال 191964 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق حروف الكلمة مرتبة، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter manyv, map sortw, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191964-words-manyv-sortw-cat.apl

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
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("tent winter garden"), "einrtwadegnr", "حالة 2")
تأكد_يساوي(ف("river fox data winter"), "eirrvaadteinrtw", "حالة 3")
تأكد_يساوي(ف("summer star dog cloud fox data radar"), "emmrsucdlouaadtaadrr", "حالة 4")
تأكد_يساوي(ف("tent tree over garden night yellow silver fox"), "eerteorvadegnrellowyeilrsv", "حالة 5")
