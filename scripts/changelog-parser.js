#!/usr/bin/env node
const fs = require('fs');

const path = process.argv[2] || 'CHANGELOG.md';
const text = fs.readFileSync(path, 'utf8');
const match = text.match(/## \[Unreleased\]\n([\s\S]*?)(?:\n## \[|\n$)/);
const section = match ? match[1].trim() : '';
console.log(section || 'No unreleased changes.');
