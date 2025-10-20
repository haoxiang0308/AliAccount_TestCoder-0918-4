%% This module represents a complete OTP application supervision tree
%% It includes the application callback module, supervisor, and a sample worker

-module(otp_supervisor_tree_12345).
-export([start_app/0, stop_app/0]).

%% Function to start the entire application
start_app() ->
    application:start(simple_app).

%% Function to stop the application
stop_app() ->
    application:stop(simple_app).

%% The supervision tree consists of:
%%
%% Application (simple_app)
%%   |
%%   +-- Supervisor (simple_app_sup)
%%         |
%%         +-- Worker (example_worker)
%%
%% The supervisor uses a one_for_one restart strategy, meaning if any child
%% process dies, only that process will be restarted. The intensity is 5
%% (number of restarts allowed) and the period is 10 seconds.