# مثال 191944 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق تكرار الكلمة، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter manyv, map twice, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191944-words-manyv-twice-first.apl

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
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("garden banana jumps"), "gardengarden", "حالة 2")
تأكد_يساوي(ف("garden orange the level"), "gardengarden", "حالة 3")
تأكد_يساوي(ف("light purple code radar lazy window pencil"), "purplepurple", "حالة 4")
تأكد_يساوي(ف("the stone kayak dog radar noon"), "stonestone", "حالة 5")
