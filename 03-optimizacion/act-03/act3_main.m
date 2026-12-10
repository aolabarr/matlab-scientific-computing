%% MASTER MATEMÁTICA COMPUTACIONAL
% ASIGNATUTA: OPTIMIZACIÓN
% Actividad 3: PROBLEMA DEL AGENTE VIAJERO
% ALGORITMO DE FUERZA BRUTA vs HELD-KARP
% Held-Karp: función de File Exchange (E. Kivelevitch, 2011), ver más abajo
clear; close; clc;

%% CONDICIONES DE EJECUCION

% FILTRO de CRIVADO de soluciones factibles.
%%% FILTER = 0 -> Se trabaja con todas las permutaciones
%%% FILTER = 1 -> Se trabaja solo con las soluciones factibles
FILTER = 0;

% MATRIZ EXTENDIDA de 11 x 11
%%% EXTEND = 0 -> Se trabaja con la matriz del enunciado de 8 x 8
%%% EXTEND = 1 -> Se trabaja con una matriz extendida de 11 x 11
EXTEND = 0;

% Nº de EJECUCIONES
numruns = 10;

%% DEFINICIÓN DE MATRIZ DE ADYACENCIA
tic;

% Matriz de adyacencia ponderada completa
Ac = [0   3   3   4   Inf   4   Inf   1;
      3   0   2  Inf   3    6   Inf   2;
      3   2   0   1    2   Inf   3   Inf;
      4  Inf  1   0    6   Inf  Inf  Inf;
     Inf  3   2   6    0    2    4    5;
      4   6  Inf Inf   2    0   Inf  Inf;
     Inf Inf  3  Inf   4   Inf  0     3;
      1   2  Inf Inf   5   Inf  3     0];

% MATRIZ EXTENDIDA de adyacencia ponderada completa 11 x 11
Ac2 = [0   3   3   4   Inf   4   Inf   1   0 0 0;
       3   0   2  Inf   3    6   Inf   2   0 0 0;
       3   2   0   1    2   Inf   3   Inf  0 0 0;
       4  Inf  1   0    6   Inf  Inf  Inf  0 0 0;
      Inf  3   2   6    0    2    4    5   0 0 0;
       4   6  Inf Inf   2    0   Inf  Inf  0 0 0;
      Inf Inf  3  Inf   4   Inf   0    3   0 0 0;
       1   2  Inf Inf   5   Inf   3    0   0 0 0;
       0   0   0   0    0    0    0    0   0 0 0;
       0   0   0   0    0    0    0    0   0 0 0;
       0   0   0   0    0    0    0    0   0 0 0];

% Matriz de adyacencia
% (Se utilizan zeros en vez de Inf para comando graph)
A = [0 3 3 4 0 4 0 1;
     3 0 2 0 3 6 0 2;
     3 2 0 1 2 0 3 0;
     4 0 1 0 6 0 0 0;
     0 3 2 6 0 2 4 5;
     4 6 0 0 2 0 0 0;
     0 0 3 0 4 0 0 3;
     1 2 0 0 5 0 3 0];

% Elección entre matriz de actividad o la extendida
if EXTEND == 1
    Ac = Ac2;
end

% Crivado SI/NO de las soluciones factibles
if FILTER == 1
    Fact = Sol_Factibles(Ac);
elseif FILTER == 0
    Fact = Sol_All(length(Ac));
end

%% APLICACIÓN DE LOS ALGORITMOS FUERZA BRUTA / HELD-KARP
time_FB = zeros(numruns,1);
time_HK2 = zeros(numruns,1);
for i=1:numruns
    tic
    [d_index, optim_FB, sol_FB, distances] = fuerza_bruta(Ac,Fact);
    time_FB(i) = toc;
end
for i=1:numruns
    tic;
    cities = repmat((1:length(Ac))',1,2);   % solo se usa su tamaño
    [sol_HK2,optim_HK2] = held_karp_v2(cities, Ac);
    time_HK2(i) = toc;
end
t_mean_FB = mean(time_FB)*1000;
t_std_FB = std(time_FB)*1000;
t_mean_HK2 = mean(time_HK2)*1000;
t_std_HK2 = std(time_HK2)*1000;

%% RESULTADOS
% Histograma de las distancias
figure
histogram(distances)
ylim([0 10])
xlabel("Distancias")
ylabel("nº de circuitos")
title("Distancias de circuitos hamiltonianos")
grid on

% Escritura de la solución
fprintf('FUERZA BRUTA\n');
for i=1:length(sol_FB(:,1))
    fprintf('Solucion %d: ',i);
    fprintf('%d ', sol_FB(i,:)');
    fprintf('\n');
end
fprintf('Distancia min: %d\n', optim_FB);
if FILTER == 1
    fprintf('Tiempo (solo factibles)\n');
else
    fprintf('Tiempo (todos)\n');
end
fprintf('\tmean: %.0f\n', t_mean_FB);
fprintf('\tsigma: %.0f\n', t_std_FB);
fprintf('\nHELD-KARP (File Exchange)\nSolucion: ');
fprintf('%d ', sol_HK2');
fprintf('\nDistancia min: %d\n', optim_HK2);
fprintf('Tiempo\n');
fprintf('\tmean: %.0f\n', t_mean_HK2);
fprintf('\tsigma: %.0f\n', t_std_HK2);
fprintf('\nnº de ejecuciones: %d\n', numruns);

% DIBUJO DEL GRAFO
rng(42); % Fijar la semilla para reproducibilidad
G = graph(A, 'upper', 'omitselfloops');
% Layouts: force, circle, 'tree', 'layered', 'random', 'subspace'
figure
h = plot(G, 'Layout', 'circle');
% Ajustes del grafo
h.EdgeLabel = G.Edges.Weight;
h.MarkerSize = 8;  
h.NodeFontSize = 10;
h.NodeFontWeight = 'bold';
title("GRAFO ponderado")
xd = h.XData; yd = h.YData;
h.XData = xd + [0 0 0 0 0 -0.1 0 0];
h.YData = yd + [0 0 0 0 0  0.2 0 0];

%% ANALISIS de COMPLEJIDAD
comp_FB = @(x) factorial(x);
comp_HK = @(x) x.^2.*2.^x;

x_min = 3;
x_max = 8;
vector_x = x_min:1:x_max;

figure
hold on
plot(vector_x, comp_FB(vector_x),DisplayName="Fuerza Bruta")
plot(vector_x, comp_HK(vector_x),DisplayName="Held-Karp")
xlabel("n")
ylabel("ejecuciones elementales")
title("Orden de complejidad")
legend()
grid on

%% Crivado de Soluciones factibles
function Fact = Sol_Factibles(A)
    % Todas las permutaciones de 2 a n iniciando y terminando en 1
    P = perms(2:length(A));
    first = ones(length(P),1);
    P = [first P first];
    k = 1;
    [P_row, P_col] = size(P);
    for i = 1:P_row
        save = 1;
        for j=1:(P_col - 2)
            if A(P(i,j),P(i,j+1)) == Inf
                save = 0;
            end
            if P(i,P_col-1) == 5 || P(i,P_col-1) == 7
                save = 0;
            end
        end
        if save == 1
            Fact(k,:) = P(i,:);
            k = k + 1;
        end
    end
end
%% Todas las combinaciones sin filtrar
function Fact = Sol_All(N)
% Todas las permutaciones de 2 a n iniciando y terminando en 1
P = perms(2:N);
first = ones(length(P),1);
Fact = [first P first];
end

%% Algoritmo de Fuerza Bruta
function [index, min, sol, costs] = fuerza_bruta(M,Sol_fact)
    [Sf_row, Sf_col] = size(Sol_fact);
    min = 1000;
    k = 1;
    costs = zeros(Sf_row,1);
    for i = 1:Sf_row
        d = 0;
        for j = 1:Sf_col - 1
            d = d + M(Sol_fact(i,j),Sol_fact(i,j+1));
        end
        costs(i,1) = d;
        if d < min
            min = d;
        end
    end
    len = sum(costs == min);
    index = zeros(len, 1);
    sol = zeros(len, length(Sol_fact(1,:)));
    for i = 1:length(costs)
        if costs(i) == min
            index(k) = i;
            sol(k,:) = Sol_fact(i,:);
            k = k + 1;
        end

    end
end

%% ALGORITMO DE HELD-KARP (MATHWORKS FILE EXCHANGE)
% Código de terceros (se ha cambiado el nombre de la función).
% Elad Kivelevitch (2011). Dynamic Programming solution to the TSP.
% https://www.mathworks.com/matlabcentral/fileexchange/31454-dynamic-programming-solution-to-the-tsp
%=======Traveling Salesman Problem Dynamic Programming Function ===========
%= This function solves the Traveling Salesman Problem (TSP) using Dynamic=
%= programming (DP).                                                      =
%= The function is based on the paper by Held and Karp from 1962. The DP  =
%= is guaranteed to provide the accurate (optimal) result to the TSP, but =
%= the time complexity of this algorithm is O(2^n n^2), which limits the  =
%= the use of this algorithm to 15 cities or less.                        =
%= NOTE: For reasonable runtime, please do not try to calculate a tour of =
%        more than 13 cities. DP is not for large sets of cities.         =
%= Inputs:                                                                =
%       Cities: an n-by-2 (or n-by-3) matrix of city locations. If this   =
%               input is not given, a set of 10 cities will be randomly   =
%               generated.                                                =
%       Dmatrix: This is an n-by-n matrix of the distances between the    =
%               cities. If not given, this matrix will be calculated at   =
%               initialization.                                           =
%= Outputs:                                                               =
%       OptimalTour: a vector with indices of the cities, according to the=
%               the optimal order of cities to visit. It is a closed tour =
%               that will return to city 1, which is assumed to be the    =
%               salesman's origin (depot).                                =
%=      mincost: the total length of the optimal route.                   =
%= Developed by: Elad Kivelevitch                                         =
%= Version: 1.0                                                           =
%= Date: 15 May 2011                                                      =
%==========================================================================

function [OptimalTour,mincost]=held_karp_v2(cities, Dmatrix)

    % Initialization Process
    if nargin==0
        cities=random('unif',0,100,10,2);
    end
    [NumOfCities,~]=size(cities);
    Primes=primes(NumOfCities*10);
    if nargin<2 %No Dmatrix used    
        D=diag(inf*ones(1,NumOfCities)); %Assign an inifinite cost to traveling from a city to itself
        for i=1:NumOfCities %Assign the distances between pairs of cities
            for j=i+1:NumOfCities
                D(i,j)=norm(cities(i,:)-cities(j,:));
                D(j,i)=D(i,j);
            end
        end
    else
        D=Dmatrix;
    end
    NumOfDataSets=1;
    for i=2:NumOfCities
        NumOfDataSets=NumOfDataSets+nchoosek(NumOfCities,i);
    end
    Data(NumOfDataSets).S=[];
    Data(NumOfDataSets).l=0;
    Data(NumOfDataSets).cost=inf;
    Data(NumOfDataSets).pre=[];
    Data(NumOfDataSets).m=[];
    LookUpTable(NumOfDataSets)=0;
    %Define a data structure that holds the following pieces of data we need
    %for later. This data structure uses the same notation used in the paper 
    %by Held and Karp (1962):
    % S - the set of cities in the tour.
    % l - the last city visited in the set S. 
    % cost - the cost of a tour, which includes all city in S and ends at l.
    %In addition, the following data items are used in the dataset for reducing
    %runtime:
    % Pre - the index of predecessor dataset, i.e. the one with Spre=S-{l}
    % m - the city in S-{l} that yielded the lowest cost C(Spre,m)+D(m,l).
    % This index will facilitate the generation of the optimal tour without
    % further calculations.
    Data(1).S = 1;
    Data(1).l = 1;
    Data(1).cost = 0;
    Data(1).Pre = [];
    Data(1).m = [];
    for s=2:NumOfCities
        Data(s).S=[Data(1).S,s];
        Data(s).l=s;
        Data(s).cost=D(s,1);
        Data(s).Pre=1;
        Data(s).m=1;
        LUT=calcLUT(Data(s).S,s,Primes);
        LookUpTable(s)=LUT;
    end
    IndexStartPrevStep=2; %index into Data that marks the beginning of the previous step
    IndexLastStep=NumOfCities; %index into Data that marks the end of the previous step
    CurrentData=IndexLastStep; %index into Data that marks the current dataset
    %This is the main Dynamic Programming loop
    for s=3:NumOfCities
        %generate possible sets with s-1 cities out of the possible N-1 cities
        %(not including city 1)
        TempSets=nchoosek(2:NumOfCities,s-1);
        NumOfSets=size(TempSets);
        for j=1:NumOfSets(1) %iterate through all the sets
            for k=1:NumOfSets(2) %iterate through all the elements in each set
                SminuskSet=[1,TempSets(j,1:k-1),TempSets(j,k+1:NumOfSets(2))]; %this is the set S-{k}               
                candidatecost(2:length(SminuskSet))=inf;
                indices=[];
                for mm=2:length(SminuskSet) %choose a city in S-{k} that will be last
                    LUV=calcLUT(SminuskSet,SminuskSet(mm),Primes);
                    index=find(LUV==LookUpTable(IndexStartPrevStep:IndexLastStep));  
                    index=index+IndexStartPrevStep-1;
                    if index==0
                        candidatecost(mm)=inf;                    
                    else
                        candidatecost(mm)=Data(index).cost+D(SminuskSet(mm),TempSets(j,k));
                        indices(mm)=index;
                    end                
                end
                [mincost,indexcost]=min(candidatecost(2:end));
                CurrentData=CurrentData+1;
                Data(CurrentData).S=[1,TempSets(j,:)];
                Data(CurrentData).l=TempSets(j,k);
                Data(CurrentData).cost=mincost;
                Data(CurrentData).Pre=indices(indexcost+1);
                Data(CurrentData).m=SminuskSet(indexcost+1);
                LookUpTable(CurrentData)=calcLUT(Data(CurrentData).S,TempSets(j,k),Primes);
            end
        end
        IndexStartPrevStep=IndexLastStep+1;
        IndexLastStep=CurrentData;    
    end
    mm=0;
    %Now add the distance back from the last city to city 1
    for i=IndexStartPrevStep:IndexLastStep
        mm=mm+1;
        candidatecost(mm)=Data(i).cost+D(Data(i).l,1);
    end
    %Find the one that minimizes the total distance
    [mincost,indexcost]=min(candidatecost);
    Temp=Data(IndexStartPrevStep+indexcost-1);
    %Generate the optimal tour by traversing back from the last city to its
    %predecessors
    OptimalTour=1;
    while ~isempty(Temp.Pre)
        OptimalTour=[OptimalTour,Temp.l];
        Temp=Data(Temp.Pre);
    end
    OptimalTour=[OptimalTour,1];

end
%% FUNCION AUXILIAR DE HELD-KARP (MATHWORKS)
function LUT=calcLUT(vec,last,Primes)
    j=length(vec);
    LUT=Primes(last);
    for i=2:j
        LUT=LUT*Primes(vec(i));
    end
end