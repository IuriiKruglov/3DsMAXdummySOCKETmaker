**SOCKET Dummy Creator for 3ds Max 2024**

A flexible MAXScript tool that creates Dummy copies of scene objects with customizable naming, hierarchy behavior, and optional local rotation.

This tool is useful for game export pipelines (Unity / Unreal), socket creation, helper setup, rig preparation, and technical scene structuring.

**Features**

🔹 Scope Selection

- Apply to Selected Objects

- Apply to All Geometry Objects in the scene

🔹 Naming Options

- Use custom Prefix

- Use custom Suffix

- Editable text field (default: SOCKET_)

🔹 Transform Options

- Optional 90° rotation on local X axis

- Dummy inherits original object transform (position, rotation, scale)

🔹 Hierarchy Options

- Option to match original parent

- Maintains clean scene structure

- Original objects remain untouched

**What the Script Does**

- For each processed object, the script:

- Creates a new Dummy helper

- Copies full transform (TM) from the original object

- Optionally assigns the same parent

- Optionally rotates the Dummy 90° in local space

- Renames it using prefix or suffix mode

- Original objects are NOT deleted or modified.

**Typical Use Cases**

- Creating export sockets for game engines like Unreal Engine

- Preparing attachment points

- Building technical helper hierarchies

- Converting mesh pivots into helper objects

- Scene cleanup and structure preparation

**Compatibility**

- Tested in Autodesk 3ds Max 2024

- Written in native MAXScript

- No plugins required

**Installation**

- Open 3ds Max

- Go to Scripting → New Script

- Paste the code

- Run the script
