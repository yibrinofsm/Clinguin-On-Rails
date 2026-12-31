% ============================================================
% MAIN WINDOW
% ============================================================

elem(w,window,root).
attr(w,child_layout,flex).
attr(w,class,("d-flex";"flex-column";"text-dark";"bg-light";"min-vh-100")).

% ============================================================
% TOP MENU BAR
% ============================================================

elem(menu_bar,menu_bar,w).
attr(menu_bar,order,0).
attr(menu_bar,title,"MAPF Instance Editor").
attr(menu_bar,icon,"fa-diagram-project").

elem(next_solution_button,button,menu_bar).
attr(next_solution_button,order,1).
attr(next_solution_button,label,"Next solution").
attr(next_solution_button,icon,"fa-forward-step").
attr(next_solution_button,class,("btn-outline-primary";"px-2";"btn-sm")).
when(next_solution_button,click,call,next_solution(optN)).

elem(download_button,button,menu_bar).
attr(download_button,order,2).
attr(download_button,label,"Download").
attr(download_button,icon,"fa-download").
attr(download_button,class,("btn-outline-success";"px-2";"btn-sm")).
when(download_button,click,call,download("#show position/3. #show node/1. #show property/3. #show object/2.","generic_flatland_instance.lp")).

% Download in the domain's own format.
% Shown only if the domain declares actual_format(ButtonLabel,ShowProgram,FileName).
#defined actual_format/3.
#defined actual_format_incomplete/1.

elem(download_actual_button,button,menu_bar) :- actual_format(_,_,_).
attr(download_actual_button,order,3) :- actual_format(_,_,_).
attr(download_actual_button,label,Label) :- actual_format(Label,_,_).
attr(download_actual_button,icon,"fa-file-export") :- actual_format(_,_,_).
attr(download_actual_button,class,("btn-outline-success";"px-2";"btn-sm")) :- actual_format(_,_,_).
when(download_actual_button,click,call,download(Show,File)) :- actual_format(_,Show,File), not actual_format_incomplete(_).

% Do not write a file while an object would be missing from it.
notification_event(download_actual_button,click,error,"Download not possible",
    @concat("Object ",O," is incomplete. It needs a start and an end position and all required properties.")) :-
    actual_format(_,_,_), O=#min{X:actual_format_incomplete(X)}, actual_format_incomplete(O).

elem(restart_button,button,menu_bar).
attr(restart_button,order,4).
attr(restart_button,label,"Restart").
attr(restart_button,icon,"fa-arrows-rotate").
attr(restart_button,class,("btn-outline-primary";"px-2";"btn-sm")).
when(restart_button,click,update,(dialog(restart),visibility,shown)).

elem(help_button,button,menu_bar).
attr(help_button,order,5).
attr(help_button,label,"Help").
attr(help_button,icon,"fa-circle-question").
attr(help_button,class,("btn-outline-primary";"px-2";"btn-sm")).
when(help_button,click,update,(dialog(help),visibility,shown)).

% ============================================================
% GRAPH DISPLAY CONTEXT
% ============================================================

% All edges are hidden by default.
show_edges(on) :- _clinguin_context(show_edges,on).
show_edges(off) :- _clinguin_context(show_edges,off).
show_edges(off) :- not _clinguin_context(show_edges,_).

% All hyperedges are hidden by default.
show_hyperedges(on) :- _clinguin_context(show_hyperedges,on).
show_hyperedges(off) :- _clinguin_context(show_hyperedges,off).
show_hyperedges(off) :- not _clinguin_context(show_hyperedges,_).

% Edge hover is enabled by default.
edge_hover(on) :- not _clinguin_context(edge_hover,off).
edge_hover(on) :- _clinguin_context(edge_hover,on).
edge_hover(off) :- _clinguin_context(edge_hover,off).

% Hyperedge hover is enabled by default.
hyperedge_hover(on) :- not _clinguin_context(hyperedge_hover,off).
hyperedge_hover(on) :- _clinguin_context(hyperedge_hover,on).
hyperedge_hover(off) :- _clinguin_context(hyperedge_hover,off).

% ============================================================
% ACTIVE DOMAIN CONTAINER
% ============================================================

elem(active_domain_container,container,w) :- active_domain(_).
attr(active_domain_container,order,1) :- active_domain(_).
attr(active_domain_container,flex_direction,row) :- active_domain(_).
attr(active_domain_container,class,("d-flex";"flex-row";"align-items-center";"px-2";"py-1";"w-100")) :- active_domain(_).
attr(active_domain_container,"box-sizing","border-box") :- active_domain(_).

% ============================================================
% ACTIVE DOMAIN CARD
% ============================================================

elem(active_domain_card(D),container,active_domain_container) :- active_domain(D).
attr(active_domain_card(D),order,1) :- active_domain(D).
attr(active_domain_card(D),child_layout,flex) :- active_domain(D).
attr(active_domain_card(D),flex_direction,row) :- active_domain(D).
attr(active_domain_card(D),class,("d-flex";"flex-row";"flex-wrap";"align-items-center";"justify-content-between";"gap-2";"px-2";"py-2";"rounded-3";"w-100")) :- active_domain(D).
attr(active_domain_card(D),background_color,"#FFFFFF") :- active_domain(D).
attr(active_domain_card(D),"border","1px solid #DCE5F0") :- active_domain(D).
attr(active_domain_card(D),"border-left","3px solid #2563EB") :- active_domain(D).
attr(active_domain_card(D),"box-shadow","0 2px 6px rgba(15,23,42,0.05)") :- active_domain(D).
attr(active_domain_card(D),"min-width","0") :- active_domain(D).
attr(active_domain_card(D),"box-sizing","border-box") :- active_domain(D).

% ============================================================
% LEFT SIDE: DOMAIN INFORMATION
% ============================================================

elem(active_domain_left(D),container,active_domain_card(D)) :- active_domain(D).
attr(active_domain_left(D),order,1) :- active_domain(D).
attr(active_domain_left(D),flex_direction,row) :- active_domain(D).
attr(active_domain_left(D),class,("d-flex";"flex-row";"align-items-center";"gap-2";"flex-grow-1")) :- active_domain(D).
attr(active_domain_left(D),"min-width","0") :- active_domain(D).

elem(active_domain_icon_box(D),container,active_domain_left(D)) :- active_domain(D).
attr(active_domain_icon_box(D),order,1) :- active_domain(D).
attr(active_domain_icon_box(D),flex_direction,row) :- active_domain(D).
attr(active_domain_icon_box(D),class,("d-flex";"align-items-center";"justify-content-center";"rounded-2";"flex-shrink-0")) :- active_domain(D).
attr(active_domain_icon_box(D),width,32) :- active_domain(D).
attr(active_domain_icon_box(D),height,32) :- active_domain(D).
attr(active_domain_icon_box(D),background_color,"#EFF6FF") :- active_domain(D).
attr(active_domain_icon_box(D),"border","1px solid #BFDBFE") :- active_domain(D).

elem(active_domain_icon(D),icon,active_domain_icon_box(D)) :- active_domain(D).
attr(active_domain_icon(D),order,1) :- active_domain(D).
attr(active_domain_icon(D),icon,"fa-layer-group") :- active_domain(D).
attr(active_domain_icon(D),class,("text-primary";"m-0")) :- active_domain(D).
attr(active_domain_icon(D),"font-size","14px") :- active_domain(D).

elem(active_domain_text(D),container,active_domain_left(D)) :- active_domain(D).
attr(active_domain_text(D),order,2) :- active_domain(D).
attr(active_domain_text(D),flex_direction,column) :- active_domain(D).
attr(active_domain_text(D),class,("d-flex";"flex-column";"gap-0";"flex-grow-1")) :- active_domain(D).
attr(active_domain_text(D),"min-width","0") :- active_domain(D).

elem(active_domain_label(D),label,active_domain_text(D)) :- active_domain(D).
attr(active_domain_label(D),order,1) :- active_domain(D).
attr(active_domain_label(D),label,"ACTIVE DOMAIN") :- active_domain(D).
attr(active_domain_label(D),class,("fw-bold";"text-primary";"m-0")) :- active_domain(D).
attr(active_domain_label(D),"font-size","8px") :- active_domain(D).
attr(active_domain_label(D),"letter-spacing","0.08em") :- active_domain(D).

elem(active_domain_name(D),label,active_domain_text(D)) :- active_domain(D).
attr(active_domain_name(D),order,2) :- active_domain(D).
attr(active_domain_name(D),label,@concat("",D)) :- active_domain(D).
attr(active_domain_name(D),class,("fw-semibold";"text-dark";"text-break";"m-0")) :- active_domain(D).
attr(active_domain_name(D),"font-size","13px") :- active_domain(D).
attr(active_domain_name(D),"line-height","1.1") :- active_domain(D).
attr(active_domain_name(D),"overflow-wrap","anywhere") :- active_domain(D).

% ============================================================
% RIGHT SIDE: DOMAIN STATUS
% ============================================================

elem(active_domain_right(D),container,active_domain_card(D)) :- active_domain(D).
attr(active_domain_right(D),order,2) :- active_domain(D).
attr(active_domain_right(D),flex_direction,row) :- active_domain(D).
attr(active_domain_right(D),class,("d-flex";"flex-row";"align-items-center";"gap-1";"flex-shrink-0")) :- active_domain(D).

elem(active_domain_status(D),container,active_domain_right(D)) :- active_domain(D).
attr(active_domain_status(D),order,1) :- active_domain(D).
attr(active_domain_status(D),flex_direction,row) :- active_domain(D).
attr(active_domain_status(D),class,("d-flex";"flex-row";"align-items-center";"gap-1";"rounded-pill";"px-2";"py-1")) :- active_domain(D).
attr(active_domain_status(D),background_color,"#ECFDF5") :- active_domain(D).
attr(active_domain_status(D),"border","1px solid #A7F3D0") :- active_domain(D).

elem(active_domain_status_icon(D),icon,active_domain_status(D)) :- active_domain(D).
attr(active_domain_status_icon(D),order,1) :- active_domain(D).
attr(active_domain_status_icon(D),icon,"fa-circle-check") :- active_domain(D).
attr(active_domain_status_icon(D),class,"text-success") :- active_domain(D).
attr(active_domain_status_icon(D),"font-size","9px") :- active_domain(D).

elem(active_domain_status_label(D),label,active_domain_status(D)) :- active_domain(D).
attr(active_domain_status_label(D),order,2) :- active_domain(D).
attr(active_domain_status_label(D),label,"Active") :- active_domain(D).
attr(active_domain_status_label(D),class,("fw-bold";"text-success";"text-nowrap";"m-0")) :- active_domain(D).
attr(active_domain_status_label(D),"font-size","9px") :- active_domain(D).

% ============================================================
% GRAPH VISUALIZATION CONTROLS
% ============================================================

elem(graph_controls(D),container,active_domain_card(D)) :- active_domain(D).
attr(graph_controls(D),order,3) :- active_domain(D).
attr(graph_controls(D),child_layout,flex) :- active_domain(D).
attr(graph_controls(D),flex_direction,row) :- active_domain(D).
attr(graph_controls(D),class,("d-flex";"flex-row";"flex-wrap";"align-items-center";"gap-2";"w-100";"pt-1";"mt-1";"border-top")) :- active_domain(D).

elem(graph_controls_header(D),container,graph_controls(D)) :- active_domain(D).
attr(graph_controls_header(D),order,1) :- active_domain(D).
attr(graph_controls_header(D),flex_direction,row) :- active_domain(D).
attr(graph_controls_header(D),class,("d-flex";"flex-row";"align-items-center";"gap-1";"me-1")) :- active_domain(D).

% FIX: Bind D through active_domain(D) in every header rule.

elem(graph_controls_icon(D),icon,graph_controls_header(D)) :-
    active_domain(D).

attr(graph_controls_icon(D),order,1) :-
    active_domain(D).

attr(graph_controls_icon(D),icon,"fa-diagram-project") :-
    active_domain(D).

attr(graph_controls_icon(D),class,"text-secondary") :-
    active_domain(D).

attr(graph_controls_icon(D),"font-size","11px") :-
    active_domain(D).

elem(graph_controls_label(D),label,graph_controls_header(D)) :-
    active_domain(D).

attr(graph_controls_label(D),order,2) :-
    active_domain(D).

attr(graph_controls_label(D),label,"GRAPH") :-
    active_domain(D).

attr(graph_controls_label(D),class,("fw-bold";"text-secondary";"m-0";"text-nowrap")) :-
    active_domain(D).

attr(graph_controls_label(D),"font-size","8px") :-
    active_domain(D).

attr(graph_controls_label(D),"letter-spacing","0.06em") :-
    active_domain(D).

% ============================================================
% SHOW / HIDE ALL EDGES
% ============================================================

elem(edges_toggle_button(D),button,graph_controls(D)) :- active_domain(D).
attr(edges_toggle_button(D),order,2) :- active_domain(D).

attr(edges_toggle_button(D),label,"Show all edges") :-
    active_domain(D), show_edges(off).

attr(edges_toggle_button(D),label,"Hide all edges") :-
    active_domain(D), show_edges(on).

attr(edges_toggle_button(D),icon,"fa-arrow-right") :-
    active_domain(D).

attr(edges_toggle_button(D),class,("btn-primary";"text-white";"px-2";"btn-sm")) :-
    active_domain(D), show_edges(on).

attr(edges_toggle_button(D),class,("btn-outline-primary";"px-2";"btn-sm")) :-
    active_domain(D), show_edges(off).

when(edges_toggle_button(D),click,context,(show_edges,on)) :-
    active_domain(D), show_edges(off).

when(edges_toggle_button(D),click,context,(show_edges,off)) :-
    active_domain(D), show_edges(on).

when(edges_toggle_button(D),click,call,get) :-
    active_domain(D).

% ============================================================
% SHOW / HIDE ALL HYPEREDGES
% ============================================================

elem(hyperedges_toggle_button(D),button,graph_controls(D)) :-
    active_domain(D).

attr(hyperedges_toggle_button(D),order,3) :-
    active_domain(D).

attr(hyperedges_toggle_button(D),label,"Show all hyperedges") :-
    active_domain(D), show_hyperedges(off).

attr(hyperedges_toggle_button(D),label,"Hide all hyperedges") :-
    active_domain(D), show_hyperedges(on).

attr(hyperedges_toggle_button(D),icon,"fa-code-branch") :-
    active_domain(D).

attr(hyperedges_toggle_button(D),class,("btn-info";"text-white";"px-2";"btn-sm")) :-
    active_domain(D), show_hyperedges(on).

attr(hyperedges_toggle_button(D),class,("btn-outline-info";"px-2";"btn-sm")) :-
    active_domain(D), show_hyperedges(off).

when(hyperedges_toggle_button(D),click,context,(show_hyperedges,on)) :-
    active_domain(D), show_hyperedges(off).

when(hyperedges_toggle_button(D),click,context,(show_hyperedges,off)) :-
    active_domain(D), show_hyperedges(on).

when(hyperedges_toggle_button(D),click,call,get) :-
    active_domain(D).

% ============================================================
% EDGE HOVER ON / OFF
% ============================================================

elem(edge_hover_toggle(D),button,graph_controls(D)) :-
    active_domain(D).

attr(edge_hover_toggle(D),order,4) :-
    active_domain(D).

attr(edge_hover_toggle(D),label,"Edge hover on") :-
    active_domain(D), edge_hover(on).

attr(edge_hover_toggle(D),label,"Edge hover off") :-
    active_domain(D), edge_hover(off).

attr(edge_hover_toggle(D),icon,"fa-computer-mouse") :-
    active_domain(D).

attr(edge_hover_toggle(D),class,("btn-success";"text-white";"px-2";"btn-sm")) :-
    active_domain(D), edge_hover(on).

attr(edge_hover_toggle(D),class,("btn-outline-secondary";"px-2";"btn-sm")) :-
    active_domain(D), edge_hover(off).

when(edge_hover_toggle(D),click,context,(edge_hover,off)) :-
    active_domain(D), edge_hover(on).

when(edge_hover_toggle(D),click,context,(edge_hover,on)) :-
    active_domain(D), edge_hover(off).

when(edge_hover_toggle(D),click,call,get) :-
    active_domain(D).

% ============================================================
% HYPEREDGE HOVER ON / OFF
% ============================================================

elem(hyperedge_hover_toggle(D),button,graph_controls(D)) :-
    active_domain(D).

attr(hyperedge_hover_toggle(D),order,5) :-
    active_domain(D).

attr(hyperedge_hover_toggle(D),label,"Hyperedge hover on") :-
    active_domain(D), hyperedge_hover(on).

attr(hyperedge_hover_toggle(D),label,"Hyperedge hover off") :-
    active_domain(D), hyperedge_hover(off).

attr(hyperedge_hover_toggle(D),icon,"fa-computer-mouse") :-
    active_domain(D).

attr(hyperedge_hover_toggle(D),class,("btn-success";"text-white";"px-2";"btn-sm")) :-
    active_domain(D), hyperedge_hover(on).

attr(hyperedge_hover_toggle(D),class,("btn-outline-secondary";"px-2";"btn-sm")) :-
    active_domain(D), hyperedge_hover(off).

when(hyperedge_hover_toggle(D),click,context,(hyperedge_hover,off)) :-
    active_domain(D), hyperedge_hover(on).

when(hyperedge_hover_toggle(D),click,context,(hyperedge_hover,on)) :-
    active_domain(D), hyperedge_hover(off).

when(hyperedge_hover_toggle(D),click,call,get) :-
    active_domain(D).

% ============================================================
% HOVER INSTRUCTION
% ============================================================

elem(graph_hover_info(D),container,graph_controls(D)) :-
    active_domain(D).

attr(graph_hover_info(D),order,6) :-
    active_domain(D).

attr(graph_hover_info(D),flex_direction,row) :-
    active_domain(D).

attr(graph_hover_info(D),class,("d-flex";"flex-row";"align-items-center";"gap-1";"ms-auto")) :-
    active_domain(D).

elem(graph_hover_icon(D),icon,graph_hover_info(D)) :-
    active_domain(D).

attr(graph_hover_icon(D),order,1) :-
    active_domain(D).

attr(graph_hover_icon(D),icon,"fa-circle-info") :-
    active_domain(D).

attr(graph_hover_icon(D),class,"text-secondary") :-
    active_domain(D).

attr(graph_hover_icon(D),"font-size","9px") :-
    active_domain(D).

elem(graph_hover_label(D),label,graph_hover_info(D)) :-
    active_domain(D).

attr(graph_hover_label(D),order,2) :-
    active_domain(D).

attr(graph_hover_label(D),label,"Hover a cell to inspect its connections") :-
    active_domain(D).

attr(graph_hover_label(D),class,("text-secondary";"m-0")) :-
    active_domain(D).

attr(graph_hover_label(D),"font-size","9px") :-
    active_domain(D).

% ============================================================
% SHARED MODAL APPEARANCE
% ============================================================

attr(dialog(D),size,"lg") :-
    elem(dialog(D),modal,w).

elem(dialog_sheet(D),container,dialog(D)) :-
    elem(dialog(D),modal,w).

attr(dialog_sheet(D),order,1) :-
    elem(dialog(D),modal,w).

attr(dialog_sheet(D),child_layout,flex) :-
    elem(dialog(D),modal,w).

attr(dialog_sheet(D),flex_direction,column) :-
    elem(dialog(D),modal,w).

attr(dialog_sheet(D),class,("d-flex";"flex-column";"gap-2";"p-2";"w-100")) :-
    elem(dialog(D),modal,w).

% ============================================================
% CLEAR SESSION EDITS MODAL
% ============================================================

elem(dialog(clear),modal,w).
attr(dialog(clear),visibility,hidden).
attr(dialog(clear),title,"Clear session edits?").

elem(dialog_text(clear),label,dialog_sheet(clear)).
attr(dialog_text(clear),order,1).
attr(dialog_text(clear),label,"Remove session-added facts? Source files will remain available.").
attr(dialog_text(clear),class,("p-2";"text-secondary";"m-0")).

elem(confirm_clear,button,dialog_sheet(clear)).
attr(confirm_clear,order,2).
attr(confirm_clear,label,"Confirm").
attr(confirm_clear,icon,"fa-trash-can").
attr(confirm_clear,class,("btn-danger";"px-3";"align-self-end")).
when(confirm_clear,click,cell,clear_atoms).
when(confirm_clear,click,update,(dialog(clear),visibility,hidden)).

% ============================================================
% RESTART MODAL
% ============================================================

elem(dialog(restart),modal,w).
attr(dialog(restart),visibility,hidden).
attr(dialog(restart),title,"Restart the session?").

elem(dialog_text(restart),label,dialog_sheet(restart)).
attr(dialog_text(restart),order,1).
attr(dialog_text(restart),label,"Restore the original state and clear all session edits.").
attr(dialog_text(restart),class,("text-secondary";"text-start";"d-block";"m-0")).

elem(dialog_actions(restart),container,dialog_sheet(restart)).
attr(dialog_actions(restart),order,2).
attr(dialog_actions(restart),child_layout,flex).
attr(dialog_actions(restart),flex_direction,row).
attr(dialog_actions(restart),class,("d-flex";"flex-row";"justify-content-end";"align-items-center";"gap-2";"w-100";"border-top";"pt-2")).

elem(cancel_restart,button,dialog_actions(restart)).
attr(cancel_restart,order,1).
attr(cancel_restart,label,"Cancel").
attr(cancel_restart,class,("btn-outline-secondary";"px-3";"btn-sm")).
when(cancel_restart,click,update,(dialog(restart),visibility,hidden)).

elem(confirm_restart,button,dialog_actions(restart)).
attr(confirm_restart,order,2).
attr(confirm_restart,label,"Confirm restart").
attr(confirm_restart,icon,"fa-arrows-rotate").
attr(confirm_restart,class,("btn-danger";"px-3";"btn-sm")).
when(confirm_restart,click,update,(dialog(restart),visibility,hidden)).
when(confirm_restart,click,call,restart).

% ============================================================
% HELP MODAL
% ============================================================

elem(dialog(help),modal,w).
attr(dialog(help),visibility,hidden).
attr(dialog(help),title,"MAPF Instance Editor - Help").

elem(dialog_text(help),label,dialog_sheet(help)).
attr(dialog_text(help),order,1).
attr(dialog_text(help),label,"This UI uses a generic and extensible Answer Set Programming (ASP) representation to support the generation, diagnosis, and visualization of Multi-Agent Path Finding (MAPF), Flatland, and other compatible grid-based domain instances using Clinguin. Instances are described through common predicates such as object/2, property/3, node/1, position/3, and image/3. Together, they describe which objects exist, their attributes, the available locations, their placements, and their visual appearance. The catalogue lists available objects. Use Add object to create an object. Inspect an object to manage its properties. To place an object, select it, choose a role such as start, end, or cell, and click a grid node. The same object can have different positions and images for different roles. GRAPH VISUALIZATION: Show all edges and Show all hyperedges are independent controls. Each can display or hide its graph without changing the other. Edge hover and Hyperedge hover are also independent. When enabled, hovering a cell reveals its associated connections, provided the corresponding Show all control is off. For hyperedges, both segments are displayed together only when hovering over the middle node.").

attr(dialog_text(help),class,("p-2";"text-secondary";"text-start";"lh-base")).

% ============================================================
% GLOBAL BUTTON STYLING
% ============================================================

attr(E,class,("rounded-3";"btn-sm")) :-
    elem(E,button,_).

% GLOBAL LABEL STYLING

attr(E,class,"m-0") :-
    elem(E,label,_).