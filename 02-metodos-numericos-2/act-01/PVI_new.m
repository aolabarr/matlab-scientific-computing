function dy=PVI_new(x,y)
dy=zeros(4,1);
dy(1)=y(2);
dy(2)=x*y(1)*y(2)-x*cos(x)*y(1)-sin(x);
dy(3)=y(4);
dy(4)=(x*y(2)-x*cos(x))*y(3)+x*y(1)*y(4);
end