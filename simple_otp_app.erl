-module(simple_otp_app).
-behaviour(application).

-export([start/2, stop/1]).

%% Application callbacks
start(_StartType, _StartArgs) ->
    simple_sup:start_link().

stop(_State) ->
    ok.