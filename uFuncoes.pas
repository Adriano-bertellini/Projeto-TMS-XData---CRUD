unit uFuncoes;

interface

uses Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
   System.Classes, Vcl.Graphics,
   Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls,
   Vcl.Imaging.pngimage, System.ImageList, Vcl.ImgList, Vcl.ComCtrls,
   Vcl.Buttons,
   Data.DB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
   FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
   FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.Grids, Vcl.DBGrids,
   System.Generics.Collections;

type
   TFuncao = class
      class function IsCPF(const S: string): Boolean;
      class function IsCNPJ(const S: string): Boolean;
      class function FormataCPF(const S: string): string;
      class function FormataCNPJ(const S: string): string;
      class function SomenteDigitos(const S: string): string;
   end;

implementation

uses uFormMain;

{ TFuncao }

class function TFuncao.FormataCNPJ(const S: string): string;
var
   CNPJ: string;
begin
   CNPJ := SomenteDigitos(S);

   if Length(CNPJ) = 14 then
      Result := Copy(CNPJ, 1, 2) + '.' + Copy(CNPJ, 3, 3) + '.' +
         Copy(CNPJ, 6, 3) + '/' + Copy(CNPJ, 9, 4) + '-' + Copy(CNPJ, 13, 2)
   else
      Result := S;
end;

class function TFuncao.FormataCPF(const S: string): string;
var
   CPF: string;
begin
   CPF := SomenteDigitos(S);
   if Length(CPF) = 11 then
      Result := Copy(CPF, 1, 3) + '.' + Copy(CPF, 4, 3) + '.' + Copy(CPF, 7, 3)
         + '-' + Copy(CPF, 10, 2)
   else
      Result := S;
end;

class function TFuncao.IsCNPJ(const S: string): Boolean;
const
   Pesos1: array [1 .. 12] of Integer = (5, 4, 3, 2, 9, 8, 7, 6, 5, 4, 3, 2);
   Pesos2: array [1 .. 13] of Integer = (6, 5, 4, 3, 2, 9, 8, 7, 6, 5, 4, 3, 2);
var
   CNPJ: string;
   i, soma, r, d13, d14: Integer;
begin
   CNPJ := SomenteDigitos(S);

   // Tem que ter 14 dígitos
   if Length(CNPJ) <> 14 then
      Exit(False);

   // Rejeita sequências do tipo 00000000000000, 111111..., etc.
   if CNPJ = StringOfChar(CNPJ[1], 14) then
      Exit(False);

   // Calcula 1º dígito verificador (13º)
   soma := 0;
   for i := 1 to 12 do
      soma := soma + (Ord(CNPJ[i]) - Ord('0')) * Pesos1[i];

   r := soma mod 11;
   if r < 2 then
      d13 := 0
   else
      d13 := 11 - r;

   // Calcula 2º dígito verificador (14º)
   soma := 0;
   for i := 1 to 13 do
   begin
      if i <= 12 then
         soma := soma + (Ord(CNPJ[i]) - Ord('0')) * Pesos2[i]
      else
         soma := soma + d13 * Pesos2[i]; // usa o 1º DV
   end;

   r := soma mod 11;
   if r < 2 then
      d14 := 0
   else
      d14 := 11 - r;

   // Compara com os dígitos informados
   Result := (d13 = (Ord(CNPJ[13]) - Ord('0'))) and
      (d14 = (Ord(CNPJ[14]) - Ord('0')));
end;

class function TFuncao.IsCPF(const S: string): Boolean;
var
   CPF: string;
   i, soma, r, d10, d11: Integer;
begin
   CPF := SomenteDigitos(S);

   if Length(CPF) <> 11 then
      Exit(False);
   if CPF = StringOfChar(CPF[1], 11) then
      Exit(False);

   soma := 0;
   for i := 1 to 9 do
      soma := soma + (Ord(CPF[i]) - Ord('0')) * (10 - (i - 1));

   r := 11 - (soma mod 11);
   if r >= 10 then
      d10 := 0
   else
      d10 := r;

   soma := 0;
   for i := 1 to 9 do
      soma := soma + (Ord(CPF[i]) - Ord('0')) * (11 - (i - 1));
   soma := soma + d10 * 2;

   r := 11 - (soma mod 11);
   if r >= 10 then
      d11 := 0
   else
      d11 := r;

   Result := (d10 = (Ord(CPF[10]) - Ord('0'))) and
      (d11 = (Ord(CPF[11]) - Ord('0')));
end;

class function TFuncao.SomenteDigitos(const S: string): string;
var
   c: Char;
begin
   Result := '';
   for c in S do
      if (c >= '0') and (c <= '9') then
         Result := Result + c;
end;

end.
