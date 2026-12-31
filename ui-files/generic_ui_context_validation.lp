% generic_ui_context_validation.lp

% This file contains validation rules  that depend  on generic domain predicates, 
% user-added atoms, and Clinguin UI context”
% The rules depends on the current user selection, so it is UI-context-dependent. 



% Expand the saved grid dimensions into generic nodes.
node((Row,Col)) :- _clinguin_atom(nodes(Width,Height)),Row=0..Height-1,Col=0..Width-1.



% ============================================================
% CURRENT UI SELECTION
% ============================================================

% Derive the object currently opened in the inspector.
object_selected_for_inspection(O,T) :-object(O,T),_clinguin_context(selected_for_inspection,O).

% Derive the object currently selected for grid placement.
object_selected(O,T) :-object(O,T),_clinguin_context(object_selected,O).

object_selected_for_placement(O,T,R):-object(O,T),object_selected(O,T),type_role(T,R),_clinguin_context(selected_role_for_placement,R).


% ============================================================
% ============================================================
% MISSING IMAGE ROLE VALIDATION
% ============================================================
%
% PURPOSE:
% Identify image roles for which the selected object
% does not yet have an assigned image.
%
% CHECKS:
% - Whether object O of type T is selected for inspection.
% - Whether role R is declared for object type T.
% - Whether object O has no image assigned for role R.
%
% RESULTS:
% - object_missing_image_for_role/3:
%     Identifies each missing role image.
%
% - object_missing_image/2:
%     Indicates that the selected object has at least
%     one missing role image.
%
% - has_object_missing_image_for_role/2:
%     Indicates that at least one role image is missing.
%
% NOTE:
% This section depends on object_selected_for_inspection/2.
% If that predicate depends on Clinguin UI context,
% these rules are UI-context-dependent.
%


% Identify each missing image role for the selected object.
object_missing_image_for_role(O,T,R) :-object_selected_for_inspection(O,T), type_role(T,R),not image(O,R,_).

% True if the selected object is missing at least one image.
object_missing_image(O,T) :-object_missing_image_for_role(O,T,_).

% True if at least one declared image role is missing.
has_object_missing_image_for_role(O,T) :-object_missing_image_for_role(O,T,_).


% ============================================================
% SAME-TYPE OBJECT PLACEMENT CONFLICT
% ============================================================
%
% Detects whether the selected object is being placed at
% a node already occupied by another object of the same type.
%
%
% ============================================================
% An object cannot be placed if another object of the same type occupies the selected node.
% Thsi rule prevents two different objects of the same type from occupying the same node,
same_type_placement_conflict(N,R,O,T) :-object_selected_for_placement(O,T,R),position(N,ExistingRole,ExistingObject),object(ExistingObject,T),ExistingObject != O.

% A train should not be allowed to be placed on an empty grid cell. It must be placed on a cell that already contains a track.


% ============================================================
% GENERIC PLACEMENT VALIDATION
% ============================================================

% Identify an unsatisfied placement requirement.
missing_placement_requirement(N,O,T,R,RequiredType) :-node(N),object_selected_for_placement(O,T,R),type_placement_requirement(T,RequiredType),not node_contains_type(N,RequiredType).

% A placement is rejected if a declared requirement is missing.
object_placement_rejected(N,O,T,R) :-missing_placement_requirement(N,O,T,R,_).

% A placement is also rejected when another object of
% the same type occupies the destination node.
object_placement_rejected(N,O,T,R) :- same_type_placement_conflict(N,R,O,T).

% Reject a NEW placement when this object already has the same role
% at another node. Clicking its existing node remains a no-op.
object_role_placement_conflict(N,O,T,R,ExistingNode) :-
    object_selected_for_placement(O,T,R),
    not type_role_multi_position(T),
    node(N),
    position(ExistingNode,R,O),
    ExistingNode != N,
    not position(N,R,O).

object_placement_rejected(N,O,T,R) :-object_role_placement_conflict(N,O,T,R,_).

% Revalidate a saved rejected attempt independently of the current
% placement selection. Drop the error when its conflict no longer exists.
rejected_role_placement_conflict(O,R,N,ExistingNode) :-
    _clinguin_context(rejected_role_placement,(O,R,N)),
    object(O,T),
    not type_role_multi_position(T),
    node(N),
    position(ExistingNode,R,O),
    ExistingNode != N,
    not position(N,R,O).

%  Determine whether the selected object can be placed.
valid_object_placement(Row,Col,O,T,R) :-node((Row,Col)),object_selected_for_placement(O,T,R),not position((Row,Col),R,O),not object_placement_rejected((Row,Col),O,T,R),not _clinguin_unsat.


% Use the existing notification component after validation.
% notification_event(w,load,error,"Object already exists",@concat("Object ",O," of type ",T," already exists.")) :-object_creation_rejected(O,T,_).
% Read object selection independently of the chosen placement role.
% The sidebar stores the selected object under the key object_selected.
grid_selected_object(O) :-_clinguin_context(object_selected,O),object(O,_).

% Match every placement role and highlight each occupied node once.
grid_selected_node(Row,Col) :-grid_selected_object(O),node((Row,Col)),position((Row,Col),_,O).

% VALID DIRECTED EDGES
directed_edge((R1,C1),(R2,C2)) :-edge((R1,C1),(R2,C2)),node((R1,C1)),node((R2,C2)),(R1,C1) != (R2,C2).

% 2. IDENTIFY EDGE ENDPOINTS
edge_endpoint(A) :- directed_edge(A,_).
edge_endpoint(B) :- directed_edge(_,B).


edge_endpoint(C)  :- hyperedge(C,_,_).
edge_endpoint(C')  :- hyperedge(_,C',_).
edge_endpoint(C'') :- hyperedge(_,_,C'').