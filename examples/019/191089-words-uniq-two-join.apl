# مثال 191089 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق أول حرفين، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter uniq, map two, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191089-words-uniq-two-join.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف(w[:2])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("light ocean"), "li oc", "حالة 2")
تأكد_يساوي(ف("dog moon fox list tent winter"), "do fo li wi", "حالة 3")
تأكد_يساوي(ف("summer pencil market river river winter"), "pe ma wi", "حالة 4")
تأكد_يساوي(ف("orange quick banana list cloud forest jumps silver"), "or qu li cl fo ju si", "حالة 5")
