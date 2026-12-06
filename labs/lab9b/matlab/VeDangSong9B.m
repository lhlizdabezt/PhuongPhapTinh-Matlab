function VeDangSong9B(app)
f = app.TanSo.Value;
if strcmp(app.DonVi.Value, 'kHz')
    f = 1000*f;
end
a = app.BienDo.Value;
tVe = app.ThoiGian.Value;
dang = app.LoaiSong.Value;
[t, y, chiTiet] = DangSong9B(dang, f, a, tVe);
ax = app.TrucSong;
axChiTiet = app.TrucChiTiet;
if chiTiet
    ax.Position = [220 183 670 148];
    cla(ax);
    thoiGian = [0 tVe tVe 0];
    bien = [-a -a a a];
    patch(ax, thoiGian, bien, [0.78 0.87 0.96]);
    xlim(ax, [0 tVe]);
    ylim(ax, 1.15*max(0.1,a)*[-1 1]);
    grid(ax, 'on');
    title(ax, 'Giới hạn biên độ trên toàn khoảng');
    xlabel(ax, 'Thời gian (s)');
    ylabel(ax, 'Biên độ (V)');
    veMau(axChiTiet, t, y, a, 'Tám chu kỳ đầu');
    axChiTiet.Visible = 'on';
else
    cla(axChiTiet);
    axChiTiet.Visible = 'off';
    ax.Position = [220 41 670 290];
    veMau(ax, t, y, a, 'Dạng sóng');
end
app.KetQuaSong.Text = sprintf('%s, f = %.6g Hz, A = %.3g V, t = %.3g s', ...
    dang, f, a, tVe);
end

function veMau(ax, t, y, a, ten)
if isscalar(t)
    plot(ax, t, y, 'o', 'MarkerFaceColor', [0.06 0.32 0.57]);
    xlim(ax, 'auto');
else
    plot(ax, t, y, 'LineWidth', 1.4, 'Color', [0.06 0.32 0.57]);
    xlim(ax, [0 t(end)]);
end
ylim(ax, 1.15*max(0.1,a)*[-1 1]);
grid(ax, 'on');
title(ax, ten);
xlabel(ax, 'Thời gian (s)');
ylabel(ax, 'Biên độ (V)');
end
