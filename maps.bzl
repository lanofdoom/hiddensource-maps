"""Flattens per-map directories into a single gamedir-rooted tree with zero-copy symlinks."""

def _maps_files_impl(ctx):
    staged = []
    seen = {}
    for f in ctx.files.srcs:
        _, _, rel = f.owner.name.partition("/")
        if not rel or "/" not in rel:
            continue
        if rel in seen:
            fail("Duplicate map file {}: {} and {}".format(rel, seen[rel], f.owner))
        seen[rel] = f.owner
        out = ctx.actions.declare_file(rel)
        ctx.actions.symlink(output = out, target_file = f)
        staged.append(out)
    return [DefaultInfo(files = depset(staged))]

maps_files = rule(
    implementation = _maps_files_impl,
    attrs = {
        "srcs": attr.label_list(
            allow_files = True,
            mandatory = True,
        ),
    },
)
