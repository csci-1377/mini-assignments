# Notebook Mini-Assignment Setup Instructions

This assignment uses **Jupyter Notebook** for interactive coding and exploration.  
You will run everything **locally** on your machine.

---

## This assignment uses the same setup as assignment 1, Modeling Memory. Feel free to ignore step 1 if you already have uv setup on your machine.

## 1. Install `uv`

We will use [`uv`](https://github.com/astral-sh/uv) to install and run Python tools for this assignment.

### macOS / Linux
```bash
curl -LsSf https://astral.sh/uv/install.sh | sh
```

### Windows
```
irm https://astral.sh/uv/install.ps1 | iex
```

## 2. Launch Jupyter Notebook
From the root of the repository, run:
```
uv run --with jupyter jupyter notebook MiniAssignment.ipynb
```
A browser window should open automatically- this is where you will be working.
If it doesn’t pop up, copy the URL printed in the terminal into your browser.

## 3. Submission
Once you are done, submit "MiniAssignment.ipynb" to Gradescope! The Gradescope assignment can be found here: ['Gradescope Assignment'](https://www.gradescope.com/courses/1379030/assignments/9122059/) . 
