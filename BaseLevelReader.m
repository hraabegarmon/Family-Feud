%% Base Reader
FileName='FF Key.xlsx';
Table=readtable(FileName);

for i=1:height(Table)
    disp("Round is " + num2str(i))
    disp("We Survied 100 People" + Table.Title{i})
    disp("Top "+Table.AnswerCount + " Are one the board")
    A=strsplit(Table.Answers{i},',');
    B=strsplit(Table.Value{i},',');
    for j=1:length(A)
        disp("Answer 1 is " + A{j} + " with " + B{j} + " People responding")
    end 
end 