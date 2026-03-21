#!/usr/bin/env python3

import argparse
from jinja2 import Environment, FileSystemLoader
import json
from pathlib import Path
import re


def parse_args():
    parser = argparse.ArgumentParser(description='Render book.ly for LilyPond')

    parser.add_argument(
        'json', help='The JSON file to process'
    )
    parser.add_argument(
        '--scores', required=True, nargs='*', help='Paths under srcdir to scores to include'
    )
    parser.add_argument(
        '--meta', required=True, choices=['pdf']
    )

    return parser.parse_args()


def read_json(args):
    infilename = Path(args.json)
    with open(infilename, 'r') as infile:
        return json.load(infile)


def main():
    args = parse_args()

    jsondict = read_json(args)

    if args.meta == 'pdf':
        pdfs = [jsondict[score]['pdf'] for score in args.scores]
        print(' '.join(pdfs))
    else:
        raise RuntimeError(f'Unknown metadata type {args.meta}')


if __name__ == '__main__':
    main()
