# Mini-assignment (IDE)

## 1. Download GT

[Download Glamorous Toolkit (GT)](https://gtoolkit.com/download/), unzip and open it.

## 2. Check uv

Run `uv --version` in a terminal. If you installed uv for A1 or A4, you can use it here too. If the command is missing, [install uv](https://docs.astral.sh/uv/getting-started/installation/).

## 3. Open the assignment in GT

1. Click ☰ on the top right corner → Knowledge bases → New database.
![alt text](image-2.png)
![alt text](image-4.png)
2. Select the unzipped assignment folder (`ide` in the course repository).
3. **Mini-assignment (IDE)** should now appear. Click it to open the assignment.

## Troubleshooting

- **Python didn't start in GT?** The assignment uses Python 3.11 or 3.12. To check for setup errors, open a terminal in the student assignment folder and run `uv sync --locked`. If it succeeds, try the snippet again. If it fails, send the error message to a TA.
- **Only part of the snippet ran?** GT runs only the selected text. Clear the selection and inspect again.
- **Still seeing an old result?** Save the `.py` file and rerun the whole snippet that reloads it. If that doesn’t help, choose **Save and Quit**, then reopen GT and try again.

## Submission

Zip the entire assignment folder and upload the ZIP to [Gradescope](https://www.gradescope.com/courses/1379030/assignments/9121505).
