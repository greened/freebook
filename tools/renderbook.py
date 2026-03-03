#!/usr/bin/env python3

import argparse
from jinja2 import Environment, FileSystemLoader
from pathlib import Path
import re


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
        '--key', help='The key to which to transpose'
    )
    parser.add_argument(
        '--includepaths', nargs='*', help='Paths to search for include files'
    )
    parser.add_argument(
        '--mode', required=True, choices=['book', 'transpose', 'includes']
    )
    parser.add_argument(
        '--scores', nargs='*', help='Paths under srcdir to scores to include'
    )
    parser.add_argument(
        '--score-names', nargs='*', help='Names corresponding to listed scores'
    )

    return parser.parse_args()


def varincs(scorefile: str, srcdir: str, builddir: str) -> list[str]:
    scorefilepath = Path(scorefile)
    varincsfile = (
        f'{scorefile}.varincs.txt' if scorefilepath.is_absolute()
        else f'{builddir}/{scorefile}.varincs.txt'
    )
    result = []
    with open(varincsfile) as varincs_file:
        for inc in varincs_file.readlines():
            result.append(inc.strip())
    return result;

def scoreincs(scorefile: str, srcdir: str, builddir: str) -> list[str]:
    scorefilepath = Path(scorefile)
    scoreincsfile = (
        f'{scorefile}.scoreincs.txt' if scorefilepath.is_absolute()
        else f'{builddir}/{scorefile}.scoreincs.txt'
    )
    result = []
    with open(scoreincsfile) as scoreincs_file:
        for inc in scoreincs_file.readlines():
            result.append(inc.strip())
    return result


def bookpark_name(score: str):
    trans_table = str.maketrans('/-.', '___')

    digit_map = {
        '0': 'zero',
        '1': 'one',
        '2': 'two',
        '3': 'three',
        '4': 'four',
        '5': 'five',
        '6': 'six',
        '7': 'seven',
        '8': 'eight',
        '9': 'nine',
    }

    result = 'SCORE' + score.translate(trans_table) + '_BOOKPART'
    for digit, word in digit_map.items():
        result = result.replace(digit, word)

    return result


def getabsolutekey(pattern: str, key: str):
    matched = re.fullmatch(pattern, key)
    if not matched:
        raise RuntimeError(f'Invalid key {key}')

    groups = matched.groupdict()

    result = groups['note']

    accidental = groups['accidental']
    if accidental:
        match accidental:
            case 'f' | 'flat':
                result += 'f'
            case 's' | 'sharp':
                result += 's'
            case _:
                raise RuntimeError(f'Unknown accidental {accidental}')

    octave = int(groups['octave'])

    if octave > 3:
        result += '\'' * (octave - 3)
    elif octave < 3:
        result += ',' * (3 - octave)

    return result


def getenglishkey(pattern: str, key: str):
    matched = re.fullmatch(pattern, key)
    if not matched:
        raise RuntimeError(f'Invalid key {key}')

    groups = matched.groupdict()

    result = groups['note']

    return result.upper()


def getrenderedaccidental(pattern: str, key: str, kind: str):
    matched = re.fullmatch(pattern, key)
    if not matched:
        raise RuntimeError(f'Invalid key {key}')

    groups = matched.groupdict()

    result = groups['note']

    accidental = groups['accidental']
    if not accidental:
        return ''

    match accidental:
        case 'f' | 'flat':
            return r'\flat{}' if kind == 'latex' else r'\small \flat'
        case 's' | 'sharp':
            return r'\sharp{}' if kind == 'latex' else r'\small \sharp'
        case _:
            raise RuntimeError(f'Unknown accidental {accidental}')


def getclef(pattern: str, key: str):
    matched = re.fullmatch(pattern, key)
    if not matched:
        raise RuntimeError(f'Invalid key {key}')

    groups = matched.groupdict()

    note = groups['note']
    octave = int(groups['octave'])

    # Octive is the not<e that would sound like the base key (generally c4).
    # That means things written in octive 4 will be rendered in octave 3 when
    # transposed to octave 5.
    if octave > 4:
        return 'bass'

    return 'treble'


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
        if not args.score_names:
            raise RuntimeError('Must provide score names with scores')
        if len(args.scores) != len(args.score_names):
            raise RuntimeError(
                f'Numnber of scores {len(args.scores)} != number of score'
                f'names {len(args.score_names)}'
            )
    if args.mode == 'book':
        trans_table = str.maketrans('_^', ' \'')

        if args.includepaths:
            raise RuntimeError(
                'Cannot provide --includepaths when generating book source'
            )
        if args.key:
            raise RuntimeError(
                'Cannot provide --key when generating book source'
            )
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
                'score_name': {
                    score: score_name.translate(trans_table)
                    for score, score_name in zip(args.scores, args.score_names)
                },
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
    elif args.mode == 'includes':
        if args.scores:
            raise RuntimeError(
                'Cannot provide --scores when generating includes file'
            )
        if args.key:
            raise RuntimeError(
                'Cannot provide --key when generating includes file'
            )
        context.update(
            {
                'includepaths': ','.join(args.includepaths),
            }
        )
    elif args.mode == 'transpose':
        if args.scores:
            raise RuntimeError(
                'Cannot provide --scores when generating transposed chart'
            )
        if args.includepaths:
            raise RuntimeError(
                'Cannot provide --includepaths when generating transposed chart'
            )
        if args.key is None:
            raise RuntimeError(
                'Must provide --key to generate a transposed chart'
            )

        # key should be a spelling like ef, eflat, etc. followed by a number
        # indicating the octave.  c4 is middle C and b3 is the B below middle C.

        notes = r'[a-g]'
        accidentals = r'(s|f|sharp|flat)'

        pattern = (
            rf'^(?P<note>{notes})(?P<accidental>{accidentals})?(?P<octave>[0-9])$'
        )
        context.update(
            {
                'key': getabsolutekey(pattern, args.key),
                'englishkey': getenglishkey(pattern, args.key),
                'latexaccidental': getrenderedaccidental(
                    pattern, args.key, 'latex'
                ),
                'lilyaccidental': getrenderedaccidental(
                    pattern, args.key, 'lily'
                ),
                'clef': getclef(pattern, args.key),
            }
        )
    else:
        raise RuntimeError(f'Unknown mode {args.mode}')

    output = template.render(context)

    with open(args.output, 'w') as outfile:
        outfile.write(output)

if __name__ == '__main__':
    main()
