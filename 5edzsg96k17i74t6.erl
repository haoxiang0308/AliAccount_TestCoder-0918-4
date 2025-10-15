%% OTP Application Supervision Tree
%% This file contains the complete structure of an OTP application with supervisor and workers

-module(supervision_tree_example).
-export([start/0, stop/1, demo/0]).

%% Application behavior
start() ->
    io:format("Starting OTP supervision tree...~n"),
    case application:start(my_app) of
        ok ->
            io:format("Application started successfully.~n"),
            {ok, self()};
        {error, Reason} ->
            io:format("Failed to start application: ~p~n", [Reason]),
            {error, Reason}
    end.

stop(_State) ->
    io:format("Stopping OTP supervision tree...~n"),
    application:stop(my_app),
    ok.

%% Demonstration function
demo() ->
    io:format("=== OTP Supervision Tree Demo ===~n"),
    {ok, Pid} = start(),
    
    % Interact with the workers
    Workers = [my_worker1, my_worker2],
    lists:foreach(fun(Worker) ->
        case whereis(Worker) of
            undefined -> 
                io:format("Worker ~p is not running~n", [Worker]);
            WPid ->
                io:format("Worker ~p (PID: ~p) is running~n", [Worker, WPid]),
                
                % Get initial counter value
                Counter1 = gen_server:call(WPid, get_counter),
                io:format("Initial counter for ~p: ~p~n", [Worker, Counter1]),
                
                % Increment counter
                gen_server:cast(WPid, {increment_counter, 5}),
                
                % Get updated counter value
                Counter2 = gen_server:call(WPid, get_counter),
                io:format("Counter after increment for ~p: ~p~n", [Worker, Counter2])
        end
    end, Workers),
    
    stop(Pid),
    io:format("Demo completed.~n").

%% The supervision tree consists of:
%% 
%% Application: my_app_app
%%     |
%%     +-- Supervisor: my_app_sup (one_for_one strategy)
%%         |
%%         +-- Worker: my_worker1 (gen_server)
%%         |
%%         +-- Worker: my_worker2 (gen_server)
%%
%% The supervisor uses a one_for_one restart strategy, meaning if any child process
%% terminates, only that process will be restarted. The intensity is set to 1 with
%% a period of 5 seconds, which means the supervisor will restart a child process
%% at most once every 5 seconds.