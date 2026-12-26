function ResizeApp(app)
if app.Started==1

    
    h=app.UIFigure.Position(4);
    w=app.UIFigure.Position(3);

    app.Label.Position=[w/4,7*h/8,1.5*w/2,h/6];
    app.Label.HorizontalAlignment='center';

    app.Strike1.Position=[w/7,h/2,w/4,h/4];
    app.Strike2.Position=[3*w/7,h/2,w/4,h/4];
    app.Strike3.Position=[5*w/7,h/2,w/4,h/4];

    app.TeamAScore.Position=[.65*w/2,h/12,w/24,h/24];
    app.TeamBScore.Position=[1.35*w/2,h/12,w/24,h/24];
    app.RunningScoreEditField.Position=[1*w/2,0,w/24,h/24];

    app.TeamAScoreEditFieldLabel.Position=[app.TeamAScore.Position(1)-1.05*w/6,h/12,w/6,h/24];
    app.TeamBScoreEditFieldLabel.Position=[app.TeamBScore.Position(1)-1.05*w/6,h/12,w/6,h/24];
    app.RunningScoreEditFieldLabel.Position=[app.RunningScoreEditField.Position(1)-1.05*w/6,0,w/6,h/24];

    app.StartTheGameButton.Position=round([0,7.5*h/8,w/6,h/18]);
    app.StartTheRoundButton.Position=round([0,7*h/8,w/6,h/18]);
    app.FinishRoundButton.Position=round([0,6.5*h/8,w/6,h/18]);
    app.ShowQuestionButton.Position=round([0,6*h/8,w/6,h/18]);

    app.TeamAPlaysButton.Position=round([0,5.5*h/8,w/6,h/18]);
    app.TeamBPlaysButton.Position=round([0,5*h/8,w/6,h/18]);

    app.PlayingTeamEditFieldLabel.Position=app.TeamBPlaysButton.Position-[0,h/24,0,0];
    app.PlayingTeamEditField.Position=app.PlayingTeamEditFieldLabel.Position-[0,h/24,0,0];
    app.PlayingTeamEditFieldLabel.HorizontalAlignment='center';

    app.StealAttemptSwitch.Position=app.PlayingTeamEditField.Position-[-w/24,h/12,0,0];
    app.StealAttemptSwitchLabel.Position=app.StealAttemptSwitch.Position-[0,h/24,0,0]
    app.StealAttemptSwitchLabel.HorizontalAlignment='center';
    
    app.RapidEnter.Position(1:2)=[7*w/8,h/4];
    app.RapidResult.Position(1:2)=[7*w/8,.8*h/4];
    app.RapidScore.Position(1:2)=[7*w/8,.6*h/4];
    
        
    app.ForwardButton.Position=round([w/24,2*h/12,w/12,h/18]);
    app.BackwardButton.Position=round([w/8,2*h/12,w/12,h/18]);

    app.RoundSlider.Position=round([w/24, h/12 ,w/6 ,h/10]);
    app.RoundSliderLabel.Position=round([w/24,app.RoundSlider.Position(2), w/6 ,h/10]);
    app.RoundSliderLabel.HorizontalAlignment='center';

    app.StrikeButton.Position=round([9*w/10,0,w/12,h/18]);

    for i=1:8

        if  app.ExpectedVisible(i)==1
            app.ButtonObjs(i).Visible=1;
            if i<4.5
                app.ButtonObjs(i).Position=round([1.5*w/6,(7-i)*h/8,w/3,h/8]);
            else
                app.ButtonObjs(i).Position=round([4.5*w/7,(11-i)*h/8,w/3,h/8]);
            end
        else
            app.ButtonObjs(i).Visible=0;
        end
    end

    for i=1:8
        if  app.AnswerVisible(i)==1
            app.ButtonObjs(i).FontSize=20;
            app.ButtonObjs(i).Text=[app.CurrentAnswers{i},' - ', app.CurrentValuesStr{i}];
        else
            app.ButtonObjs(i).FontSize=36;
            app.ButtonObjs(i).Text=num2str(i);
        end
    end
end 