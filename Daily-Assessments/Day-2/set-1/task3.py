from collections import deque


def deployment_order(prerequisites):
    """Return a dependency-first order using Kahn's BFS topological sort."""
    dependents = {service: [] for service in prerequisites}
    indegree = {service: len(required) for service, required in prerequisites.items()}

    for service, required in prerequisites.items():
        for dependency in required:
            if dependency not in dependents:
                dependents[dependency] = []
                indegree[dependency] = 0
            dependents[dependency].append(service)

    ready = deque(
        service for service in dependents if indegree[service] == 0
    )
    order = []
    while ready:
        service = ready.popleft()
        order.append(service)
        for dependent in dependents[service]:
            indegree[dependent] -= 1
            if indegree[dependent] == 0:
                ready.append(dependent)

    if len(order) != len(dependents):
        raise ValueError("deployment dependencies contain a cycle")
    return order


def has_cycle(prerequisites):
    state = {}

    def visit(service):
        state[service] = 1
        for dependency in prerequisites.get(service, []):
            if state.get(dependency) == 1:
                return True
            if state.get(dependency, 0) == 0 and visit(dependency):
                return True
        state[service] = 2
        return False

    services = set(prerequisites)
    for dependencies in prerequisites.values():
        services.update(dependencies)
    return any(state.get(service, 0) == 0 and visit(service) for service in services)


if __name__ == "__main__":
    # Each service maps to the services it requires.
    dependencies = {
        "database": [],
        "inventory": ["database"],
        "pricing": ["inventory"],
        "catalog": ["database"],
        "auth": ["database"],
        "cart": ["pricing", "catalog", "auth"],
    }
    print("Dependencies (service -> prerequisites):", dependencies)
    print("BFS deployment order:", deployment_order(dependencies))
    print("Cycle in original graph:", has_cycle(dependencies))

    cyclic = {service: required[:] for service, required in dependencies.items()}
    cyclic["inventory"].append("cart")
    print("Cycle after adding inventory -> cart:", has_cycle(cyclic))
