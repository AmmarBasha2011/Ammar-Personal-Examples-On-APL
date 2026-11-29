# مثال 980698 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter nothe, map tail, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980698-words-nothe-tail-sorted.apl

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
تأكد_يساوي(ف("pencil"), ["encil"], "حالة 2")
تأكد_يساوي(ف("planet tent fox code winter kayak"), ["ayak", "ent", "inter", "lanet", "ode", "ox"], "حالة 3")
تأكد_يساوي(ف("tent kayak dog pencil over planet"), ["ayak", "encil", "ent", "lanet", "og", "ver"], "حالة 4")
تأكد_يساوي(ف("lazy lazy kayak apple ocean river pencil dog night"), ["ayak", "azy", "azy", "cean", "encil", "ight", "iver", "og", "pple"], "حالة 5")
