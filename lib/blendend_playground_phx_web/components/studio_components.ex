defmodule BlendendPlaygroundPhxWeb.StudioComponents do
  @moduledoc """
  Shared header, tab navigation, theme switcher, search form, and history bar
  components across Characters, Dictionary, and Swatches views.
  """
  use BlendendPlaygroundPhxWeb, :html

  attr :active_tab, :atom, required: true, values: [:fonts, :playground, :swatches]
  attr :title, :string, default: "Blendend PlayGround Phx"
  attr :subtitle, :string, default: "Blendend PlayGround Phx • Playground for blendend"
  attr :description, :string, default: nil

  slot :inner_block

  def studio_header(assigns) do
    ~H"""
    <header
      id={"studio-header-#{@active_tab}"}
      class="studio-header"
    >
      <div class="studio-topbar">
        <div class="topbar-actions">
          <nav class="studio-tabs" aria-label="Studio sections">
            <.link
              navigate={tab_path("/playground", @active_tab)}
              class="tab-link"
              aria-current={@active_tab == :playground && "page"}
            >
              <span>Playground</span>
            </.link>

            <.link
              navigate={tab_path("/fonts", @active_tab)}
              class="tab-link"
              aria-current={@active_tab == :fonts && "page"}
            >
              <span>Fonts</span>
            </.link>

            <.link
              navigate={tab_path("/swatches", @active_tab)}
              class="tab-link"
              aria-current={@active_tab == :swatches && "page"}
            >
              <span>Swatches</span>
            </.link>
          </nav>

          <.theme_switcher />
        </div>
      </div>

      {render_slot(@inner_block)}
    </header>
    """
  end

  def theme_switcher(assigns) do
    ~H"""
    <div class="theme-switcher" role="group" aria-label="Color theme">
      <button
        type="button"
        phx-click={JS.dispatch("phx:set-theme", detail: %{theme: "light"})}
        class="theme-btn"
        data-theme-option="light"
        title="Xuan Paper (Light)"
        aria-label="Xuan Paper (Light)"
      >
        <svg class="icon-sm" viewBox="0 0 20 20" fill="currentColor" aria-hidden="true">
          <path d="M10 2a.75.75 0 0 1 .75.75v1.5a.75.75 0 0 1-1.5 0v-1.5A.75.75 0 0 1 10 2Zm0 13a.75.75 0 0 1 .75.75v1.5a.75.75 0 0 1-1.5 0v-1.5A.75.75 0 0 1 10 15Zm8-5a.75.75 0 0 1-.75.75h-1.5a.75.75 0 0 1 0-1.5h1.5A.75.75 0 0 1 18 10ZM5 10a.75.75 0 0 1-.75.75h-1.5a.75.75 0 0 1 0-1.5h1.5A.75.75 0 0 1 5 10Zm10.657-5.657a.75.75 0 0 1 0 1.06l-1.06 1.061a.75.75 0 1 1-1.061-1.06l1.06-1.061a.75.75 0 0 1 1.061 0Zm-9.193 9.193a.75.75 0 0 1 0 1.06l-1.06 1.061a.75.75 0 0 1-1.061-1.06l1.06-1.061a.75.75 0 0 1 1.061 0Zm9.193 2.121a.75.75 0 0 1-1.06 0l-1.061-1.06a.75.75 0 0 1 1.06-1.061l1.061 1.06a.75.75 0 0 1 0 1.061ZM6.464 6.464a.75.75 0 0 1-1.06 0l-1.061-1.06a.75.75 0 0 1 1.06-1.061l1.061 1.06a.75.75 0 0 1 0 1.061ZM10 6.5a3.5 3.5 0 1 0 0 7 3.5 3.5 0 0 0 0-7Z" />
        </svg>
      </button>

      <button
        type="button"
        phx-click={JS.dispatch("phx:set-theme", detail: %{theme: "dark"})}
        class="theme-btn"
        data-theme-option="dark"
        title="Ink Stone (Dark)"
        aria-label="Ink Stone (Dark)"
      >
        <svg class="icon-sm" viewBox="0 0 20 20" fill="currentColor" aria-hidden="true">
          <path
            fill-rule="evenodd"
            d="M7.455 2.004a.75.75 0 0 1 .26.77 7 7 0 0 0 9.958 7.967.75.75 0 0 1 1.067.853A8.5 8.5 0 1 1 6.647 1.921a.75.75 0 0 1 .808.083Z"
            clip-rule="evenodd"
          />
        </svg>
      </button>

      <button
        type="button"
        phx-click={JS.dispatch("phx:set-theme", detail: %{theme: "system"})}
        class="theme-btn"
        data-theme-option="system"
        title="Match System Theme"
        aria-label="Match System Theme"
      >
        <svg class="icon-sm" viewBox="0 0 20 20" fill="currentColor" aria-hidden="true">
          <path
            fill-rule="evenodd"
            d="M2 4.25A2.25 2.25 0 0 1 4.25 2h11.5A2.25 2.25 0 0 1 18 4.25v8.5A2.25 2.25 0 0 1 15.75 15h-3.105a3.501 3.501 0 0 0 1.1 1.677A.75.75 0 0 1 13.26 18H6.74a.75.75 0 0 1-.484-1.323A3.501 3.501 0 0 0 7.355 15H4.25A2.25 2.25 0 0 1 2 12.75v-8.5Zm1.5 0a.75.75 0 0 1 .75-.75h11.5a.75.75 0 0 1 .75.75v7.5a.75.75 0 0 1-.75.75H4.25a.75.75 0 0 1-.75-.75v-7.5Z"
            clip-rule="evenodd"
          />
        </svg>
      </button>
    </div>
    """
  end

  defp tab_path("/fonts", _active_tab), do: "/fonts"
  defp tab_path("/playground", _active_tab), do: "/playground"
  defp tab_path("/swatches", _active_tab), do: "/swatches"

  defp tab_path(base, _active_tab), do: base
end
