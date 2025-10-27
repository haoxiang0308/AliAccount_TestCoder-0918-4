-module(my_app_sup).
-behaviour(supervisor).

-export([start_link/0]).
-export([init/1]).

start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

init([]) ->
    % 定义子进程规范
    ChildSpecs = [
        % 示例工作进程
        #{id => my_worker,
          start => {my_worker, start_link, []},
          restart => permanent,
          shutdown => 5000,
          type => worker,
          modules => [my_worker]},
        
        % 示例另一个监督者（用于更复杂的树结构）
        #{id => my_sub_sup,
          start => {my_sub_sup, start_link, []},
          restart => permanent,
          shutdown => infinity,
          type => supervisor,
          modules => [my_sub_sup]}
    ],
    
    % 监督策略
    SupFlags = #{strategy => one_for_one,
                 intensity => 10,
                 period => 60},
    
    {ok, {SupFlags, ChildSpecs}}.