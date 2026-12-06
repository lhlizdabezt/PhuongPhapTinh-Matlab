function VeDoThi(X,Y,kieu,nhan,ten,tenX,tenY)
if nargin < 6, tenX = 'x'; end
if nargin < 7, tenY = 'y'; end
fig = figure('Visible','off','Color','w');
hold on;
for k = 1:numel(X)
    plot(X{k},Y{k},kieu{k},'LineWidth',1.5);
end
grid on; box on;
xlabel(tenX,'Color','k'); ylabel(tenY,'Color','k');
legend(nhan,'Location','best','Color','w','TextColor','k',...
    'FontName','Times New Roman','FontSize',13);
set(gca,'Color','w','XColor','k','YColor','k');
set(gca,'FontName','Times New Roman','FontSize',13);
set(fig,'Position',[100 100 1100 560]);
exportgraphics(fig,ten,'Resolution',200);
close(fig);
end
