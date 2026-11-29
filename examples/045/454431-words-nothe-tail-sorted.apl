# مثال 454431 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter nothe, map tail, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454431-words-nothe-tail-sorted.apl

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
    لو w != "the":
      r.أضف(w[1:])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("tree brown list"), ["ist", "ree", "rown"], "حالة 2")
تأكد_يساوي(ف("winter the brown cloud planet quick"), ["inter", "lanet", "loud", "rown", "uick"], "حالة 3")
تأكد_يساوي(ف("dog stone cloud stone garden"), ["arden", "loud", "og", "tone", "tone"], "حالة 4")
تأكد_يساوي(ف("kayak loop item banana forest purple"), ["anana", "ayak", "oop", "orest", "tem", "urple"], "حالة 5")
