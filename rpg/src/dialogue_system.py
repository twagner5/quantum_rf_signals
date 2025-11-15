import json, os
# class DialogueSystem:
#     def __init__(self, path):
#         self.data = {}
#         try:
#             with open(path,'r',encoding='utf-8') as f: self.data = json.load(f)
#         except Exception:
#             self.data = {}
#     def get_dialog(self, key):
#         return self.data.get(key, {})

class DialogueSystem:
    def __init__(self, path):
        self.data = {}
        try:
            with open(path, 'r', encoding='utf-8') as f:
                self.data = json.load(f)
        except Exception:
            print("DialogueSystem: Failed to load JSON")
            self.data = {}

    def get_dialog(self, key):
        """Return a dictionary mapping IDs to nodes."""
        entry = self.data.get(key)
        if not entry:
            return {}

        lines = entry.get("lines", [])
        dialog_map = {}

        for node in lines:
            node_id = node.get("id")
            if node_id:
                dialog_map[node_id] = node

        return dialog_map
