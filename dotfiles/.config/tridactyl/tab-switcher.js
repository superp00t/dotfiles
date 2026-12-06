window.show_tab_switcher = async () => {
  const tabs = (await browser.tabs.query({})).sort((a, b) => b.lastAccessed - a.lastAccessed);
  const res = await tri.native.run('"$HOME/.local/bin/tridactyl-ffw"',
    tabs.map(t => `${t.id}\t${t.title.replace(/\s+/g, " ")}`).join("\n"));
  const t = tabs.find(t => t.id === +res.content.trim().split("\n").pop());
  if (t) await Promise.all([
    browser.tabs.update(t.id, { active: true }),
    browser.windows.update(t.windowId, { focused: true }),
  ]);
};
