%% This module represents an OTP supervision tree
%% The supervision tree consists of:
%% 1. An application (simple_app)
%% 2. A supervisor (simple_sup) 
%% 3. A worker process (simple_worker)

-module(otp_supervision_tree).
-export([start/0, stop/1]).

%% Start the supervision tree
start() ->
    % Start the application which starts the supervisor
    simple_app:start(normal, []).

%% Stop the supervision tree
stop(_State) ->
    % Stop the application which stops all child processes
    application:stop(simple_app).

%% Example usage:
%% 1> c(simple_app), c(simple_sup), c(simple_worker), c(otp_supervision_tree).
%% 2> otp_supervision_tree:start().
%% 3> otp_supervision_tree:stop([]).