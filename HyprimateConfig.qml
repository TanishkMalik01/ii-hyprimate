import Quickshell.Io

JsonAdapter {
    property bool enable: false
    property bool showExperimental: false
    property string windowStyle: "swarm"
    property bool mashupEnabled: false
    property string mashupOpenStyle: "swarm"
    property string mashupCloseStyle: "smoke"
    property string mashupMoveStyle: "construction"
    property string mashupResizeStyle: "none"
    property bool openEnabled: true
    property bool closeEnabled: true
    property bool movementEnabled: false
    property bool workspaceMovement: false
    property bool duringWorkspaceSwitch: false

    // Swarm
    property string swarmSprite: "spider"
    property int swarmOpenDuration: 450
    property int swarmCloseDuration: 450
    property int swarmCount: 250
    property real swarmSpeed: 2600
    property real swarmStagger: 0.25
    property real swarmCohesion: 0.5
    property real swarmSeparation: 0.5
    property real swarmAgility: 0.5
    property real swarmSettling: 0.5
    property real swarmWander: 0.5
    property real swarmVariation: 0.5

    // Liquid
    property real liquidStrength: 0.65
    property real liquidViscosity: 0.75
    property real liquidElasticity: 0.5
    property real liquidMomentum: 0.5

    // Cloth
    property int clothOpenDuration: 900
    property int clothCloseDuration: 900
    property real clothStrength: 0.65
    property real clothFlutter: 0.5
    property real clothShading: 0.7
    property real clothShine: 0.0
    property real clothGravity: 1.0

    // Paper
    property string paperMoveStyle: "flutter"
    property string paperQuality: "adaptive"
    property real paperStiffness: 0.75
    property real paperCrumpliness: 0.6
    property real paperFoldDensity: 0.55
    property real paperShading: 0.7

    // Bubble
    property string bubbleShape: "pillow"
    property int bubbleCount: 140
    property real bubbleStrength: 0.65
    property real bubbleMicrobubbles: 0.5
    property real bubbleTrail: 0.5
    property real bubbleTransparency: 0.88

    // Smoke
    property real smokeStrength: 0.85
    property real smokeTurbulence: 0.65
    property real smokeTrail: 0.65
    property real smokeDensity: 1.0
    property string smokeDirection: "bottom"
    property string smokeOpenDirection: "inside"

    // Shred
    property int shredOpenDuration: 750
    property int shredCloseDuration: 900
    property int shredStrips: 24
    property real shredSpread: 0.6
    property real shredCurl: 0.65
    property real shredShading: 0.7
    property real shredGravity: 1.0

    // Burn
    property int burnOpenDuration: 750
    property int burnCloseDuration: 1050
    property real burnVariation: 0.85
    property string burnClosingStyle: "curl"
    property string burnDebrisDirection: "natural"
    property real burnEmberDensity: 0.65
    property real burnFragmentDensity: 0.55
    property real burnWindStrength: 100
    property real burnGravityStrength: 300

    // Construction
    property string constructionMoveVariant: "crew_carry"
    property real constructionWorkerSize: 1.0

    // Workspace transitions
    property bool workspaceEnabled: false
    property string workspaceStyle: "rotation"

    // Planet Hop
    property string planetLayout: "focused"
    property string planetWindowMode: "surface"
    property string planetOverlayMode: "fade"
    property int planetDuration: 800
    property real planetSize: 1.0
    property real planetSeparation: 4.0
    property bool planetStars: true
    property bool planetClouds: true
    property bool planetAtmosphere: true
    property bool planetLighting: true

    // Cube
    property string cubeVariant: "solid"
    property int cubeDuration: 600
    property real cubeZoom: 0.25
    property real cubeTilt: 0.0

    // Page Turn
    property string pageVariant: "curl"
    property int pageDuration: 650
    property real pageCurl: 0.55
    property real pageShadow: 0.65
    property real pageTilt: 0.25

    // Rotation
    property string rotationGapFill: "still"
    property int rotationDuration: 600
    property real rotationGapBlur: 0.0
    property bool rotationKeepOverlaysStatic: false

    // Lava
    property string lavaVariant: "crust_plates"
    property string lavaWindowBehavior: "melt_with_workspace"
    property real lavaViscosity: 0.72
    property real lavaCoolingRate: 0.8
    property real lavaCrustAmount: 0.68
    property real lavaGlowIntensity: 0.55
}
