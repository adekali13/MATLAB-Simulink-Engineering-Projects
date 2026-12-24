function output = process_grayscale(img)
%PROCESS_GRAYSCALE 8-bit contrast stretch, CDF histogram equalization, inversion.
% Refactored from the archived image processing exercises.
assert(isa(img,'uint8') && ismatrix(img) && ~isempty(img), ...
    'Expected a non-empty uint8 grayscale image.');
x = double(img); lo=min(x(:)); hi=max(x(:));
h = accumarray(x(:)+1,1,[256 1]);
cdf = cumsum(h)/numel(img);
if hi > lo
    stretch = uint8(round(255*(x-lo)/(hi-lo)));
else
    stretch = img;
end
% Follow the original CDF mapping (without subtracting the first nonzero CDF).
lut = uint8(round(255*cdf));
eq = reshape(lut(x(:)+1),size(img));
output=struct('stretch',stretch,'equalized',eq,'inverse',uint8(255)-img, ...
    'histogram',h,'cdf',cdf);
end
