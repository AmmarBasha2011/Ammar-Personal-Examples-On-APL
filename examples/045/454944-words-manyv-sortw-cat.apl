# مثال 454944 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق حروف الكلمة مرتبة، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter manyv, map sortw, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454944-words-manyv-sortw-cat.apl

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
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("summer loop"), "emmrsuloop", "حالة 2")
تأكد_يساوي(ف("star moon winter star the fox"), "mnooeinrtw", "حالة 3")
تأكد_يساوي(ف("orange winter loop star pencil"), "aegnoreinrtwloopceilnp", "حالة 4")
تأكد_يساوي(ف("river pencil orange banana banana the loop"), "eirrvceilnpaegnoraaabnnaaabnnloop", "حالة 5")
