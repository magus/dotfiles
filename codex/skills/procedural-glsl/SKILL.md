---
name: procedural-glsl
description: >-
  Create or adapt procedural GLSL shaders for a requested visual effect.
  Use the glsl-studies collection to find techniques for rendering materials,
  shapes, and motion, then adapt them to the project's shader environment.
---

# Procedural GLSL

Use the checkout the user specifies. Otherwise, look in `~/github/glsl-studies`.
If that path is missing and you need a study, clone the collection there:

```sh
mkdir -p ~/github
git clone https://github.com/gokayfem/glsl-studies.git ~/github/glsl-studies
```

If the preferred path contains something else, leave it in place. Clone the same repository into a
fresh temporary directory for the task.

Find the requested effect in the checkout's `README.md`. Inspect the study's preview and source to
identify the part that produces the effect. Check whether it uses shared functions or needs more
than one rendering pass.

The studies target GLSL ES 3.00 and WebGL2. Use the destination project's GLSL version, shader
inputs, and rendering passes when adapting a study. For example, to add rain rings to an existing
water shader, take the ripple calculation and keep the project's own reflections. Check the study's
source comments, `LICENSE`, and `THIRD_PARTY_NOTICES.md` for notices to retain when reusing code.
