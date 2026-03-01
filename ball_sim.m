g = -9.81
pos = [0,10];
vel = [2,0];
dt = .01
cor = 0.85
t= 0:0.01:25
history = zeros(length(t),2)

for i = 1:length(t)
vel(2)= vel(2)+g*dt;
pos = pos + vel*dt;
if pos(2)<0
pos(2)= 0;
vel(2)=-vel(2)*cor;
end
history(i,:) = pos;
plot(history(:,1),history(:,2))
drawnow
end


