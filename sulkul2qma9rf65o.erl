%% OTP Application with Supervisor Tree
%% This module demonstrates a complete OTP application structure

-module(sulkul2qma9rf65o).
-behaviour(application).

%% Application callbacks
-export([start/2, stop/1]).

%% Supervisor child specification
-behaviour(supervisor).
-export([init/1]).

%% Gen Server worker
-behaviour(gen_server).
-export([start_link/0, handle_call/3, handle_cast/2, handle_info/2,
         terminate/2, code_change/3, init/1]).

%% Application callbacks
start(_StartType, _StartArgs) ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

stop(_State) ->
    ok.

%% Supervisor callbacks
init([]) ->
    Worker = #{id => worker_process,
               start => {sulkul2qma9rf65o, start_link, []},
               restart => permanent,
               shutdown => 5000,
               type => worker,
               modules => [sulkul2qma9rf65o]},
    
    {ok, {{one_for_one, 5, 10}, [Worker]}}.

%% Gen Server callbacks
start_link() ->
    gen_server:start_link(?MODULE, [], []).

init([]) ->
    {ok, #{counter => 0}}.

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