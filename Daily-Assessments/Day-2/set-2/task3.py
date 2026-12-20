from collections import deque


def shortest_path_bfs(graph, start, destination):
    if start not in graph or destination not in graph:
        return None
    queue = deque([start])
    parent = {start: None}

    while queue:
        stage = queue.popleft()
        if stage == destination:
            break
        for next_stage in graph[stage]:
            if next_stage not in parent:
                parent[next_stage] = stage
                queue.append(next_stage)

    if destination not in parent:
        return None
    path = []
    stage = destination
    while stage is not None:
        path.append(stage)
        stage = parent[stage]
    return list(reversed(path))


def has_cycle(graph):
    state = {}

    def visit(stage):
        state[stage] = 1
        for next_stage in graph.get(stage, []):
            if state.get(next_stage) == 1:
                return True
            if state.get(next_stage, 0) == 0 and visit(next_stage):
                return True
        state[stage] = 2
        return False

    return any(
        state.get(stage, 0) == 0 and visit(stage)
        for stage in graph
    )


if __name__ == "__main__":
    stages = {
        "registration": ["assessment"],
        "assessment": ["surveyor", "settlement"],
        "surveyor": ["settlement"],
        "settlement": [],
    }
    print(
        "Shortest path registration -> settlement:",
        shortest_path_bfs(stages, "registration", "settlement"),
    )
    print("Loop in approval graph:", has_cycle(stages))

    cyclic = {stage: next_stages[:] for stage, next_stages in stages.items()}
    cyclic["settlement"].append("assessment")
    print("Loop after adding settlement -> assessment:", has_cycle(cyclic))
