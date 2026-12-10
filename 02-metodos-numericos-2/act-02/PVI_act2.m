function F= PVI_act2(x,y)
F=zeros(4,1);
F(1)=y(2);
F(2)=2*y(2)-y(1)-2*cos(x);
F(3)=y(4);
F(4)=2*y(4)-y(3);
end