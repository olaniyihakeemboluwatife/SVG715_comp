gfortran distance.f90 -o distance

# Fortran Development Setup in VS Code

This project explains how to compile and run **Fortran (.f90) programs** using **gfortran** inside **Visual Studio Code**.

---

# 1. Requirements

Before running the program, install the following:

### 1. Visual Studio Code

Download:
https://code.visualstudio.com/

### 2. MSYS2

Download:
https://www.msys2.org/

### 3. Install Fortran Compiler (gfortran)

Open **MSYS2 UCRT64 Terminal** and run:

```
pacman -Syu
pacman -S mingw-w64-ucrt-x86_64-gcc-fortran
```

---

# 2. Add gfortran to PATH

Add this folder to your **Windows Environment Variables → Path**

```
C:\msys64\ucrt64\bin
```

After adding, restart **VS Code** or **Command Prompt**.

Test installation:

```
gfortran --version
```

You should see something like:

```
GNU Fortran (GCC) 13.x.x
```

---

# 3. Project Structure

```
SVG715_comp/
│
├── hello.f90
└── .vscode/
    ├── tasks.json
    └── launch.json
```

---

# 4. Example Fortran Program

Create a file named:

```
hello.f90
```

Example code:

```
program hello
    print *, "Hello World from Fortran!"
end program hello
```

---

# 5. Compile the Program

Open terminal in VS Code and run:

```
gfortran hello.f90 -o hello
```

This creates:

```
hello.exe
```

---

# 6. Run the Program

Run the compiled program:

```
hello.exe
```

Output:

```
Hello World from Fortran!
```

---

# 7. VS Code Build Task

Create the folder:

```
.vscode
```

Inside it create:

```
tasks.json
```

Paste this configuration:

```
{
  "version": "2.0.0",
  "tasks": [
    {
      "label": "Build Fortran file",
      "type": "shell",
      "command": "gfortran",
      "args": [
        "${file}",
        "-o",
        "${fileDirname}\\${fileBasenameNoExtension}.exe"
      ],
      "group": {
        "kind": "build",
        "isDefault": true
      },
      "problemMatcher": ["$gcc"]
    },
    {
      "label": "Run Fortran file",
      "type": "shell",
      "command": "${fileDirname}\\${fileBasenameNoExtension}.exe",
      "dependsOn": "Build Fortran file"
    }
  ]
}
```

---

# 8. Build Using VS Code Shortcut

Press:

```
Ctrl + Shift + B
```

This will compile the current Fortran file.

---

# 9. Run Using VS Code Tasks

Open Command Palette:

```
Ctrl + Shift + P
```

Search:

```
Tasks: Run Task
```

Select:

```
Run Fortran file
```

---

# 10. Recommended VS Code Extensions

Install the following extensions:

* Modern Fortran
* C/C++ (Microsoft)

These provide:

* syntax highlighting
* linting
* debugging
* IntelliSense

---

# 11. Manual Compile and Run

You can always compile manually:

```
gfortran program.f90 -o program
program.exe
```

Example:

```
gfortran hello.f90 -o hello
hello.exe
```

---

# Author

Project Setup for **Fortran Programming in VS Code**.
