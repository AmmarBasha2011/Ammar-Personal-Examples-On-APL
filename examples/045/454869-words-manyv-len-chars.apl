# مثال 454869 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق طول الكلمة كنص، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter manyv, map len, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454869-words-manyv-len-chars.apl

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
      r.أضف(str(طول(w)))
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("market jumps"), 1, "حالة 2")
تأكد_يساوي(ف("rocket garden pencil code summer market"), 6, "حالة 3")
تأكد_يساوي(ف("light planet noon fox data jumps light"), 3, "حالة 4")
تأكد_يساوي(ف("tent cloud code silver bridge radar kayak"), 6, "حالة 5")
