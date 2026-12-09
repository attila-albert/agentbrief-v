// Package agentbrief builds and checks a six-line brief for an AI coding agent.
module agentbrief

// Brief holds the six parts of a brief.
pub struct Brief {
pub:
	goal         string
	context      string
	done_when    string
	out_of_scope string
	files        string
	checks       string
}

fn or_todo(s string) string {
	t := s.trim_space()
	return if t.len > 0 { t } else { '<todo>' }
}

// build returns the brief as six labelled lines.
pub fn build(b Brief) string {
	return ['Goal: ${or_todo(b.goal)}', 'Context: ${or_todo(b.context)}',
		'Done when: ${or_todo(b.done_when)}', 'Out of scope: ${or_todo(b.out_of_scope)}',
		'Files: ${or_todo(b.files)}', 'Checks: ${or_todo(b.checks)}'].join('\n')
}

// check returns a list of problems; an empty list means the brief is ready.
pub fn check(b Brief) []string {
	mut problems := []string{}
	if b.goal.trim_space() == '' {
		problems << 'Goal is empty'
	}
	if b.context.trim_space() == '' {
		problems << 'Context is empty'
	}
	if b.done_when.trim_space() == '' {
		problems << 'Done when is empty'
	} else if b.done_when.fields().len < 4 {
		problems << 'Done when should describe something you can see or run'
	}
	if b.out_of_scope.trim_space() == '' {
		problems << 'Out of scope is empty'
	}
	if b.files.trim_space() == '' {
		problems << 'Files is empty'
	}
	if b.checks.trim_space() == '' {
		problems << 'Checks is empty'
	}
	return problems
}
