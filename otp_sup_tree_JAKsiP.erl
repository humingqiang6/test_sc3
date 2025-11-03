%% OTP Application with Supervisor Tree
%% This file contains a complete OTP application with supervisor and workers

-module(otp_sup_tree_JAKsiP).
-behaviour(application).

%% Application callbacks
-export([start/2, stop/1]).

%% API
-export([start_worker/1, stop_worker/1]).

%%====================================================================
%% Application callbacks
%%====================================================================

start(_StartType, _StartArgs) ->
    otp_sup_tree_sup:start_link().

stop(_State) ->
    ok.

%%====================================================================
%% API functions
%%====================================================================

start_worker(Name) ->
    supervisor:start_child(otp_sup_tree_sup, [Name]).

stop_worker(Pid) ->
    gen_server:call(Pid, stop).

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

-define(SERVER, ?MODULE).

start_link() ->
    supervisor:start_link({local, ?SERVER}, ?MODULE, []).

init([]) ->
    SupFlags = #{strategy => one_for_one,
                 intensity => 1,
                 period => 5},

    ChildSpecs = [
        #{id => worker1,
          start => {otp_sup_tree_worker, start_link, []},
          restart => permanent,
          shutdown => 5000,
          type => worker,
          modules => [otp_sup_tree_worker]},
        #{id => worker2,
          start => {otp_sup_tree_worker, start_link, [worker2]},
          restart => permanent,
          shutdown => 5000,
          type => worker,
          modules => [otp_sup_tree_worker]}
    ],
    {ok, {SupFlags, ChildSpecs}}.

%% Worker module
-module(otp_sup_tree_worker).
-behaviour(gen_server).

%% API
-export([start_link/1, start_link/0]).

%% Gen Server callbacks
-export([init/1, handle_call/3, handle_cast/2, handle_info/2, terminate/2, code_change/3]).

-record(state, {name = undefined, counter = 0}).

start_link() ->
    start_link(undefined).

start_link(Name) ->
    gen_server:start_link(?MODULE, [Name], []).

init([Name]) ->
    State = #state{name = Name, counter = 0},
    {ok, State}.

handle_call(stop, _From, State) ->
    {stop, normal, ok, State};
handle_call(_Request, _From, State) ->
    {reply, ok, State}.

handle_cast(_Msg, State) ->
    {noreply, State}.

handle_info(_Info, State) ->
    NewState = State#state{counter = State#state.counter + 1},
    {noreply, NewState}.

terminate(_Reason, _State) ->
    ok.

code_change(_OldVsn, State, _Extra) ->
    {ok, State}.