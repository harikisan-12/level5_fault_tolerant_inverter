function y = fcn(u)


sine  = u(1);
c1    = u(2);
c2    = u(3);
c3    = u(4);
c4    = u(5);
fault = u(6);

s1=0;s2=0;s3=0;s4=0;s5=0;s6=0;s7=0;s8=0;
r1=0;r2=0;r3=0;r4=0;

switch fault

  
    case 0  % HEALTHY - 5-level ±200V,±100V,0 - WORKING
   
        if (sine >= 0 && sine < 1)
            if (sine >= c1);  s1=1;s4=1;s5=1;  % +Vdc
            else;             s3=1;s5=1;         % 0
            end
        end
        if (sine >= 1 && sine <= 2)
            if (sine >= c2);  s1=1;s2=1;s5=1;  % +2Vdc
            else;             s1=1;s4=1;s5=1;   % +Vdc
            end
        end
        if (sine >= -1 && sine < 0)
            if (sine <= c3);  s3=1;s6=1;s7=1;  % -Vdc
            else;             s3=1;s5=1;         % 0
            end
        end
        if (sine >= -2 && sine < -1)
            if (sine <= c4);  s3=1;s7=1;s8=1;  % -2Vdc
            else;             s3=1;s6=1;s7=1;   % -Vdc
            end
        end

    
    case 1  % OC on S1 -> 5-level, R4 replaces S1
   
        if (sine >= 0 && sine < 1)
            if (sine >= c1);  
                s6=1;s7=1;r4=1;  % +Vdc  
            else;             
                s3=1;s5=1;         % 0
            end
        end
        if (sine >= 1 && sine <= 2)
            if (sine >= c2); 
                r4=1;s5=1;  % +2Vdc 
            else;             
               s6=1;s7=1;r4=1;   % +Vdc
            end
        end
        if (sine >= -1 && sine < 0)
            if (sine <= c3);  
                s3=1;s6=1;s7=1;  % -Vdc  
            else;             
                s3=1;s5=1;         % 0
            end
        end
        if (sine >= -2 && sine < -1)
            if (sine <= c4);  
                s3=1;s7=1;s8=1;  % -2Vdc 
            else;             
                s3=1;s6=1;s7=1;   % -Vdc
            end
        end

   
    case 2  % OC on S4 & S6 -> 3-level ±200V and 0 only
        sine_n = sine / 2;
        if (sine_n > c1)
            s1=1;s2=1;s5=1;    % +2Vdc
        elseif (sine_n < c3)
            s3=1;s7=1;s8=1;    % -2Vdc
        else
            s3=1;s5=1;          % 0
        end

   
    case 3  % OC on S2,S4,S8 -> 5-level, R1+R4 active
        if (sine >= 0 && sine < 1)
            if (sine >= c1);  
                s6=1;s7=1;r4=1;  % +Vdc  
            else;             
                s3=1;s5=1;         % 0
            end
        end
        if (sine >= 1 && sine <= 2)
            if (sine >= c2);  
                s5=1;r4=1;  % +2Vdc 
            else;             
                s6=1;s7=1;r4=1;;   % +Vdc
            end
        end
        if (sine >= -1 && sine < 0)
            if (sine <= c3);  
                s3=1;s6=1;s7=1;  % -Vdc  
            else;             
                s3=1;s5=1;         % 0
            end
        end
        if (sine >= -2 && sine < -1)
            if (sine <= c4);  
                s3=1;s7=1;r1=1;  % -2Vdc 
            else;             
                s3=1;s6=1;s7=1;   % -Vdc
            end
        end

    
    case 4  % OC on S1,S4,S6,S8 -> 3-level ±200V and 0 only
        sine_n = sine / 2;
        if (sine_n > c1)
            s5=1;r4=1;    % +2Vdc 
        elseif (sine_n < c3)
            s3=1;r1=1;    % -2Vdc 
        else
            s3=1;s5=1;          % 0
        end

    
    case 5  % SC on diode Sd7 -> 5-level, 
   
        if (sine >= 0 && sine < 1)
            if (sine >= c1);  s1=1;s4=1;s5=1;  % +Vdc  
            else;             s3=1;s5=1;         % 0
            end
        end
        if (sine >= 1 && sine <= 2)
            if (sine >= c2);  
                s5=1;r4=1;  % +2Vdc 
            else;             
                s1=1;s4=1;s5=1;   % +Vdc
            end
        end
        if (sine >= -1 && sine < 0)
            if (sine <= c3);  
                s1=1;s4=1;r1=1;  % -Vdc  
            else;             
                s3=1;s5=1;         % 0
            end
        end
        if (sine >= -2 && sine < -1)
            if (sine <= c4);  
                s3=1;r1=1;  % -2Vdc 
            else;             
                s1=1;s4=1;r1=1;   % -Vdc
            end
        end

    
    case 6  % SC on S6 -> 5-level, 
   
        if (sine >= 0 && sine < 1)
            if (sine >= c1);  
                s1=1;s4=1;s5=1;  % +Vdc
            else;             
                s3=1;s5=1;         % 0
            end
        end
        if (sine >= 1 && sine <= 2)
            if (sine >= c2);  
                s1=1;s2=1;s5=1;  % +2Vdc
            else;             
                s1=1;s4=1;s5=1;   % +Vdc
            end
        end
        if (sine >= -1 && sine < 0)
            if (sine <= c3);  
                s1=1;s4=1;r1=1;  % -Vdc  
            else;             
                s3=1;s5=1;         % 0
            end
        end
        if (sine >= -2 && sine < -1)
            if (sine <= c4);  
                s3=1;r1=1;  % -2Vdc (R1 replaces S8)
            else;            
                s1=1;s4=1;r1=1;  % -Vdc
            end
        end

    
    case 7  % SC on S1,S2 -> 5-level, R3+R4 active
    
        sine_n = sine / 2;
        if (sine_n > c1)
            r2=1;r4=1;    % +2Vdc 
        elseif (sine_n < c3)
            s3=1;r1=1;    % -2Vdc 
        else
            s3=1;r2=1;          % 0
        end


   
    case 8  % SC on diode S2,S3,^ -> 5-level, R1 active

        if (sine >= 0 && sine < 1)
            if (sine >= c1);  
                s1=1;s4=1;s5=1;  % +Vdc  
            else;             
                s5=1;r3=1;         % 0    
            end
        end
        if (sine >= 1 && sine <= 2)
            if (sine >= c2);  
                s5=1;r4=1;  % +2Vdc 
            else;             
                s1=1;s4=1;s5=1;   % +Vdc
            end
        end
        if (sine >= -1 && sine < 0)
            if (sine <= c3);  
                s1=1;s4=1;r1=1;  % -Vdc  
            else;            
                s5=1;r3=1;         % 0     
            end
        end
        if (sine >= -2 && sine < -1)
            if (sine <= c4);  
                r1=1;r3=1;  % -2Vdc 
            else;             
                s1=1;s4=1;r1=1;   % -Vdc
            end
        end

    otherwise
        % Fail safe - all switches off
end

y=[s1;s2;s3;s4;s5;s6;s7;s8;r1;r2;r3;r4];