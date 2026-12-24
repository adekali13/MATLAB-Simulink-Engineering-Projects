
% Charger le fichier image
image_originale = imread('pout.tif');

% Afficher l'image originale
figure;
subplot(3, 3, 1);
imshow(image_originale);
title('Image originale');

% 1. Calculer l'histogramme non normalisé h(i)
histogramme_non_normalise = zeros(1, 256);
[N, M] = size(image_originale);

for i = 1:N
    for j = 1:M
        intensite = image_originale(i, j) + 1; % Index commence à 1
        histogramme_non_normalise(intensite) = histogramme_non_normalise(intensite) + 1;
    end
end

% 2. Calculer l'histogramme cumulé normalisé C(i)
histogramme_cumule_normalise = cumsum(histogramme_non_normalise) / (N * M);

% 3. Appliquer l'égalisation d'histogramme
image_egale = zeros(N, M);

for i = 1:N
    for j = 1:M
        intensite = image_originale(i, j) + 1; % Index commence à 1
        image_egale(i, j) = round(255 * histogramme_cumule_normalise(intensite));
    end
end

% Afficher l'image après égalisation (en utilisant les boucles)
subplot(3, 3, 2);
imshow(uint8(image_egale));
title('Image après égalisation (boucles)');

% Afficher l'histogramme de l'image originale
subplot(3, 3, 4);
bar(histogramme_non_normalise);
title('Histogramme non normalisé');

% Afficher l'histogramme cumulé normalisé
subplot(3, 3, 5);
bar(histogramme_cumule_normalise);
title('Histogramme cumulé normalisé');

% 4. Appliquer l'égalisation d'histogramme avec la fonction histeq
image_egale_matlab = histeq(image_originale);

% Afficher l'image après égalisation (fonction histeq)
subplot(3, 3, 3);
imshow(image_egale_matlab);
title('Image après égalisation (histeq)');

% Afficher l'histogramme de l'image après égalisation (fonction histeq)
subplot(3, 3, 6);
imhist(image_egale_matlab);
title('Histogramme après égalisation (histeq)');
% 
% % Comparer les histogrammes obtenus avec les deux méthodes
% subplot(3, 3, [7, 9]);
% bar(histogramme_non_normalise, 'FaceColor', 'blue', 'EdgeColor', 'blue', 'BarWidth', 0.5);
% hold on;
% bar(histogramme_cumule_normalise * (N * M), 'FaceColor', 'green', 'EdgeColor', 'green', 'BarWidth', 0.5);
% legend('Histogramme non normalisé', 'Histogramme cumulé normalisé');
% title('Comparaison des histogrammes');
% 
% hold off;