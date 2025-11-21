# Number Theory: Addition

In this lab, you’ve learned about One Hot and Binary state machines and how to build them.

## Rubric

| Item | Description | Value |
| ---- | ----------- | ----- |
| Summary Answers | Your writings about what you learned in this lab. | 25% |
| Question 1 | Your answers to the question | 25% |
| Question 2 | Your answers to the question | 25% |
| Question 3 | Your answers to the question | 25% |

## Lab Questions

### Summary
In this lab we implemented a one hot and binary state machines.

### Compare and contrast One Hot and Binary encodings
One hot encodings require one d-flipflop per state, this makes coding them easier. Whereas, binary encoders use less d-flipflops because multiple states
can be encoded on each. This makes the logic a little more complicated but it saves on d-flipflops.

### Which method did your team find easier, and why?
We liked the One hot encoders more because they were easier to implement with code.

### In what conditions would you have to use one over the other? Think about resource utilization on the FPGA.
The binary encoder should be used for larger size encoders because it will save on d-flipflops.

