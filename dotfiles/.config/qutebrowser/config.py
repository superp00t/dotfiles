# don't load settings from autoconfig.yml (set via :set)
config.load_autoconfig(False)

# dark theme for web pages
c.colors.webpage.darkmode.enabled = True
c.colors.webpage.preferred_color_scheme = 'dark'

# quit qutebrowser if this is the last tab
c.tabs.last_close = 'close'

# enable python-adblock library
c.content.blocking.enabled = True
c.content.blocking.method = "both"

# spoof useragent to avoid being discriminated against
# for using a chud browser
c.content.headers.user_agent = 'Mozilla/5.0 (X11; Linux x86_64; rv:161.0) Gecko/20100101 Firefox/161.0'

leaderkey = '<Space>'

# <leader>q | close tab
config.bind(leaderkey + 'q', 'tab-close')
