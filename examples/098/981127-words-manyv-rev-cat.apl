# مثال 981127 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق عكس الكلمة، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter manyv, map rev, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/981127-words-manyv-rev-cat.apl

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
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("apple"), "elppa", "حالة 2")
تأكد_يساوي(ف("purple eye code cloud light"), "elprupeyeedocduolc", "حالة 3")
تأكد_يساوي(ف("list list data lazy noon bridge kayak river"), "atadnoonegdirbkayakrevir", "حالة 4")
تأكد_يساوي(ف("summer bridge stone apple jumps kayak"), "remmusegdirbenotselppakayak", "حالة 5")
