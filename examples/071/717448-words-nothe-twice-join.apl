# مثال 717448 — جملة: ناخد الكلمات غير the، نطبّق تكرار الكلمة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter nothe, map twice, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717448-words-nothe-twice-join.apl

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
      r.أضف(w + w)
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("over tent"), "overover tenttent", "حالة 2")
تأكد_يساوي(ف("data tree light brown bridge kayak"), "datadata treetree lightlight brownbrown bridgebridge kayakkayak", "حالة 3")
تأكد_يساوي(ف("data level orange rocket radar code jumps"), "datadata levellevel orangeorange rocketrocket radarradar codecode jumpsjumps", "حالة 4")
تأكد_يساوي(ف("fox dog pencil radar window orange river purple"), "foxfox dogdog pencilpencil radarradar windowwindow orangeorange riverriver purplepurple", "حالة 5")
