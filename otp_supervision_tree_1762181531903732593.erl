%% OTP Application Supervision Tree - Randomly Named File
%% This file contains a complete OTP application supervision tree

-module(otp_supervision_tree_1762181531903732593).
-behaviour(application).

%% Application callbacks
-export([start/2, stop/1]).

%%====================================================================
%% Application callbacks
%%====================================================================

start(_StartType, _StartArgs) ->
    otp_sup_tree_sup:start_link().

stop(_State) ->
    ok.

%%====================================================================
%% Internal functions
%%====================================================================


%% Supervisor module
-module(otp_sup_tree_sup).
-behaviour(supervisor).

%% API
-export([start_link/0]).

%% Supervisor callbacks
-export([init/1]).

%% Helper macro for declaring children
-define(CHILD(I, Type), {I, {I, start_link, []}, permanent, 5000, Type, [I]}).

%% API functions
start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

%% Supervisor callbacks
init([]) ->
    % Define child specifications
    ChildSpecs = [
        ?CHILD(example_worker, worker)
    ],
    % Supervisor flags
    SupFlags = #{strategy => one_for_one,
                 intensity => 1,
                 period => 5},
    {ok, {SupFlags, ChildSpecs}}.


%% Example worker module
-module(example_worker).
-behaviour(gen_server).

%% API
-export([start_link/0, ping/0]).

%% Gen Server callbacks
-export([init/1, handle_call/3, handle_cast/2, handle_info/2, terminate/2, code_change/3]).

-record(state, {}).

%% API
start_link() ->
    gen_server:start_link(?MODULE, [], []).

ping() ->
    gen_server:call(?MODULE, ping).

%% Gen Server callbacks
init([]) ->
    {ok, #state{}}.

handle_call(ping, _From, State) ->
    {reply, pong, State};
handle_call(_Request, _From, State) ->
    {reply, ok, State}.

handle_cast(_Msg, State) ->
    {noreply, State}.

handle_info(_Info, State) ->
    {noreply, State}.

terminate(_Reason, _State) ->
    ok.

code_change(_OldVsn, State, _Extra) ->
    {ok, State}.
