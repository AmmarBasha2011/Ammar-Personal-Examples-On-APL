# مثال 454934 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الكلمة بدون أول حرف، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter manyv, map tail, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454934-words-manyv-tail-distinct.apl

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
      r.أضف(w[1:])
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("fox yellow item"), 2, "حالة 2")
تأكد_يساوي(ف("winter market bridge light dog data"), 4, "حالة 3")
تأكد_يساوي(ف("stone radar forest stone ocean loop purple stone"), 6, "حالة 4")
تأكد_يساوي(ف("tree pencil level over kayak silver apple"), 7, "حالة 5")
