-module(my_app_sup).
-behaviour(supervisor).

-export([start_link/0]).
-export([init/1]).

start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

init(_Args) ->
    SupFlags = #{strategy => one_for_one,
                 intensity => 1,
                 period => 5},
    
    ChildSpecs = [
        #{id => my_worker1,
          start => {my_worker, start_link, [worker1]},
          restart => permanent,
          shutdown => 5000,
          type => worker,
          modules => [my_worker]},
        #{id => my_worker2,
          start => {my_worker, start_link, [worker2]},
          restart => permanent,
          shutdown => 5000,
          type => worker,
          modules => [my_worker]}
    ],
    {ok, {SupFlags, ChildSpecs}}.