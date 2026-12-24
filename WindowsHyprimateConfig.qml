import qs.services
import qs.modules.settings.configs.windows

WindowsSubPage {
    id: page
    required property var extension
    title: Translation.tr("Hyprimate")

    HyprimateSection {
        extension: page.extension
    }
}
