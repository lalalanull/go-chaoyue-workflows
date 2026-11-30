export function add(list, title) {
	return [...list, { title, done: false }]
}

export function listTitles(list) {
	return list.map((item) => item.title).sort()
}
