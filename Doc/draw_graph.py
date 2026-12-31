import networkx as nx
import matplotlib.pyplot as plt

edges = [
    ((0,1),(1,1)), ((1,0),(2,0)), ((0,1),(0,2)), ((1,0),(1,1)),
    ((0,2),(0,3)), ((1,2),(1,3)), ((2,2),(2,3)), ((1,2),(1,1)),
    ((2,2),(2,1)), ((0,3),(1,3)), ((1,1),(2,1)), ((1,1),(1,2)),
    ((1,3),(0,3)), ((1,3),(2,3)), ((2,0),(2,1)), ((2,1),(2,2)),
    ((2,3),(1,3)), ((2,3),(2,2))
]

G = nx.Graph()
G.add_edges_from(edges)

pos = {node: node for node in G.nodes()}

plt.figure(figsize=(8, 8))
nx.draw(
    G,
    pos,
    with_labels=True,
    node_size=900,
    node_color="lightblue",
    edge_color="gray",
    font_size=9
)
plt.title("Graph from vertex/edge file")
plt.axis("equal")
plt.show()