clear all
clc
X=imread('pout.tif');
figure(1);
imshow(X)
[M,N]=size(X);
x=max(max(X));
y=min(min(X));
for i=1:M;
    for j=1:N; 
B(i,j)=(255/(x-y)).*(X(i,j)-y);
    end
end
figure(2)=imshow(B,[0 , 255]);
figure(2);
subplot(3,2,1);
imshow(X);
subplot(3,2,2);
imhist(X)
subplot(3,2,3);
imshow(B);
subplot(3,2,4);
imhist(B)

% R=uint8(zeros(size(X)));
% R(:,:,1)=X(:,:,1);
% subplot(3,2,1)
% imshow(R);
% 
% imhist(R(:,:,1));
% V=uint8(zeros(size(B)));
% V(:,:,1)=B(:,:,1);
% subplot(3,2,3)
% imshow(V);
% subplot(3,2,4);
% imhist(V(:,:,1));
Z=imadjust(X);
subplot(3,2,5)
imshow(Z)
subplot(3,2,6)
imhist(Z(:,:,1))



