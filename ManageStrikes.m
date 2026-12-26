
function ManageStrikes(app)
if app.StrikeCount==1
    app.Strike1.Visible=1;
    pause(5)
    app.Strike1.Visible=0;
    app.Strike2.Visible=0;
    app.Strike3.Visible=0;
    app.IsSteal=0;
elseif app.StrikeCount==2
    app.Strike1.Visible=1;
    app.Strike2.Visible=1;
    pause(5)
    app.Strike1.Visible=0;
    app.Strike2.Visible=0;
    app.Strike3.Visible=0;
    app.IsSteal=0;
elseif app.StrikeCount==3
    app.Strike1.Visible=1;
    app.Strike2.Visible=1;
    app.Strike3.Visible=1;
    pause(5)
    app.Strike1.Visible=0;
    app.Strike2.Visible=0;
    app.Strike3.Visible=0;
    app.IsSteal=1;
end
end
