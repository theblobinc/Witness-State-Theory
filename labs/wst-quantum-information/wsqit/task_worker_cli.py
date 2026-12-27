"""Standalone offline worker. Bounded input, canonical result to stdout.
No shell execution, network requests, or arbitrary callable dispatch.
"""
import sys
from .sparse_task_graph import worker,LIMIT
def main():
    data=sys.stdin.buffer.read(LIMIT+1)
    if len(data)>LIMIT:raise ValueError("request limit")
    if sys.argv[1:] not in ([],["--accelerated"]):raise ValueError("worker arguments")
    result=worker(data,index_backend="array_persistent",memoize=True) if sys.argv[1:] else worker(data)
    sys.stdout.buffer.write(result)
if __name__=="__main__":main()
