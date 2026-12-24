def toposort(graph):
    status = [0 for _ in range(len(graph))]
    res = []
    def dfs(node, graph):
        if (status[node] == 1): return False
        if (status[node] == 2): return True
        res.append(node)
        status[node] = 1
        for nei in graph[node]:
            if (not dfs(nei, graph)): return False
        status[node] = 2
        return True

    for course in graph:
        if (status[course] == 0):
            if (not dfs(course, graph)): return []
    res.reverse()
    return res

graph1 = {
    0: [1],
    1: [2],
    2: [3],
    3: [1, 4],
    4: [5],
    5: []
}

graph2 = {
    0: [2, 3],
    1: [3, 4],
    2: [5],
    3: [5],
    4: [5],
    5: []
}

print(toposort(graph1))
print(toposort(graph2))