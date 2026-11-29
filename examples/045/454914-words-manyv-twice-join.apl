# مثال 454914 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق تكرار الكلمة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter manyv, map twice, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454914-words-manyv-twice-join.apl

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
      r.أضف(w + w)
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("pencil"), "pencilpencil", "حالة 2")
تأكد_يساوي(ف("tree pencil cloud night dog kayak"), "treetree pencilpencil cloudcloud kayakkayak", "حالة 3")
تأكد_يساوي(ف("tent code quick yellow tree market loop night"), "codecode quickquick yellowyellow treetree marketmarket looploop", "حالة 4")
تأكد_يساوي(ف("silver river code noon moon tent data"), "silversilver riverriver codecode noonnoon moonmoon datadata", "حالة 5")
