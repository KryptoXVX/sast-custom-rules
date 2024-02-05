const x = new vscode.MarkdownString(undefined, true)
//ruleid: markdown-trusted
x.isTrusted = true

//ok: markdown-trusted
x.isTrusted = false

function test() {
    const markdown: vscode.MarkdownString = new vscode.MarkdownString(undefined, true);

    //ruleid: markdown-trusted
    markdown.isTrusted = true;
}