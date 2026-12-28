/-
  Audit file for JSP-000690: declaration, definition and axiom checks for the
  submitted target and the audit bridge.
-/
import Jsp000690
import Jsp000690.AuditBridge

set_option pp.all true in
#check @Jsp000690.jsp_000690
#check @Jsp000690.h_edge_critical
#check @Jsp000690.h_vertex_critical
#check @AuditBridge.intended

#print Jsp000690.jsp_000690
#print Jsp000690.H
#print Jsp000690.twoColourable
#print Jsp000690.degree
#print AuditBridge.IntendedStatement

#print axioms Jsp000690.h_uniform3
#print axioms Jsp000690.h_on_nine
#print axioms Jsp000690.h_degree_one
#print axioms Jsp000690.h_min_degree
#print axioms Jsp000690.h_not_two_colourable
#print axioms Jsp000690.h_three_colourable
#print axioms Jsp000690.h_edge_critical
#print axioms Jsp000690.h_vertex_critical
#print axioms Jsp000690.h_chromatic_three
#print axioms Jsp000690.jsp_000690
#print axioms AuditBridge.intended
