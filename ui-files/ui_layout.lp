
% ============================================================
% WORKSPACE
% ============================================================

elem(workspace,container,w).
attr(workspace,order,2).
attr(workspace,child_layout,flex).
attr(workspace,flex_direction,row).
attr(workspace,class,("d-flex";"flex-row";"flex-wrap";"align-items-start";"p-2";"bg-light")).

elem(main_panel,container,workspace).
attr(main_panel,order,1).
attr(main_panel,child_layout,flex).
attr(main_panel,flex_direction,column).
attr(main_panel,class,("col-12";"col-lg-9";"pe-lg-3";"d-flex";"flex-column";"gap-2")).
attr(main_panel,"min-width","0").

% ============================================================
% GRID SETUP MODAL
% ============================================================

elem(grid_setup_modal,modal,w).
attr(grid_setup_modal,title,"Create a new grid").
attr(grid_setup_modal,size,"m").
attr(grid_setup_modal,visibility,shown) :- grid_setup_required.
attr(grid_setup_modal,visibility,hidden) :- not grid_setup_required.

elem(grid_setup_body,container,grid_setup_modal).
attr(grid_setup_body,child_layout,flex).
attr(grid_setup_body,flex_direction,column).
attr(grid_setup_body,class,("gap-3";"p-2")).

elem(grid_setup_intro,container,grid_setup_body).
attr(grid_setup_intro,order,1).
attr(grid_setup_intro,class,("d-flex";"flex-column";"gap-1";"p-3";"rounded-3")).
attr(grid_setup_intro,background_color,"#eff6ff").
attr(grid_setup_intro,"border","1px solid #dbeafe").

elem(grid_setup_heading,label,grid_setup_intro).
attr(grid_setup_heading,order,1).
attr(grid_setup_heading,label,"Build your workspace").
attr(grid_setup_heading,class,("text-start";"fw-bold";"text-primary")).

elem(grid_setup_description,label,grid_setup_intro).
attr(grid_setup_description,order,2).
attr(grid_setup_description,label,"Choose a positive whole number for each dimension.").
attr(grid_setup_description,class,("text-start";"small";"text-secondary")).

elem(grid_setup_dimensions,container,grid_setup_body).
attr(grid_setup_dimensions,order,2).
attr(grid_setup_dimensions,child_layout,flex).
attr(grid_setup_dimensions,flex_direction,row).
attr(grid_setup_dimensions,class,("flex-wrap";"gap-3")).

elem(grid_setup_width_group,container,grid_setup_dimensions).
attr(grid_setup_width_group,order,1).
attr(grid_setup_width_group,class,("d-flex";"flex-column";"gap-2";"p-3";"border";"rounded-3";"bg-white")).
attr(grid_setup_width_group,"flex","1 1 170px").

elem(grid_setup_width_label,label,grid_setup_width_group).
attr(grid_setup_width_label,order,1).
attr(grid_setup_width_label,label,"Width").
attr(grid_setup_width_label,class,("text-start";"fw-semibold")).

elem(grid_setup_width_input,textfield,grid_setup_width_group).
attr(grid_setup_width_input,order,2).
attr(grid_setup_width_input,input_type,number).
attr(grid_setup_width_input,positive_integer,true).
attr(grid_setup_width_input,class,("form-control-lg";"rounded-3";"fw-semibold")).
when(grid_setup_width_input,input,context,(width,_value)) :- grid_setup_required.

elem(grid_setup_width_hint,label,grid_setup_width_group).
attr(grid_setup_width_hint,order,3).
attr(grid_setup_width_hint,label,"Columns · horizontal · minimum 1").
attr(grid_setup_width_hint,class,("text-start";"small";"text-secondary")).

elem(grid_setup_height_group,container,grid_setup_dimensions).
attr(grid_setup_height_group,order,2).
attr(grid_setup_height_group,class,("d-flex";"flex-column";"gap-2";"p-3";"border";"rounded-3";"bg-white")).
attr(grid_setup_height_group,"flex","1 1 170px").

elem(grid_setup_height_label,label,grid_setup_height_group).
attr(grid_setup_height_label,order,1).
attr(grid_setup_height_label,label,"Height").
attr(grid_setup_height_label,class,("text-start";"fw-semibold")).

elem(grid_setup_height_input,textfield,grid_setup_height_group).
attr(grid_setup_height_input,order,2).
attr(grid_setup_height_input,input_type,number).
attr(grid_setup_height_input,positive_integer,true).
attr(grid_setup_height_input,class,("form-control-lg";"rounded-3";"fw-semibold")).
when(grid_setup_height_input,input,context,(height,_value)) :- grid_setup_required.

elem(grid_setup_height_hint,label,grid_setup_height_group).
attr(grid_setup_height_hint,order,3).
attr(grid_setup_height_hint,label,"Rows · vertical · minimum 1").
attr(grid_setup_height_hint,class,("text-start";"small";"text-secondary")).

elem(grid_setup_origin,label,grid_setup_body).
attr(grid_setup_origin,order,3).
attr(grid_setup_origin,label,"First cell: (0, 0)").
attr(grid_setup_origin,class,("text-start";"small";"text-secondary";"px-3";"py-2";"bg-light";"rounded-3")).

elem(grid_setup_generate,button,grid_setup_body).
attr(grid_setup_generate,order,4).
attr(grid_setup_generate,label,"Create grid").
attr(grid_setup_generate,icon,"fa-border-all").
attr(grid_setup_generate,class,("btn-primary";"w-100";"py-3";"fw-semibold";"rounded-3";"shadow-sm")).
when(grid_setup_generate,click,call,add_atom(nodes(_context_value(width,int,1),_context_value(height,int,1)))) :- grid_setup_required.

% ============================================================
% SIDEBAR
% ============================================================

elem(sidebar_panel,container,workspace).
attr(sidebar_panel,order,2).
attr(sidebar_panel,class,("col-12";"col-lg-3";"d-flex";"flex-column";"bg-white";"border";"rounded-3";"shadow-sm";"overflow-hidden")).

% ============================================================
% GRID PANEL
% ============================================================

elem(grid_panel,container,main_panel) :- cell((_,_)).
attr(grid_panel,order,2) :- elem(grid_panel,container,main_panel).
attr(grid_panel,class,("d-flex";"flex-column";"bg-white";"border";"rounded-3";"shadow-sm";"mw-100";"overflow-hidden")) :- elem(grid_panel,container,main_panel).
attr(grid_panel,"min-width","0") :- elem(grid_panel,container,main_panel).
attr(grid_panel,"max-width","100%") :- elem(grid_panel,container,main_panel).
attr(grid_panel,"width","100%") :- elem(grid_panel,container,main_panel).

% ============================================================
% GRID HEADER
% ============================================================

elem(grid_header,container,grid_panel) :- elem(grid_panel,container,main_panel).
attr(grid_header,order,1) :- elem(grid_header,container,grid_panel).
attr(grid_header,flex_direction,row) :- elem(grid_header,container,grid_panel).
attr(grid_header,class,("d-flex";"flex-row";"flex-wrap";"align-items-center";"justify-content-between";"gap-2";"px-3";"py-2")) :- elem(grid_header,container,grid_panel).

elem(grid_title,label,grid_header) :- elem(grid_header,container,grid_panel).
attr(grid_title,order,1) :- elem(grid_title,label,grid_header).
attr(grid_title,label,"Grid workspace") :- elem(grid_title,label,grid_header).
attr(grid_title,class,("fw-bold";"text-dark")) :- elem(grid_title,label,grid_header).

elem(grid_dimensions,label,grid_header) :- elem(grid_header,container,grid_panel).
attr(grid_dimensions,order,2) :- elem(grid_dimensions,label,grid_header).
attr(grid_dimensions,class,("small";"text-secondary")) :- elem(grid_dimensions,label,grid_header).
attr(grid_dimensions,label,@concat(Rows," rows × ",Cols," columns · ",N," cells")) :- elem(grid_dimensions,label,grid_header), Rows=#count{R:cell((R,_))}, Cols=#count{C:cell((_,C))}, N=#count{R,C:cell((R,C))}.

% ============================================================
% GRID VIEWPORT
% ============================================================

elem(grid_viewport,container,grid_panel) :- elem(grid_panel,container,main_panel).
attr(grid_viewport,order,3) :- elem(grid_viewport,container,grid_panel).
attr(grid_viewport,child_layout,flex) :- elem(grid_viewport,container,grid_panel).
attr(grid_viewport,class,("w-100";"p-3";"bg-light";"overflow-x-auto";"overflow-y-hidden")) :- elem(grid_viewport,container,grid_panel).
attr(grid_viewport,"overflow-x","auto") :- elem(grid_viewport,container,grid_panel).
attr(grid_viewport,"overflow-y","hidden") :- elem(grid_viewport,container,grid_panel).
attr(grid_viewport,"min-width","0") :- elem(grid_viewport,container,grid_panel).
attr(grid_viewport,"max-width","100%") :- elem(grid_viewport,container,grid_panel).
attr(grid_viewport,"box-sizing","border-box") :- elem(grid_viewport,container,grid_panel).

% ============================================================
% GRID SURFACE
% ============================================================

elem(grid_surface,container,grid_viewport) :- elem(grid_viewport,container,grid_panel).
attr(grid_surface,order,1) :- elem(grid_surface,container,grid_viewport).
attr(grid_surface,child_layout,grid) :- elem(grid_surface,container,grid_viewport).
attr(grid_surface,class,("d-grid";"align-self-start";"flex-shrink-0";"p-0";"m-0";"bg-white")) :- elem(grid_surface,container,grid_viewport).
attr(grid_surface,"gridTemplateColumns","max-content") :- elem(grid_surface,container,grid_viewport).
attr(grid_surface,"gridAutoRows","65px") :- elem(grid_surface,container,grid_viewport).
attr(grid_surface,"width","max-content") :- elem(grid_surface,container,grid_viewport).

% ============================================================
% GRID ROWS
% ============================================================

elem(grid_row(Row),container,grid_surface) :- cell((Row,_)).
attr(grid_row(Row),order,Row) :- cell((Row,_)).
attr(grid_row(Row),child_layout,grid) :- cell((Row,_)).
attr(grid_row(Row),class,("d-grid";"p-0";"m-0")) :- cell((Row,_)).
attr(grid_row(Row),grid_row,Row-R0) :- cell((Row,_)), R0=#min{R:cell((R,_))}.
attr(grid_row(Row),grid_column,0) :- cell((Row,_)).
attr(grid_row(Row),"gridAutoColumns","65px") :- cell((Row,_)).
attr(grid_row(Row),"gridTemplateRows","65px") :- cell((Row,_)).

% ============================================================
% GRID CELLS
% ============================================================

elem(node_box(Row,Col),container,grid_row(Row)) :- cell((Row,Col)).
attr(node_box(Row,Col),order,Col) :- cell((Row,Col)).
attr(node_box(Row,Col),grid_row,0) :- cell((Row,Col)).
attr(node_box(Row,Col),grid_column,Col-C0) :- cell((Row,Col)), C0=#min{C:cell((_,C))}.
attr(node_box(Row,Col),child_layout,grid) :- cell((Row,Col)).
attr(node_box(Row,Col),class,("p-0";"m-0";"w-100";"h-100")) :- cell((Row,Col)).
attr(node_box(Row,Col),background_color,"white") :- cell((Row,Col)).
attr(node_box(Row,Col),"border-top","1px solid #cbd5e1") :- cell((Row,Col)).
attr(node_box(Row,Col),"border-left","1px solid #cbd5e1") :- cell((Row,Col)).
attr(node_box(Row,Col),"border-right","1px solid #cbd5e1") :- cell((Row,Col)), not cell((Row,Col+1)).
attr(node_box(Row,Col),"border-bottom","1px solid #cbd5e1") :- cell((Row,Col)), not cell((Row+1,Col)).
attr(node_box(Row,Col),"box-sizing","border-box") :- cell((Row,Col)).
attr(node_box(Row,Col),"gridTemplateColumns","minmax(0,1fr)") :- cell((Row,Col)).
attr(node_box(Row,Col),"gridTemplateRows","minmax(0,1fr)") :- cell((Row,Col)).
attr(node_box(Row,Col),"isolation","isolate") :- cell((Row,Col)).

% ============================================================
% GRAPH MODE AND INDEPENDENT HOVER STATES
% ============================================================

directed_edge(A,B) :- edge(A,B).
edge_endpoint(A) :- edge(A,_).
edge_endpoint(B) :- edge(_,B).

graph_mode(edges) :- not _clinguin_context(graph_mode,_).
graph_mode(M) :- _clinguin_context(graph_mode,M).

edge_hover(on) :- not _clinguin_context(edge_hover,off).
edge_hover(on) :- _clinguin_context(edge_hover,on).
edge_hover(off) :- _clinguin_context(edge_hover,off).

hyperedge_hover(on) :- not _clinguin_context(hyperedge_hover,off).
hyperedge_hover(on) :- _clinguin_context(hyperedge_hover,on).
hyperedge_hover(off) :- _clinguin_context(hyperedge_hover,off).

% ============================================================
% PLAIN EDGE COLORS
% ============================================================

edge_color((R1,C1),(R2,C2),"#2563eb") :- directed_edge((R1,C1),(R2,C2)), R1=R2, C2>C1.
edge_color((R1,C1),(R2,C2),"#16a34a") :- directed_edge((R1,C1),(R2,C2)), R1=R2, C2<C1.
edge_color((R1,C1),(R2,C2),"#ea580c") :- directed_edge((R1,C1),(R2,C2)), C1=C2, R2>R1.
edge_color((R1,C1),(R2,C2),"#9333ea") :- directed_edge((R1,C1),(R2,C2)), C1=C2, R2<R1.
edge_color((R1,C1),(R2,C2),"#2563eb") :- directed_edge((R1,C1),(R2,C2)), R1!=R2, C1!=C2.

% ============================================================
% SHARED ANCHORS FOR PLAIN EDGES
% ============================================================

elem(edge_anchor(R,C),container,node_box(R,C)) :- edge_endpoint((R,C)), cell((R,C)).
attr(edge_anchor(R,C),grid_row,0) :- edge_endpoint((R,C)), cell((R,C)).
attr(edge_anchor(R,C),grid_column,0) :- edge_endpoint((R,C)), cell((R,C)).
attr(edge_anchor(R,C),class,("p-0";"m-0";"pe-none")) :- edge_endpoint((R,C)), cell((R,C)).
attr(edge_anchor(R,C),"width","2px") :- edge_endpoint((R,C)), cell((R,C)).
attr(edge_anchor(R,C),"height","2px") :- edge_endpoint((R,C)), cell((R,C)).
attr(edge_anchor(R,C),"min-width","0") :- edge_endpoint((R,C)), cell((R,C)).
attr(edge_anchor(R,C),"min-height","0") :- edge_endpoint((R,C)), cell((R,C)).
attr(edge_anchor(R,C),"align-self","center") :- edge_endpoint((R,C)), cell((R,C)).
attr(edge_anchor(R,C),"justify-self","center") :- edge_endpoint((R,C)), cell((R,C)).
attr(edge_anchor(R,C),"pointer-events","none") :- edge_endpoint((R,C)), cell((R,C)).

% ============================================================
% PLAIN EDGE LINES
% ============================================================

elem(grid_directed_edge(A,B),line,w) :- directed_edge(A,B).
attr(grid_directed_edge((R1,C1),(R2,C2)),start,edge_anchor(R1,C1)) :- directed_edge((R1,C1),(R2,C2)), cell((R1,C1)).
attr(grid_directed_edge((R1,C1),(R2,C2)),end,edge_anchor(R2,C2)) :- directed_edge((R1,C1),(R2,C2)), cell((R2,C2)).
attr(grid_directed_edge(A,B),path,"arc") :- directed_edge(A,B).
attr(grid_directed_edge(A,B),size,2) :- directed_edge(A,B).
attr(grid_directed_edge(A,B),startPlug,"behind") :- directed_edge(A,B).
attr(grid_directed_edge(A,B),endPlug,"arrow1") :- directed_edge(A,B).
attr(grid_directed_edge(A,B),endPlugSize,1) :- directed_edge(A,B).
attr(grid_directed_edge(A,B),outline,false) :- directed_edge(A,B).
attr(grid_directed_edge(A,B),dropShadow,false) :- directed_edge(A,B).
attr(grid_directed_edge(A,B),"pointer-events","none") :- directed_edge(A,B).

% ============================================================
% PLAIN EDGE DISPLAY
% ============================================================

attr(grid_directed_edge(A,B),color,Color) :- graph_mode(edges), edge_hover(off), directed_edge(A,B), edge_color(A,B,Color).
attr(grid_directed_edge(A,B),endPlugColor,Color) :- graph_mode(edges), edge_hover(off), directed_edge(A,B), edge_color(A,B,Color).
attr(grid_directed_edge(A,B),color,"rgba(0,0,0,0)") :- directed_edge(A,B), graph_mode(hyperedges).
attr(grid_directed_edge(A,B),endPlugColor,"rgba(0,0,0,0)") :- directed_edge(A,B), graph_mode(hyperedges).
attr(grid_directed_edge(A,B),color,"rgba(0,0,0,0)") :- directed_edge(A,B), graph_mode(edges), edge_hover(on).
attr(grid_directed_edge(A,B),endPlugColor,"rgba(0,0,0,0)") :- directed_edge(A,B), graph_mode(edges), edge_hover(on).

% ============================================================
% HOVER: SHOW OUTGOING PLAIN EDGES
% ============================================================

when(node_box(R,C),mouseenter,update,(grid_directed_edge((R,C),B),color,Color)) :- graph_mode(edges), edge_hover(on), directed_edge((R,C),B), edge_color((R,C),B,Color).
when(node_box(R,C),mouseenter,update,(grid_directed_edge((R,C),B),endPlugColor,Color)) :- graph_mode(edges), edge_hover(on), directed_edge((R,C),B), edge_color((R,C),B,Color).

% ============================================================
% HOVER: SHOW INCOMING PLAIN EDGES
% ============================================================

when(node_box(R,C),mouseenter,update,(grid_directed_edge(A,(R,C)),color,Color)) :- graph_mode(edges), edge_hover(on), directed_edge(A,(R,C)), edge_color(A,(R,C),Color).
when(node_box(R,C),mouseenter,update,(grid_directed_edge(A,(R,C)),endPlugColor,Color)) :- graph_mode(edges), edge_hover(on), directed_edge(A,(R,C)), edge_color(A,(R,C),Color).

% ============================================================
% HOVER: HIDE PLAIN EDGES WHEN LEAVING A CELL
% ============================================================

when(node_box(R,C),mouseleave,update,(grid_directed_edge((R,C),B),color,"rgba(0,0,0,0)")) :- graph_mode(edges), edge_hover(on), directed_edge((R,C),B).
when(node_box(R,C),mouseleave,update,(grid_directed_edge((R,C),B),endPlugColor,"rgba(0,0,0,0)")) :- graph_mode(edges), edge_hover(on), directed_edge((R,C),B).
when(node_box(R,C),mouseleave,update,(grid_directed_edge(A,(R,C)),color,"rgba(0,0,0,0)")) :- graph_mode(edges), edge_hover(on), directed_edge(A,(R,C)).
when(node_box(R,C),mouseleave,update,(grid_directed_edge(A,(R,C)),endPlugColor,"rgba(0,0,0,0)")) :- graph_mode(edges), edge_hover(on), directed_edge(A,(R,C)).

% ============================================================
% HYPEREDGE COLORS
% ============================================================

hyperedge_palette(0,"#2563eb").
hyperedge_palette(1,"#16a34a").
hyperedge_palette(2,"#ea580c").
hyperedge_palette(3,"#9333ea").
hyperedge_palette(4,"#db2777").
hyperedge_palette(5,"#ca8a04").
hyperedge_palette(6,"#0891b2").
hyperedge_palette(7,"#65a30d").

hyperedge_index(N1,N,N2,I) :- hyperedge(N1,N,N2), I=#count{N1',N2':hyperedge(N1',N,N2'),(N1',N2')<(N1,N2)}.
hyperedge_color(N1,N,N2,Color) :- hyperedge_index(N1,N,N2,I), PI=I\8, hyperedge_palette(PI,Color).

% ============================================================
% HYPEREDGE OFFSETS
% One offset is shared by all three anchors of each hyperedge.
% ============================================================

hyperedge_offset(N1,N,N2,Offset) :- hyperedge_index(N1,N,N2,I), J=I\7, Offset=(J-3)*2.

% ============================================================
% HYPEREDGE ANCHOR CELLS
% ============================================================

hyperedge_anchor_cell(N1,N,N2,N1) :- hyperedge(N1,N,N2).
hyperedge_anchor_cell(N1,N,N2,N) :- hyperedge(N1,N,N2).
hyperedge_anchor_cell(N1,N,N2,N2) :- hyperedge(N1,N,N2).

% ============================================================
% HYPEREDGE SEGMENT FILTERING
%
% Segment 1 connects N1 -> N.
% It is shown only if the hovered cell is N1 or N.
%
% Segment 2 connects N -> N2.
% It is shown only if the hovered cell is N or N2.
%
% This prevents displaying the segment between two neighboring
% cells when neither of them is the currently hovered cell.
% ============================================================

hyperedge_segment_touches_cell(N1,N,N2,1,HoveredCell) :- hyperedge(N1,N,N2), HoveredCell=N1.
hyperedge_segment_touches_cell(N1,N,N2,1,HoveredCell) :- hyperedge(N1,N,N2), HoveredCell=N.
hyperedge_segment_touches_cell(N1,N,N2,2,HoveredCell) :- hyperedge(N1,N,N2), HoveredCell=N.
hyperedge_segment_touches_cell(N1,N,N2,2,HoveredCell) :- hyperedge(N1,N,N2), HoveredCell=N2.

% ============================================================
% UNIQUE HYPEREDGE ANCHORS
% ============================================================

elem(hyperedge_anchor(N1,N,N2,Node),container,node_box(R,C)) :- hyperedge_anchor_cell(N1,N,N2,Node), Node=(R,C), cell((R,C)).
attr(hyperedge_anchor(N1,N,N2,Node),grid_row,0) :- hyperedge_anchor_cell(N1,N,N2,Node).
attr(hyperedge_anchor(N1,N,N2,Node),grid_column,0) :- hyperedge_anchor_cell(N1,N,N2,Node).
attr(hyperedge_anchor(N1,N,N2,Node),class,("p-0";"m-0";"pe-none")) :- hyperedge_anchor_cell(N1,N,N2,Node).
attr(hyperedge_anchor(N1,N,N2,Node),"width","1px") :- hyperedge_anchor_cell(N1,N,N2,Node).
attr(hyperedge_anchor(N1,N,N2,Node),"height","1px") :- hyperedge_anchor_cell(N1,N,N2,Node).
attr(hyperedge_anchor(N1,N,N2,Node),"min-width","0") :- hyperedge_anchor_cell(N1,N,N2,Node).
attr(hyperedge_anchor(N1,N,N2,Node),"min-height","0") :- hyperedge_anchor_cell(N1,N,N2,Node).
attr(hyperedge_anchor(N1,N,N2,Node),"align-self","center") :- hyperedge_anchor_cell(N1,N,N2,Node).
attr(hyperedge_anchor(N1,N,N2,Node),"justify-self","center") :- hyperedge_anchor_cell(N1,N,N2,Node).
attr(hyperedge_anchor(N1,N,N2,Node),"position","relative") :- hyperedge_anchor_cell(N1,N,N2,Node).
attr(hyperedge_anchor(N1,N,N2,Node),"left",@concat(Offset,"px")) :- hyperedge_anchor_cell(N1,N,N2,Node), hyperedge_offset(N1,N,N2,Offset).
attr(hyperedge_anchor(N1,N,N2,Node),"pointer-events","none") :- hyperedge_anchor_cell(N1,N,N2,Node).

% ============================================================
% HYPEREDGE SEGMENT LINES
% ============================================================

elem(grid_hyperedge_seg(N1,N,N2,1),line,w) :- hyperedge(N1,N,N2).
elem(grid_hyperedge_seg(N1,N,N2,2),line,w) :- hyperedge(N1,N,N2).

attr(grid_hyperedge_seg(N1,N,N2,1),start,hyperedge_anchor(N1,N,N2,N1)) :- hyperedge(N1,N,N2).
attr(grid_hyperedge_seg(N1,N,N2,1),end,hyperedge_anchor(N1,N,N2,N)) :- hyperedge(N1,N,N2).
attr(grid_hyperedge_seg(N1,N,N2,2),start,hyperedge_anchor(N1,N,N2,N)) :- hyperedge(N1,N,N2).
attr(grid_hyperedge_seg(N1,N,N2,2),end,hyperedge_anchor(N1,N,N2,N2)) :- hyperedge(N1,N,N2).

% ============================================================
% HYPEREDGE LINE STYLE
% ============================================================

attr(grid_hyperedge_seg(N1,N,N2,K),path,"fluid") :- hyperedge(N1,N,N2), K=(1;2).
attr(grid_hyperedge_seg(N1,N,N2,K),size,1) :- hyperedge(N1,N,N2), K=(1;2).
attr(grid_hyperedge_seg(N1,N,N2,K),startPlug,"behind") :- hyperedge(N1,N,N2), K=(1;2).
attr(grid_hyperedge_seg(N1,N,N2,K),endPlug,"arrow1") :- hyperedge(N1,N,N2), K=(1;2).
attr(grid_hyperedge_seg(N1,N,N2,K),endPlugSize,1) :- hyperedge(N1,N,N2), K=(1;2).
attr(grid_hyperedge_seg(N1,N,N2,K),outline,false) :- hyperedge(N1,N,N2), K=(1;2).
attr(grid_hyperedge_seg(N1,N,N2,K),dropShadow,false) :- hyperedge(N1,N,N2), K=(1;2).
attr(grid_hyperedge_seg(N1,N,N2,K),"pointer-events","none") :- hyperedge(N1,N,N2), K=(1;2).

% ============================================================
% HYPEREDGE DISPLAY
% ============================================================

% Show all hyperedges when hover filtering is disabled.
attr(grid_hyperedge_seg(N1,N,N2,K),color,Color) :- graph_mode(hyperedges), hyperedge_hover(off), hyperedge(N1,N,N2), hyperedge_color(N1,N,N2,Color), K=(1;2).
attr(grid_hyperedge_seg(N1,N,N2,K),endPlugColor,Color) :- graph_mode(hyperedges), hyperedge_hover(off), hyperedge(N1,N,N2), hyperedge_color(N1,N,N2,Color), K=(1;2).

% Hide all hyperedges when the plain-edge mode is active.
attr(grid_hyperedge_seg(N1,N,N2,K),color,"rgba(0,0,0,0)") :- hyperedge(N1,N,N2), graph_mode(edges), K=(1;2).
attr(grid_hyperedge_seg(N1,N,N2,K),endPlugColor,"rgba(0,0,0,0)") :- hyperedge(N1,N,N2), graph_mode(edges), K=(1;2).

% In hover mode, all hyperedge segments start hidden.
attr(grid_hyperedge_seg(N1,N,N2,K),color,"rgba(0,0,0,0)") :- hyperedge(N1,N,N2), graph_mode(hyperedges), hyperedge_hover(on), K=(1;2).
attr(grid_hyperedge_seg(N1,N,N2,K),endPlugColor,"rgba(0,0,0,0)") :- hyperedge(N1,N,N2), graph_mode(hyperedges), hyperedge_hover(on), K=(1;2).

% ============================================================
% HOVER: SHOW ONLY SEGMENTS CONNECTED TO THE HOVERED CELL
% ============================================================

when(node_box(R,C),mouseenter,update,(grid_hyperedge_seg(N1,N,N2,1),color,Color)) :- graph_mode(hyperedges), hyperedge_hover(on), hyperedge_segment_touches_cell(N1,N,N2,1,(R,C)), hyperedge_color(N1,N,N2,Color).
when(node_box(R,C),mouseenter,update,(grid_hyperedge_seg(N1,N,N2,1),endPlugColor,Color)) :- graph_mode(hyperedges), hyperedge_hover(on), hyperedge_segment_touches_cell(N1,N,N2,1,(R,C)), hyperedge_color(N1,N,N2,Color).
when(node_box(R,C),mouseenter,update,(grid_hyperedge_seg(N1,N,N2,2),color,Color)) :- graph_mode(hyperedges), hyperedge_hover(on), hyperedge_segment_touches_cell(N1,N,N2,2,(R,C)), hyperedge_color(N1,N,N2,Color).
when(node_box(R,C),mouseenter,update,(grid_hyperedge_seg(N1,N,N2,2),endPlugColor,Color)) :- graph_mode(hyperedges), hyperedge_hover(on), hyperedge_segment_touches_cell(N1,N,N2,2,(R,C)), hyperedge_color(N1,N,N2,Color).

% ============================================================
% HOVER: HIDE ONLY SEGMENTS CONNECTED TO THE CELL WHEN LEAVING
% ============================================================

when(node_box(R,C),mouseleave,update,(grid_hyperedge_seg(N1,N,N2,K),color,"rgba(0,0,0,0)")) :- graph_mode(hyperedges), hyperedge_hover(on), hyperedge_segment_touches_cell(N1,N,N2,K,(R,C)), K=(1;2).
when(node_box(R,C),mouseleave,update,(grid_hyperedge_seg(N1,N,N2,K),endPlugColor,"rgba(0,0,0,0)")) :- graph_mode(hyperedges), hyperedge_hover(on), hyperedge_segment_touches_cell(N1,N,N2,K,(R,C)), K=(1;2).

% ============================================================
% CELL HOVER HIGHLIGHT
% ============================================================

when(node_box(R,C),mouseenter,update,(node_box(R,C),background_color,"#eff6ff")) :- cell((R,C)).
when(node_box(R,C),mouseleave,update,(node_box(R,C),background_color,"white")) :- cell((R,C)).

% ============================================================
% PLACE OBJECT
% ============================================================

when(node_box(Row,Col),click,call,add_atom(position((Row,Col),R,O))) :- cell((Row,Col)), valid_object_placement(Row,Col,O,T,R).

% ============================================================
% SUCCESS NOTIFICATION
% ============================================================

notification_event(node_box(Row,Col),click,success,"Object Placed",@concat("Object ",O," of type ",T," was placed at cell (",Row,",",Col,") in the grid.")) :- cell((Row,Col)), valid_object_placement(Row,Col,O,T,R).

% ============================================================
% REJECTED PLACEMENT NOTIFICATION
% ============================================================

notification_event(node_box(Row,Col),click,error,"Placement Rejected",@concat("Cannot place object ",O," of type ",T," at cell (",Row,",",Col,"). The placement violates a declared constraint.")) :- cell((Row,Col)), valid_object_placement(Row,Col,O,T,R), object_placement_rejected((Row,Col),O,T,R).

% ============================================================
% NO GRID
% ============================================================

elem(no_grid,label,main_panel) :- not cell((_,_)).
attr(no_grid,order,2) :- elem(no_grid,label,main_panel).
attr(no_grid,label,"No cells available. Use Create grid to set the width and height.") :- elem(no_grid,label,main_panel), not cell(_).
attr(no_grid,label,"No grid coordinates available. Use cell((Row,Column)).") :- elem(no_grid,label,main_panel), cell(_).
attr(no_grid,class,("p-5";"text-center";"text-muted")) :- elem(no_grid,label,main_panel).

% ============================================================
% OPEN GRID SETUP
% ============================================================

elem(open_grid_setup,button,main_panel) :- grid_setup_required.
attr(open_grid_setup,order,3) :- grid_setup_required.
attr(open_grid_setup,label,"Create grid") :- grid_setup_required.
attr(open_grid_setup,class,("btn-primary";"align-self-center")) :- grid_setup_required.
when(open_grid_setup,click,update,(grid_setup_modal,visibility,shown)) :- grid_setup_required.

% ============================================================
% DISPLAY PLACED OBJECTS
% ============================================================

elem(grid_placement(Row,Col,R,O),container,node_box(Row,Col)) :- cell((Row,Col)), position((Row,Col),R,O), object(O,_).
attr(grid_placement(Row,Col,R,O),grid_row,0) :- elem(grid_placement(Row,Col,R,O),container,_).
attr(grid_placement(Row,Col,R,O),grid_column,0) :- elem(grid_placement(Row,Col,R,O),container,_).
attr(grid_placement(Row,Col,R,O),class,("w-100";"h-100";"p-0";"m-0";"pe-none")) :- elem(grid_placement(Row,Col,R,O),container,_).
attr(grid_placement(Row,Col,R,O),"z-index",Level) :- elem(grid_placement(Row,Col,R,O),container,_), Level=#max{0;L,T:object(O,T),drawing_layer(T,L)}.
attr(grid_labels(Row,Col),"z-index",Highest+1) :- elem(grid_labels(Row,Col),container,_), Highest=#max{0;Level,R,O:attr(grid_placement(Row,Col,R,O),"z-index",Level)}.
attr(grid_placement(Row,Col,R,O),"min-width","0") :- elem(grid_placement(Row,Col,R,O),container,_).
attr(grid_placement(Row,Col,R,O),"min-height","0") :- elem(grid_placement(Row,Col,R,O),container,_).
attr(grid_placement(Row,Col,R,O),class,"overflow-hidden") :- elem(grid_placement(Row,Col,R,O),container,_).
attr(grid_placement(Row,Col,R,O),background_color,Color) :- elem(grid_placement(Row,Col,R,O),container,_), property(O,background_color,Color).

elem(grid_placement_image(Row,Col,R,O),canvas,grid_placement(Row,Col,R,O)) :- elem(grid_placement(Row,Col,R,O),container,_), image(O,R,I).
attr(grid_placement_image(Row,Col,R,O),image,I) :- elem(grid_placement_image(Row,Col,R,O),canvas,_), image(O,R,I).
attr(grid_placement_image(Row,Col,R,O),width,65) :- elem(grid_placement_image(Row,Col,R,O),canvas,_).
attr(grid_placement_image(Row,Col,R,O),height,65) :- elem(grid_placement_image(Row,Col,R,O),canvas,_).
attr(grid_placement_image(Row,Col,R,O),class,("w-100";"h-100";"pe-none")) :- elem(grid_placement_image(Row,Col,R,O),canvas,_).

% ============================================================
% SHARED OBJECT LABELS
% ============================================================

elem(grid_labels(Row,Col),container,node_box(Row,Col)) :- elem(grid_placement(Row,Col,_,_),container,_).
attr(grid_labels(Row,Col),grid_row,0) :- elem(grid_labels(Row,Col),container,_).
attr(grid_labels(Row,Col),grid_column,0) :- elem(grid_labels(Row,Col),container,_).
attr(grid_labels(Row,Col),child_layout,flex) :- elem(grid_labels(Row,Col),container,_).
attr(grid_labels(Row,Col),flex_direction,column) :- elem(grid_labels(Row,Col),container,_).
attr(grid_labels(Row,Col),class,("d-flex";"flex-column";"justify-content-end";"w-100";"h-100";"p-0";"m-0";"pe-none";"overflow-hidden")) :- elem(grid_labels(Row,Col),container,_).
attr(grid_labels(Row,Col),"min-width","0") :- elem(grid_labels(Row,Col),container,_).
attr(grid_labels(Row,Col),"min-height","0") :- elem(grid_labels(Row,Col),container,_).

elem(grid_object_label(Row,Col,O),label,grid_labels(Row,Col)) :- elem(grid_placement(Row,Col,_,O),container,_).
attr(grid_object_label(Row,Col,O),label,@concat("",ID)) :- elem(grid_object_label(Row,Col,O),label,_), object_display_ID(O,ID).
attr(grid_object_label(Row,Col,O),order,N) :- elem(grid_object_label(Row,Col,O),label,_), N=#count{Other:elem(grid_object_label(Row,Col,Other),label,_), Other<O}.
attr(grid_object_label(Row,Col,O),class,("d-block";"w-100";"text-center";"fw-bold";"text-dark";"text-truncate";"flex-shrink-0";"pe-none";"p-0";"m-0")) :- elem(grid_object_label(Row,Col,O),label,_).
attr(grid_object_label(Row,Col,O),"font-size","8px") :- elem(grid_object_label(Row,Col,O),label,_).
attr(grid_object_label(Row,Col,O),"line-height","9px") :- elem(grid_object_label(Row,Col,O),label,_).
attr(grid_object_label(Row,Col,O),background_color,"rgba(255,255,255,0.85)") :- elem(grid_object_label(Row,Col,O),label,_), not grid_selected_object(O).

% ============================================================
% HIGHLIGHT SELECTED OBJECT PLACEMENTS
% ============================================================

elem(grid_selection(Row,Col),container,node_box(Row,Col)) :- grid_selected_node(Row,Col).
attr(grid_selection(Row,Col),grid_row,0) :- grid_selected_node(Row,Col).
attr(grid_selection(Row,Col),grid_column,0) :- grid_selected_node(Row,Col).
attr(grid_selection(Row,Col),class,("w-100";"h-100";"p-0";"m-0";"pe-none")) :- grid_selected_node(Row,Col).
attr(grid_selection(Row,Col),"min-width","0") :- grid_selected_node(Row,Col).
attr(grid_selection(Row,Col),"min-height","0") :- grid_selected_node(Row,Col).
attr(grid_selection(Row,Col),"pointer-events","none") :- grid_selected_node(Row,Col).
attr(grid_selection(Row,Col),"box-shadow","inset 0 0 0 3px #f59e0b") :- grid_selected_node(Row,Col).
attr(grid_object_label(Row,Col,O),background_color,"#f59e0b") :- elem(grid_object_label(Row,Col,O),label,_), grid_selected_object(O).
