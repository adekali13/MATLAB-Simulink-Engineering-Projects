function result = demo_image_processing(showPlots)
%DEMO_IMAGE_PROCESSING Self-contained image example, no external image required.
% Synthetic low-contrast grayscale pattern for reproducible validation.
if nargin < 1, showPlots = true; end
[X,Y]=meshgrid(linspace(-1,1,256),linspace(-1,1,192));
img=uint8(round(112+22*X+15*sin(6*Y)+13*(X.^2+Y.^2 < 0.28) ...
    -10*(abs(X+0.48)<0.17 & abs(Y-0.48)<0.20)));
result = process_grayscale(img);
result.original = img;
if showPlots
    figure('Name','Digital image processing');
    inputs={img,result.stretch,result.equalized,result.inverse};
    names={'Input','Contrast stretch','CDF equalization','Inversion'};
    for k=1:4
        subplot(2,4,k);
        imagesc(inputs{k},[0 255]); axis image off; colormap gray;
        title(names{k});
        subplot(2,4,k+4);
        h=accumarray(double(inputs{k}(:))+1,1,[256 1]);
        bar(0:255,h,1); xlim([0 255]); xlabel('Intensity'); grid on;
    end
end
end
