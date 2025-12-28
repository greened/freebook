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
        '-o', '--output', type=str, required=True, help='The output file'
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
        '--bookname', help='The base name of the book'
    )
    parser.add_argument(
        '--bookheader', help='File containing the book header'
    )
    parser.add_argument(
        '--includepaths', nargs='*', help='Paths to search for include files'
    )
    parser.add_argument(
        '--scores', nargs='*', help='Paths under srcdir to scores to include'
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

    context = dict()

    if args.scores and args.includepaths:
        raise RuntimeError('Cannot provide both --scores and --includepaths')

    if args.scores:
        if args.bookname is None:
            raise RuntimeError(
                'Must provide --bookname to generate a book file'
            )
        if args.bookheader is None:
            raise RuntimeError(
                'Must provide --bookheader to generate a book file'
            )
        context.update(
            {
                'scores': args.scores,
                'bookname': args.bookname,
                'bookheader': args.bookheader,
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
                },
            }
        )
    elif args.includepaths:
        context.update(
            {
                'includepaths': ','.join(args.includepaths),
            }
        )
    else:
        raise RuntimeError('Must provide --scores or --includepaths')

    output = template.render(context)

    with open(args.output, 'w') as outfile:
        outfile.write(output)

if __name__ == '__main__':
    main()
