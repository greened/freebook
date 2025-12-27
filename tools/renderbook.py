#!/usr/bin/env python3

import argparse
from jinja2 import Environment, FileSystemLoader
from pathlib import Path

def parse_args():
    parser = argparse.ArgumentParser(description='Render book.ly for LilyPond')

    parser.add_argument(
        'template', help='The book template to process'
    )
    parser.add_argument(
        '--srcdir', required=True, help='The root source directory'
    )
    parser.add_argument(
        '--builddir',
        required=True,
        help='The root build directory',
    )
    parser.add_argument(
        '--bookdir',
        required=True,
        help='The directory under <builddir> in which to generate the book.ly',
    )
    parser.add_argument(
        '--bookname', required=True, help='The base name of the book'
    )
    parser.add_argument(
        '--bookheader', required=True, help='File containing the book header'
    )
    parser.add_argument(
        '--scores', nargs='+', help='Paths under srcdir to scores to include'
    )

    return parser.parse_args()

def varincs(scorefile: str, srcdir: str, builddir: str) -> list[str]:
    scoredir = Path(scorefile).parent
    with open(f'{builddir}/{scorefile}.varincs.txt') as varincs_file:
        return [f'{srcdir}/{scoredir}/{inc.strip()}' for inc in varincs_file]

def scoreincs(scorefile: str, srcdir: str, builddir: str) -> list[str]:
    scoredir = Path(scorefile).parent
    with open(f'{builddir}/{scorefile}.scoreincs.txt') as scoreincs_file:
        return [f'{srcdir}/{scoredir}/{inc.strip()}' for inc in scoreincs_file]

def bookpark_name(score: str):
    trans_table = str.maketrans('/-.', '___')
    return score.translate(trans_table) + '_BOOKPART'

def main():
    args = parse_args()

    template_dir = Path(args.template).parent

    loader = FileSystemLoader(f'{template_dir}')
    env = Environment(loader=loader)

    template = env.get_template(Path(args.template).name)

    context = {
        'bookname': args.bookname,
        'bookheader': args.bookheader,
        'scores': args.scores,
        'varincs': {
            score: varincs(score, args.srcdir, args.builddir)
            for score in args.scores
        },
        'scoreincs': {
            score: scoreincs(score, args.srcdir, args.builddir)
            for score in args.scores
        },
        'bookpart_name': {
            score: bookpark_name(score) for score in args.scores
        }
    }

    output = template.render(context)

    with open(
            f'{args.builddir}/{args.bookdir}/{args.bookname}.ly', 'w'
    ) as outfile:
        outfile.write(output)

if __name__ == '__main__':
    main()
