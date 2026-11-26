PBNewPharoPlatform subclass: #HanoiUvPlatform
    instanceVariableNames: '' classVariableNames: '' package: 'Hanoi-Handout'!
PBNewPharoPipenvProcess subclass: #HanoiUvProcess
    instanceVariableNames: '' classVariableNames: '' package: 'Hanoi-Handout'!
!HanoiUvPlatform methodsFor: 'starting'!
ensureEnvironmentForApp: app
    | builder uv result paths windows executable separator |
    windows := Smalltalk os isWindows.
    executable := windows ifTrue: ['uv.exe'] ifFalse: ['uv'].
    separator := windows ifTrue: [';'] ifFalse: [':'].
    paths := ((Smalltalk os environment at: 'PATH' ifAbsent: ['']) substrings: separator)
        collect: [:dir | dir asFileReference / executable] as: OrderedCollection.
    paths add: FileLocator home / '.local' / 'bin' / executable.
    windows ifFalse: [
        paths add: '/opt/homebrew/bin/uv' asFileReference.
        paths add: '/usr/local/bin/uv' asFileReference ].
    uv := paths detect: [:f | f isFile] ifNone: [self error: 'Install uv first'].
    builder := GtExternalProcessBuilder new command: uv fullName;
        workingDirectory: app workingDirectory; args: #('sync' '--locked'); yourself.
    result := app processHandler process waitForProcessAsync: builder.
    result status isSuccess ifFalse: [self error: result stderr asString]
! !
!HanoiUvProcess methodsFor: 'starting'!
newExternalProcessBuilder
    | environment python |
    environment := self workingDirectory / '.venv'.
    python := Smalltalk os isWindows
        ifTrue: [environment / 'Scripts' / 'python.exe']
        ifFalse: [environment / 'bin' / 'python'].
    ^ GtExternalProcessBuilder new command: python fullName;
        workingDirectory: self workingDirectory; yourself
!
processArguments
    ^ super processArguments allButFirst: 2
! !
PBPythonHandler subclass: #HanoiUvHandler
    instanceVariableNames: '' classVariableNames: '' package: 'Hanoi-Handout'!
!HanoiUvHandler methodsFor: 'starting'!
platform
    ^ self application settings platform
!
initializeHandler
    process := self platform process: self application
! !
PBApplication subclass: #HanoiUvApplication
    instanceVariableNames: '' classVariableNames: '' package: 'Hanoi-Handout'!
!HanoiUvApplication methodsFor: 'starting'!
initializeHandlers
    super initializeHandlers.
    processHandler := HanoiUvHandler application: self
! !
LePythonApplicationGlobalStrategy subclass: #HanoiUvStrategy
    instanceVariableNames: '' classVariableNames: 'Apps' package: 'Hanoi-Handout'!
!HanoiUvStrategy methodsFor: 'starting'!
applicationServer
    | root |
    root := content database localStoreRootDirectory.
    Apps ifNil: [Apps := Dictionary new].
    ^ Apps at: root ifAbsentPut: [| p settings |
        p := HanoiUvPlatform new.
        p processStrategy: HanoiUvProcess.
        settings := p defaultSettings workingDirectory: root; yourself.
        HanoiUvApplication new initializeWith: settings; yourself]
!
applicationSettings
    ^ self applicationServer settings
! !
Object subclass: #HanoiUvHandoutTools
    instanceVariableNames: '' classVariableNames: '' package: 'Hanoi-Handout'!

!HanoiUvHandoutTools class methodsFor: 'handout'!
pythonEditorFor: aFile
    | pane |
    pane := aFile gtEditorView.
    (pane childNamed: #editor) styler: PythonParser gtStyler.
    ^ pane
!
editButtonFor: aSnippet file: filename
    | root |
    root := aSnippet database localStoreRootDirectory.
    (aSnippet page children select: [:each | each isKindOf: LePythonSnippet]) do: [:each |
        each coder pythonApplicationStrategy: ((Smalltalk globals at: #HanoiUvStrategy) new content: each) ].
    ^ BrButton new
        id: #editPart;
        aptitude: BrGlamorousButtonWithLabelAptitude new;
        label: 'Edit ', filename;
        action: [ :button | button phlow spawnTool: (GtPhlowExplicitTool new
            name: filename; stencil: [ self pythonEditorFor: root / filename ]) ]
! !

"Some Lepiter versions send deselectAll to the Element snippet's coder instead of its text editor."
((LeElementSnippetElement lookupSelector: #removeSelection) methodClass == LeTextualSnippetElement
    and: [ (GtSourceCoderElement canUnderstand: #deselectAll) not ]) ifTrue: [
    LeElementSnippetElement compile: 'removeSelection
    self editor ifNotNil: [ :editor |
        (editor isKindOf: GtSourceCoderElement)
            ifTrue: [ editor editor deselectAll ]
            ifFalse: [ super removeSelection ] ]' classified: '*Hanoi-Handout' ]!
