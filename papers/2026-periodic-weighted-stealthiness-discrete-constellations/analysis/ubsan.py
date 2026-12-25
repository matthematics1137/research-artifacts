"""Repeat each full compiled computation with undefined-behavior checks."""
import replay
import spline
import strings


def main():
    for key in ("spline","raised"):
        packed,report=spline.prepare(replay.load(key+".json"))
        total=spline.verify(*packed)
        print(key,total,report["lower"])
    counts=strings.verify()
    print("strings",counts["near"],counts["far"],counts["checks"])


if __name__=="__main__":
    main()
