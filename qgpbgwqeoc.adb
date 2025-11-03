-- Corpo do pacote genérico para listas em Ada
with Ada.Unchecked_Deallocation;

package body Qgpbgwqeoc is
   
   function Create_List return List_Type is
      New_List : List_Type;
   begin
      return New_List;
   end Create_List;
   
   procedure Add_First(List : in out List_Type; Item : in Item_Type) is
      New_Node : Node_Ptr := new Node'(Data => Item, Next => List.Head, Prev => null);
   begin
      if List.Head /= null then
         List.Head.Prev := New_Node;
      else
         List.Tail := New_Node;
      end if;
      List.Head := New_Node;
      List.Size := List.Size + 1;
   end Add_First;
   
   procedure Add_Last(List : in out List_Type; Item : in Item_Type) is
      New_Node : Node_Ptr := new Node'(Data => Item, Next => null, Prev => List.Tail);
   begin
      if List.Tail /= null then
         List.Tail.Next := New_Node;
      else
         List.Head := New_Node;
      end if;
      List.Tail := New_Node;
      List.Size := List.Size + 1;
   end Add_Last;
   
   procedure Remove_First(List : in out List_Type) is
      Old_Node : Node_Ptr;
   begin
      if List.Head /= null then
         Old_Node := List.Head;
         List.Head := List.Head.Next;
         if List.Head /= null then
            List.Head.Prev := null;
         else
            List.Tail := null; -- Lista ficou vazia
         end if;
         List.Size := List.Size - 1;
         Ada.Unchecked_Deallocation(Old_Node, Free);
      end if;
   end Remove_First;
   
   procedure Remove_Last(List : in out List_Type) is
      Old_Node : Node_Ptr;
   begin
      if List.Tail /= null then
         Old_Node := List.Tail;
         List.Tail := List.Tail.Prev;
         if List.Tail /= null then
            List.Tail.Next := null;
         else
            List.Head := null; -- Lista ficou vazia
         end if;
         List.Size := List.Size - 1;
         Ada.Unchecked_Deallocation(Old_Node, Free);
      end if;
   end Remove_Last;
   
   function Length(List : List_Type) return Natural is
   begin
      return List.Size;
   end Length;
   
   function Is_Empty(List : List_Type) return Boolean is
   begin
      return List.Size = 0;
   end Is_Empty;
   
   procedure Clear(List : in out List_Type) is
      Current : Node_Ptr;
      Next_Node : Node_Ptr;
   begin
      Current := List.Head;
      while Current /= null loop
         Next_Node := Current.Next;
         Ada.Unchecked_Deallocation(Current, Free);
         Current := Next_Node;
      end loop;
      List.Head := null;
      List.Tail := null;
      List.Size := 0;
   end Clear;
   
   function First(List : List_Type) return Node_Ptr is
   begin
      return List.Head;
   end First;
   
   function Last(List : List_Type) return Node_Ptr is
   begin
      return List.Tail;
   end Last;
   
   function Next(Current : Node_Ptr) return Node_Ptr is
   begin
      return Current.Next;
   end Next;
   
   function Previous(Current : Node_Ptr) return Node_Ptr is
   begin
      return Current.Prev;
   end Previous;
   
   function Get_Item(Current : Node_Ptr) return Item_Type is
   begin
      return Current.Data;
   end Get_Item;
   
   procedure Free is new Ada.Unchecked_Deallocation(Node, Node_Ptr);
   
end Qgpbgwqeoc;