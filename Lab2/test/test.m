
clc; clear;

arr = containers.Map('KeyType', 'int32', 'ValueType', 'double');

 arr(-1) = 10;
 arr(0) = 20;
 arr(1) = 30;

disp(arr(-1));  % Output: 10
