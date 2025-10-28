-module(state_manager).
-behaviour(gen_server).

%% API
-export([start_link/1, stop/1, get_state/1, update_state/2, increment_counter/1]).

%% gen_server callbacks
-export([init/1, handle_call/3, handle_cast/2, handle_info/2, terminate/2, code_change/3]).

-record(state, {data, counter = 0}).

%%%===================================================================
%%% API
%%%===================================================================

start_link(InitialData) ->
    gen_server:start_link(?MODULE, InitialData, []).

stop(Pid) ->
    gen_server:call(Pid, stop).

get_state(Pid) ->
    gen_server:call(Pid, get_state).

update_state(Pid, NewData) ->
    gen_server:call(Pid, {update_state, NewData}).

increment_counter(Pid) ->
    gen_server:call(Pid, increment_counter).

%%%===================================================================
%%% gen_server callbacks
%%%===================================================================

init(InitialData) ->
    {ok, #state{data = InitialData}}.

handle_call(get_state, _From, State) ->
    {reply, {ok, State#state.data, State#state.counter}, State};

handle_call({update_state, NewData}, _From, State) ->
    NewState = State#state{data = NewData},
    {reply, ok, NewState};

handle_call(increment_counter, _From, State) ->
    NewCounter = State#state.counter + 1,
    NewState = State#state{counter = NewCounter},
    {reply, {ok, NewCounter}, NewState};

handle_call(stop, _From, State) ->
    {stop, normal, ok, State};

handle_call(_Request, _From, State) ->
    Reply = {error, unknown_request},
    {reply, Reply, State}.

handle_cast(_Msg, State) ->
    {noreply, State}.

handle_info(_Info, State) ->
    {noreply, State}.

terminate(_Reason, _State) ->
    ok.

code_change(_OldVsn, State, _Extra) ->
    {ok, State}.