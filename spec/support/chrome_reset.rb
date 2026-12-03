# ponytail: Chrome 158 rejects the origin "*" that Capybara 3.40 passes to
# Storage.clearDataForOrigin on reset. Delete once a Capybara release fixes it.
module ChromeResetWithoutWildcardOrigin
  private

  def execute_cdp(cmd, params = {})
    return super("Network.clearBrowserCookies") if cmd == "Storage.clearDataForOrigin" && params[:origin] == "*"

    super
  end
end

Capybara::Selenium::Driver::ChromeDriver.prepend(ChromeResetWithoutWildcardOrigin)
