# مثال 454942 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق حروف الكلمة مرتبة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter manyv, map sortw, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454942-words-manyv-sortw-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("cloud brown radar"), "cdlou aadrr", "حالة 2")
تأكد_يساوي(ف("noon orange stone market market river"), "nnoo aegnor enost aekmrt aekmrt eirrv", "حالة 3")
تأكد_يساوي(ف("planet banana code star kayak item brown forest"), "aelnpt aaabnn cdeo aakky eimt eforst", "حالة 4")
تأكد_يساوي(ف("over kayak eye stone yellow apple"), "eorv aakky eey enost ellowy aelpp", "حالة 5")
