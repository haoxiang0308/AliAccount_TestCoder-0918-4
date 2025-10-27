-module(simple_worker).
-behaviour(gen_server).

%% API
-export([start_link/1, stop/1, get_count/1, increment/1]).

%% gen_server callbacks
-export([init/1, handle_call/3, handle_cast/2, handle_info/2, terminate/2, code_change/3]).

-record(state, {id, count = 0}).

%%% API Functions
start_link(Args) ->
    gen_server:start_link(?MODULE, Args, []).

stop(Pid) ->
    gen_server:call(Pid, stop).

get_count(Pid) ->
    gen_server:call(Pid, get_count).

increment(Pid) ->
    gen_server:cast(Pid, increment).

%%% gen_server callbacks
init([Id]) ->
    {ok, #state{id=Id, count=0}}.

handle_call(get_count, _From, State) ->
    {reply, State#state.count, State};
handle_call(stop, _From, State) ->
    {stop, normal, ok, State};
handle_call(_Request, _From, State) ->
    {reply, ok, State}.

handle_cast(increment, State) ->
    NewCount = State#state.count + 1,
    {noreply, State#state{count=NewCount}};
handle_cast(_Msg, State) ->
    {noreply, State}.

handle_info(_Info, State) ->
    {noreply, State}.

terminate(_Reason, _State) ->
    ok.

code_change(_OldVsn, State, _Extra) ->
    {ok, State}.