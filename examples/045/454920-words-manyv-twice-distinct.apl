# مثال 454920 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق تكرار الكلمة، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter manyv, map twice, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454920-words-manyv-twice-distinct.apl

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
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("summer market pencil"), 3, "حالة 2")
تأكد_يساوي(ف("pencil stone window eye jumps"), 4, "حالة 3")
تأكد_يساوي(ف("eye stone loop forest code lazy"), 5, "حالة 4")
تأكد_يساوي(ف("garden cloud tree loop star loop stone pencil"), 6, "حالة 5")
