%% @doc Complete OTP Application Supervisor Tree
%% This module demonstrates a complete OTP application structure with
%% an application module, supervisor, and worker process.

-module(otp_supervisor_tree_12345).
-behaviour(application).

%% Application callbacks
-export([start/2, stop/1]).

%% Supervisor callbacks
-behaviour(supervisor).
-export([init/1]).

%% API
-export([start_link/0]).

%% Main application start
start(_StartType, _StartArgs) ->
    start_link().

start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

%% Supervisor initialization
init([]) ->
    % Define child specifications
    WorkerSpec = #{id => my_worker,
                   start => {my_worker, start_link, []},
                   restart => permanent,
                   shutdown => 5000,
                   type => worker,
                   modules => [my_worker]},
    
    {ok, {{one_for_one, 1, 5}, [WorkerSpec]}}.

%% Application stop
stop(_State) ->
    ok.

%% Internal worker module definition
-module(my_worker).
-behaviour(gen_server).

%% API
-export([start_link/0]).

%% gen_server callbacks
-export([init/1, handle_call/3, handle_cast/2, handle_info/2,
         terminate/2, code_change/3]).

start_link() ->
    gen_server:start_link(?MODULE, [], []).

init([]) ->
    {ok, #{}}.

handle_call(_Request, _From, State) ->
    {reply, ignored, State}.

handle_cast(_Msg, State) ->
    {noreply, State}.

handle_info(_Info, State) ->
    {noreply, State}.

terminate(_Reason, _State) ->
    ok.

code_change(_OldVsn, State, _Extra) ->
    {ok, State}.