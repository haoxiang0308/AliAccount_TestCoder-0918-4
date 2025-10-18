-module(simple_sup).
-behaviour(supervisor).

-export([start_link/0, init/1]).

%% Helper macro for declaring children of supervisor
-define(CHILD(I, Type), {I, {I, start_link, []}, permanent, 5000, Type, [I]}).

%% Supervisor callbacks
start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

init([]) ->
    ChildSpecs = [
        ?CHILD(simple_worker, worker)
    ],
    {ok, {{one_for_one, 5, 60}, ChildSpecs}}.