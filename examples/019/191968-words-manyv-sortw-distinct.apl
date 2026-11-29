# مثال 191968 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق حروف الكلمة مرتبة، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter manyv, map sortw, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191968-words-manyv-sortw-distinct.apl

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
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("planet light planet"), 1, "حالة 2")
تأكد_يساوي(ف("pencil data night tent"), 2, "حالة 3")
تأكد_يساوي(ف("jumps garden market purple garden the planet"), 4, "حالة 4")
تأكد_يساوي(ف("banana market silver river night kayak"), 5, "حالة 5")
