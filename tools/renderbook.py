#!/usr/bin/env python3

import argparse
from jinja2 import Environment, FileSystemLoader
import json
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
        '--mode', required=True, choices=['book', 'transpose', 'includes', 'json']
    )
    parser.add_argument(
        '--scores', nargs='*', help='Paths under srcdir to scores to include'
    )

    return parser.parse_args()


def varincs(scorefile: str, srcdir: str, builddir: str) -> list[str]:
    scorefilepath = Path(scorefile)
    varincsfile = (
        f'{scorefile}.varincs.txt' if scorefilepath.is_absolute()
        else f'{builddir}/{scorefile}.varincs.txt'
    )
    if not Path(varincsfile).exists():
        return []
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
    if not Path(scoreincsfile).exists():
        return []
    result = []
    with open(scoreincsfile) as scoreincs_file:
        for inc in scoreincs_file.readlines():
            result.append(inc.strip())
    return result


def noinst_scorepdf(scorefile: str, basename: str) -> str:
    result = str((Path(scorefile).parent /
                (basename + '-noinst')).with_suffix('.pdf'))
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


def get_chart_contents(basename: str, values, songs_builddir: Path, args):
    key = args.key if args.key else 'None'

    result = dict()
    for score in args.scores:
        path_components = score.split('/')
        if basename in path_components:
            result[score] = values
            result[score]['basename'] = basename
            result[score]['score'] = score
            result[score]['pdf'] = noinst_scorepdf(score, basename)

    return result


def generate_json(args):
    songs_srcdir = Path(args.srcdir) / 'songs'
    songs_builddir = Path(args.builddir) / 'songs'

    jsondict = dict()
    for dirpath, dirnames, filenames in songs_srcdir.walk():
        for filename in filenames:
            filepath = dirpath / filename
            if filepath.is_file() and filepath.suffix == '.json':
                with open(filepath, 'r') as json_file:
                    contents = json.load(json_file)

                for name, values in contents.items():
                    # Update information for the key.
                    chart_contents = get_chart_contents(name, values, songs_builddir, args)

                    jsondict.update(chart_contents)

    outfilename = Path(args.output)
    with open(outfilename, 'w') as outfile:
        json.dump(jsondict, outfile, indent=4)


def main():
    args = parse_args()

    template_dir = Path(args.template).parent

    loader = FileSystemLoader(f'{template_dir}')
    env = Environment(loader=loader)

    template = env.get_template(Path(args.template).name)

    context = dict()

    if args.scores and args.includepaths:
        raise RuntimeError('Cannot provide both --scores and --includepaths')

    if args.mode == 'book':
        trans_table = str.maketrans('_^', ' \'')

        if not args.scores:
            raise RuntimeError(
                'Must provide --scores when generating book source'
            )
        if not args.bookname:
            raise RuntimeError(
                'Must provide --booknamewhen generating book source'
            )
        if args.includepaths:
            raise RuntimeError(
                'Cannot provide --includepaths when generating book source'
            )
        if args.key:
            raise RuntimeError(
                'Cannot provide --key when generating book source'
            )
        context.update(
            {
                'scores': args.scores,
                'bookname': args.bookname,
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
        if args.bookheader is not None:
            context.update(
                {
                    'bookheader': args.bookheader,
                }
            )

        jsonpath = (
            Path(args.output).with_suffix('.json')
        )

        assert jsonpath.is_file(), f'{jsonpath} not found'

        metadata = dict()
        with open(jsonpath, 'r') as jsonfile:
            metadata = json.load(jsonfile)

        context['score_metadata'] = metadata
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
    elif args.mode == 'json':
        if not args.scores:
            raise RuntimeError(
                'Must provide --scores when generating book source'
            )
        if args.key:
            raise RuntimeError(
                'Cannot provide --key when generating JSON'
            )
        if args.includepaths:
            raise RuntimeError(
                'Cannot provide --includepaths when generating JSON'
            )

        generate_json(args)

        return 0
    else:
        raise RuntimeError(f'Unknown mode {args.mode}')

    output = template.render(context)

    with open(args.output, 'w') as outfile:
        outfile.write(output)

if __name__ == '__main__':
    main()
