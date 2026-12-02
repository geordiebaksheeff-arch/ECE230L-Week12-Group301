# Number Theory: Addition

In this lab, you’ve learned about One Hot and Binary state machines and how to build them.

## Rubric

| Item | Description | Value |
| ---- | ----------- | ----- |
| Summary Answers | Your writings about what you learned in this lab. | 25% |
| Question 1 | Your answers to the question | 25% |
| Question 2 | Your answers to the question | 25% |
| Question 3 | Your answers to the question | 25% |

## Name
Geordie Baksheeff and Erick Beltran
## Summary

Learning how to implement one hot and binary encoded state machines

## Lab Questions

### Compare and contrast One Hot and Binary encodings

The main difference is how they implement the given state. One hot uses a number of flipflops equal to the number of states to encode the given state. Binary encoding uses a binary number to represent the current state. If there are 5 states, then a binary encoder only needs three flipflops

### Which method did your team find easier, and why?

Binary implementation was easier for us to understand and implement. It wasn't as messy as One Hot with the functions for each state.

### In what conditions would you have to use one over the other? Think about resource utilization on the FPGA.

One hot might be simpler to use as it's encoding method for each state is whether the given bit of that state is one and all other bits would be 0. A binary encoding uses less flipflops but would need to be decoded to determine what state the machine is in.

