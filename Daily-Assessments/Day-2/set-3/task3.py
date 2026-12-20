from collections import deque


def add_undirected_route(graph, first_hub, second_hub):
    graph[first_hub].append(second_hub)
    graph[second_hub].append(first_hub)


def shortest_route_bfs(graph, start, destination):
    if start not in graph or destination not in graph:
        return None
    queue = deque([start])
    parent = {start: None}
    while queue:
        hub = queue.popleft()
        if hub == destination:
            break
        for neighbor in graph[hub]:
            if neighbor not in parent:
                parent[neighbor] = hub
                queue.append(neighbor)
    if destination not in parent:
        return None

    route = []
    hub = destination
    while hub is not None:
        route.append(hub)
        hub = parent[hub]
    return list(reversed(route))


def reachable_dfs(graph, start):
    if start not in graph:
        return []
    visited = set()

    def visit(hub):
        visited.add(hub)
        for neighbor in graph[hub]:
            if neighbor not in visited:
                visit(neighbor)

    visit(start)
    return sorted(visited)


if __name__ == "__main__":
    hubs = ["H{:02d}".format(number) for number in range(1, 11)]
    graph = {hub: [] for hub in hubs}
    routes = [
        ("H01", "H02"), ("H01", "H03"), ("H02", "H04"),
        ("H03", "H04"), ("H03", "H05"), ("H04", "H06"),
        ("H05", "H06"), ("H05", "H10"), ("H06", "H07"),
        ("H07", "H08"), ("H08", "H09"), ("H09", "H10"),
    ]
    for first_hub, second_hub in routes:
        add_undirected_route(graph, first_hub, second_hub)

    print("Adjacency list:")
    for hub in hubs:
        print("{}: {}".format(hub, graph[hub]))
    print("Fewest-hop route H01 -> H10:", shortest_route_bfs(graph, "H01", "H10"))
    print("Reachable from central depot H01:", reachable_dfs(graph, "H01"))
    print("BFS/DFS time O(V+E); adjacency-list space O(V+E).")
