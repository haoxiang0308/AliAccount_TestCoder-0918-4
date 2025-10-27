%% OTP Application Supervisor Tree
%% 
%% This file describes the supervisor tree for the OTP application.
%% The application consists of:
%%
%% Application: my_app
%%   |
%%   +-- Supervisor: my_supervisor (one_for_one strategy)
%%        |
%%        +-- Worker: simple_worker (gen_server)
%%
%% The supervisor uses a one_for_one restart strategy with max_restarts=5 and max_time=10.
%% If the simple_worker process crashes, the supervisor will restart only that process.
%%
%% Startup sequence:
%% 1. Application controller calls my_app:start/2
%% 2. my_app:start/2 calls my_supervisor:start_link([])
%% 3. my_supervisor:init/1 defines the child specification for simple_worker
%% 4. Supervisor starts the simple_worker process

-module(otp_app_supervisor_tree_12345).

%% This module is just a documentation of the supervisor tree structure
-export([describe_tree/0, start_app/0]).

describe_tree() ->
    io:format("OTP Application Supervisor Tree:~n"),
    io:format("Application: my_app~n"),
    io:format("|~n"),
    io:format("+-- Supervisor: my_supervisor (one_for_one strategy)~n"),
    io:format("|~n"),
    io:format("+-- Worker: simple_worker (gen_server)~n"),
    io:format("~nSupervisor strategy: {one_for_one, 5, 10}~n").

start_app() ->
    application:ensure_all_started(my_app).