-- Pacote genérico para listas em Ada
generic
   type Item_Type is private;
package Qgpbgwqeoc is
   
   -- Tipo representando a lista
   type List_Type is private;
   
   -- Ponteiro para um elemento da lista
   type Node_Ptr is private;
   
   -- Cria uma nova lista vazia
   function Create_List return List_Type;
   
   -- Adiciona um item no início da lista
   procedure Add_First(List : in out List_Type; Item : in Item_Type);
   
   -- Adiciona um item no final da lista
   procedure Add_Last(List : in out List_Type; Item : in Item_Type);
   
   -- Remove o primeiro item da lista
   procedure Remove_First(List : in out List_Type);
   
   -- Remove o último item da lista
   procedure Remove_Last(List : in out List_Type);
   
   -- Retorna o tamanho da lista
   function Length(List : List_Type) return Natural;
   
   -- Verifica se a lista está vazia
   function Is_Empty(List : List_Type) return Boolean;
   
   -- Limpa todos os elementos da lista
   procedure Clear(List : in out List_Type);
   
   -- Iterador para percorrer a lista
   function First(List : List_Type) return Node_Ptr;
   function Last(List : List_Type) return Node_Ptr;
   function Next(Current : Node_Ptr) return Node_Ptr;
   function Previous(Current : Node_Ptr) return Node_Ptr;
   function Get_Item(Current : Node_Ptr) return Item_Type;
   
private
   type Node;
   type Node_Ptr is access Node;
   
   type Node is record
      Data : Item_Type;
      Next : Node_Ptr := null;
      Prev : Node_Ptr := null;
   end record;
   
   type List_Type is record
      Head : Node_Ptr := null;
      Tail : Node_Ptr := null;
      Size : Natural := 0;
   end record;
   
end Qgpbgwqeoc;