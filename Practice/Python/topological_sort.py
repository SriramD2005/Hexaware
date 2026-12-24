graph = {
    'A': ['C', 'D'],
    'B': ['D', 'E'],
    'C': ['F'],
    'D': ['F', 'G'],
    'E': ['G'],
    'F': ['H'],
    'G': ['H'],
    'H': []
}

state = {node:0 for node in graph}

def topo_dfs(graph):