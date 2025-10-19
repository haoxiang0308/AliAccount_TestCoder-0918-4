%% OTP Application with Supervision Tree
%% This file demonstrates a complete OTP application with a supervision tree

-module(otp_supervision_tree_12345).
-behaviour(application).

%% Application callbacks
-export([start/2, stop/1]).

%% Supervision tree components
%%
%% Application
%%     |
%%     +-- Supervisor (one_for_one strategy)
%%         |
%%         +-- Worker (gen_server)

%% Application start callback
start(_StartType, _StartArgs) ->
    % Start the supervisor which will start all child processes
    otp_supervisor_12345:start_link().

%% Application stop callback
stop(_State) ->
    ok.


%% ===================================================================
%% Supervisor module
%% ===================================================================

-module(otp_supervisor_12345).
-behaviour(supervisor).

%% API
-export([start_link/0]).

%% Supervisor callbacks
-export([init/1]).

start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

init([]) ->
    % Define child specifications for the supervision tree
    ChildSpecs = [
        % Worker process specification
        {
            otp_worker_12345,  % ID: unique identifier for the child
            {otp_worker_12345, start_link, []},  % Start function
            permanent,  % Restart strategy: permanent, temporary, or transient
            5000,  % Shutdown time (ms) - how long to wait for process to terminate
            worker,  % Type: worker or supervisor
            [otp_worker_12345]  % Modules: list of modules used by the child
        }
    ],
    
    % Define the supervision strategy
    SupFlags = {
        one_for_one,  % Restart strategy: one_for_one, one_for_all, rest_for_one, or simple_one_for_one
        5,   % Maximum restart frequency: max restarts in time period
        10   % Time period: time period in seconds for restart frequency
    },
    
    % Return the supervision strategy and child specifications
    {ok, {SupFlags, ChildSpecs}}.


%% ===================================================================
%% Worker module (gen_server)
%% ===================================================================

-module(otp_worker_12345).
-behaviour(gen_server).

%% API
-export([start_link/0]).

%% gen_server callbacks
-export([init/1, handle_call/3, handle_cast/2, handle_info/2,
         terminate/2, code_change/3]).

-record(state, {
    counter = 0  % Example state field
}).

start_link() ->
    gen_server:start_link({local, ?MODULE}, ?MODULE, [], []).

init([]) ->
    io:format("Worker ~p started~n", [?MODULE]),
    {ok, #state{}}.

%% Handle synchronous calls
handle_call(_Request, _From, State) ->
    {reply, ok, State}.

%% Handle asynchronous casts
handle_cast(_Msg, State) ->
    {noreply, State}.

%% Handle all other messages
handle_info(_Info, State) ->
    {noreply, State}.

%% Cleanup before process terminates
terminate(_Reason, _State) ->
    io:format("Worker ~p terminated~n", [?MODULE]),
    ok.

%% Handle code changes
code_change(_OldVsn, State, _Extra) ->
    {ok, State}.
