# مثال 191869 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق عكس الكلمة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter manyv, map rev, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191869-words-manyv-rev-join.apl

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
      r.أضف(w[::-1])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("window"), "wodniw", "حالة 2")
تأكد_يساوي(ف("bridge fox brown window orange"), "egdirb wodniw egnaro", "حالة 3")
تأكد_يساوي(ف("tree cloud fox tent kayak market over"), "eert duolc kayak tekram revo", "حالة 4")
تأكد_يساوي(ف("item over pencil dog jumps item pencil rocket planet"), "meti revo licnep meti licnep tekcor tenalp", "حالة 5")
