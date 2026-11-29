# مثال 981157 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق أول حرف، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter manyv, map first, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/981157-words-manyv-first-distinct.apl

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
      r.أضف(w[0])
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("summer purple purple"), 2, "حالة 2")
تأكد_يساوي(ف("window quick dog window loop market"), 4, "حالة 3")
تأكد_يساوي(ف("over data level bridge moon brown"), 5, "حالة 4")
تأكد_يساوي(ف("market cloud level silver level brown noon"), 5, "حالة 5")
