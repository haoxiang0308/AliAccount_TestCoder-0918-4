-module(my_sub_sup).
-behaviour(supervisor).

-export([start_link/0]).
-export([init/1]).

start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

init([]) ->
    % 子进程规范
    ChildSpecs = [
        % 示例子进程
        #{id => sub_worker,
          start => {sub_worker, start_link, []},
          restart => permanent,
          shutdown => 5000,
          type => worker,
          modules => [sub_worker]}
    ],
    
    % 监督策略
    SupFlags = #{strategy => one_for_one,
                 intensity => 10,
                 period => 60},
    
    {ok, {SupFlags, ChildSpecs}}.