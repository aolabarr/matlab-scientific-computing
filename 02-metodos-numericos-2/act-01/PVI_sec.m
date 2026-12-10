function dy=PVI_sec(x,y)
dy=zeros(2,1);
dy(1)=y(2);
dy(2)=x*y(1)*y(2)-x*cos(x)*y(1)-sin(x);
end