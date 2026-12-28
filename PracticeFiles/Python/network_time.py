import heapq
class Solution:
    def networkDelayTime(self, times: list[list[int]], n: int, k: int) -> int:
        dist = [float("inf")] * n
        graph = {}
        dist[k] = 0
        for i in range(1, n + 1):
            graph.insert(i, [])
        for time in times:
            graph[time[0]].append(time[1:])
        self.dijkstra(k, graph, dist)
        return max(dist)

    def dijkstra(self, k, graph, dist):
        heap = []
        heapq.heappush(heap, k)
        while heap:
            node = heapq.heappop(heap)
            for nei in graph[node]:
                if (dist[nei[0]] > dist[node] + nei[1]):
                    dist[nei[0]] = dist[node] + nei[1]
                    heapq.heappush(heap, nei[0])