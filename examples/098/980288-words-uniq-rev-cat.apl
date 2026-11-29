# مثال 980288 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق عكس الكلمة، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter uniq, map rev, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980288-words-uniq-rev-cat.apl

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
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("item kayak"), "meti", "حالة 2")
تأكد_يساوي(ف("apple market quick purple eye rocket"), "tekramkciuqtekcor", "حالة 3")
تأكد_يساوي(ف("silver market eye river fox radar"), "revlistekramxof", "حالة 4")
تأكد_يساوي(ف("purple light data night pencil market silver planet tent"), "thgilthginlicneptekramrevlistenalp", "حالة 5")
