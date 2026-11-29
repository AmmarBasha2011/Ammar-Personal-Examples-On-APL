# مثال 980286 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق عكس الكلمة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter uniq, map rev, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980286-words-uniq-rev-join.apl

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
      r.أضف(w[::-1])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("river garden quick"), "nedrag kciuq", "حالة 2")
تأكد_يساوي(ف("banana list brown the"), "tsil nworb eht", "حالة 3")
تأكد_يساوي(ف("the pencil list purple the quick"), "eht licnep tsil eht kciuq", "حالة 4")
تأكد_يساوي(ف("item market list lazy jumps orange dog radar"), "meti tekram tsil yzal spmuj egnaro god", "حالة 5")
