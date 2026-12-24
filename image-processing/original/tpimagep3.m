
% Charger l'image en niveau de gris 'pout.tif'
image_originale = imread('pout.tif');

% Inversion dynamique des niveaux de gris
image_inverse = 255 - image_originale;

% Visualiser dans la même figure l'image résultante ainsi que son histogramme
figure;

% Afficher l'image originale
subplot(2, 3, 1);
imshow(image_originale);
title('Image originale');

% Afficher l'histogramme de l'image originale
subplot(2, 3, 4);
imhist(image_originale);
title('Histogramme original');

% Afficher l'image inversée
subplot(2, 3, 2);
imshow(image_inverse);
title('Image inversée');

% Afficher l'histogramme de l'image inversée
subplot(2, 3, 5);
imhist(image_inverse);
title('Histogramme inversé');

% Appliquer la commande C-imcomplement(A) à l'image A
image_complement = imcomplement(image_originale);

% Commenter l'effet de cette commande
subplot(2, 3, 3);
imshow(image_complement);
title('Image complement');

% Afficher l'histogramme de l'image complémentée
subplot(2, 3, 6);
imhist(image_complement);
title('Histogramme complement');

% Afficher toutes les figures
sgtitle('Inversion dynamique et complément');

% 4.3. Visualiser dans la même figure l'image originale, les deux images obtenues après égalisation ainsi que les histogrammes correspondants.

% Appliquer l'égalisation d'histogramme à l'image originale
image_egale_matlab = histeq(image_originale);

% Appliquer l'égalisation d'histogramme à l'image complémentée
image_egale_complement = histeq(image_complement);

% % Afficher l'image après égalisation (fonction histeq)
% figure;
% 
% % Afficher l'image originale
% subplot(2, 3, 1);
% imshow(image_originale);
% title('Image originale');
% 
% % Afficher l'histogramme de l'image originale
% subplot(2, 3, 4);
% imhist(image_originale);
% title('Histogramme original');
% 
% % Afficher l'image après égalisation (fonction histeq)
% subplot(2, 3, 2);
% imshow(image_egale_matlab);
% title('Image après égalisation (histeq)');
% 
% % Afficher l'histogramme de l'image après égalisation (fonction histeq)
% subplot(2, 3, 5);
% imhist(image_egale_matlab);
% title('Histogramme après égalisation (histeq)');
% 
% % Afficher l'image complémentée
% subplot(2, 3, 3);
% imshow(image_complement);
% title('Image complémentée');
% 
% % Afficher l'histogramme de l'image complémentée
% subplot(2, 3, 6);
% imhist(image_complement);
% title('Histogramme complément');
% 
% % Afficher toutes les figures
%  sgtitle('Égalisation d\'histogramme et complément');