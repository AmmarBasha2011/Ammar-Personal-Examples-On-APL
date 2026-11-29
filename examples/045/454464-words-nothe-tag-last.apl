# مثال 454464 — جملة: ناخد الكلمات غير the، نطبّق أول حرف مع الطول، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter nothe, map tag, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454464-words-nothe-tag-last.apl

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
      r.أضف(w[0] + str(طول(w)))
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("lazy market"), "m6", "حالة 2")
تأكد_يساوي(ف("kayak forest noon summer noon night"), "n5", "حالة 3")
تأكد_يساوي(ف("tent item stone garden stone over over noon"), "n4", "حالة 4")
تأكد_يساوي(ف("garden tree apple kayak tree rocket banana"), "b6", "حالة 5")
