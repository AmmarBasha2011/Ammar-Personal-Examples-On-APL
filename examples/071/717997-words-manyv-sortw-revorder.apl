# مثال 717997 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق حروف الكلمة مرتبة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter manyv, map sortw, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717997-words-manyv-sortw-revorder.apl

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
تأكد_يساوي(ف("tree kayak"), ["aakky", "eert"], "حالة 2")
تأكد_يساوي(ف("silver star kayak bridge eye"), ["eey", "bdegir", "aakky", "eilrsv"], "حالة 3")
تأكد_يساوي(ف("star quick cloud radar yellow yellow loop"), ["loop", "ellowy", "ellowy", "aadrr", "cdlou", "cikqu"], "حالة 4")
تأكد_يساوي(ف("orange apple river level pencil list"), ["ceilnp", "eellv", "eirrv", "aelpp", "aegnor"], "حالة 5")
