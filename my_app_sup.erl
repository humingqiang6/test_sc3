-module(my_app_sup).
-behaviour(supervisor).

-export([start_link/0]).
-export([init/1]).

start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

init([]) ->
    ChildSpec = #{id => my_worker,
                  start => {my_worker, start_link, []},
                  restart => permanent,
                  shutdown => 5000,
                  type => worker,
                  modules => [my_worker]},
    {ok, {{one_for_one, 1, 5}, [ChildSpec]}}.