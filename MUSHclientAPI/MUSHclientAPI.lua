---@meta MUSHclient 
---
---MUSHclient Lua API function library.

---@alias BSTR string
---@alias short integer
---@alias long integer
---@alias VARIANT string
---@alias VARIANT* string
---@alias BOOL boolean
---@alias void nil
---@alias double integer
---@alias float integer

miniwin = {}

---Action - what sort of rectangle to draw
miniwin.rect_frame = 1 -- Frame by a single pixel wide line in Colour1
miniwin.rect_fill = 2 -- Fill the entire rectangle by Colour1
miniwin.rect_invert = 3 -- InvertRect - the colour on the miniwindow inside that rectangle is inverted
miniwin.rect_3d_rect = 4 -- Draw a "3D-style" rectangle in two colours, a single pixel wide (Colour1 is top and left edge colour, Colour2 is bottom and right edge colour)
miniwin.rect_draw_edge = 5 -- Draw Edge (draws a 3d-style edge with optional fill)
miniwin.rect_flood_fill_border = 6 -- Flood Fill Border (fills to border specified by Colour1) - the filling commences at the pixel designated by Left, Top and continues until it runs out of pixels that colour. The fill colour is specified by Colour2.
miniwin.rect_flood_fill_surface = 7 -- Flood Fill Surface (fills while on surface specified by Colour1) - the filling commences at the pixel designated by Left, Top and continues until it is on pixels that colour. The fill colour is specified by Colour2.

---Colour1 - the colour to draw the rectangle in (or fill it). For Action 5, this must be one of:
miniwin.rect_edge_raised = 5
miniwin.rect_edge_etched = 6
miniwin.rect_edge_bump = 9
miniwin.rect_edge_sunken = 10

---Colour2 - the colour used by Action 4 for the bottom and right edge. Also it is the colour used for flood filling (Actions 6 and 7). For Action 5, this is:
miniwin.rect_edge_at_top_left = 3
miniwin.rect_edge_at_top_right = 6
miniwin.rect_edge_at_bottom_left = 9
miniwin.rect_edge_at_bottom_right = 12
miniwin.rect_edge_at_all = 15
miniwin.rect_diagonal_end_top_left = 19
miniwin.rect_diagonal_end_top_right = 22
miniwin.rect_diagonal_end_bottom_left = 25
miniwin.rect_diagonal_end_bottom_right = 28

---You can add in these additional constants to the Colour2 parameter (argument 8) for action 5 (rect_draw_edge):
miniwin.rect_option_fill_middle = 2048
miniwin.rect_option_softer_buttons = 4096
miniwin.rect_option_flat_borders = 16384
miniwin.rect_option_monochrom_borders = 32768

---You can use the following constants for the pen style:
miniwin.pen_solid = 0
miniwin.pen_dash = 1
miniwin.pen_dot = 2
miniwin.pen_dash_dot = 3
miniwin.pen_dash_dot_dot = 4
miniwin.pen_null = 5
miniwin.pen_inside_frame = 6

--- how lines join (eg. in polygons) (add this to the style)
miniwin.pen_join_round = 0
miniwin.pen_join_bevel = 4096
miniwin.pen_join_miter = 8192

--- how lines end (add this to the style)
miniwin.pen_endcap_round = 0
miniwin.pen_endcap_square = 256
miniwin.pen_endcap_flat = 512

---
---Add or modify an accelerator key (keystroke to command mapping)
---@param Key BSTR
---@param Send BSTR
---@return long
function Accelerator(Key, Send) end

---
---Activates the world window
---@return void
function Activate() end

---
---Returns the number of arrays
---@return long
function ArrayCount() end

---
---Broadcasts a message to all installed plugins
---@param Message long
---@param Text BSTR
---@return long
function BroadcastPlugin(Message, Text) end

---
---Closes a notepad window
---@param Title BSTR
---@param QuerySave BOOL
---@return long
function CloseNotepad(Title, QuerySave) end

---
---Find how many columns will be returned by an SQL statement
---@param DbName BSTR
---@return long
function DatabaseColumns(DbName) end

---
---Sends a chat message to a particular chat session
---@param ID long
---@param Message BSTR
---@param Emote BOOL
---@return long
function ChatID(ID, Message, Emote) end

---
---Activates the main MUSHclient window
---@return void
function ActivateClient() end

---
---Adds an alias
---@param AliasName BSTR
---@param MatchText BSTR
---@param ResponseText BSTR
---@param Flags long
---@param ScriptName BSTR
---@return long
function AddAlias(AliasName, MatchText, ResponseText, Flags, ScriptName) end

---
---Deletes a key/value pair from an array
---@param Name BSTR
---@param Key BSTR
---@return long
function ArrayDeleteKey(Name, Key) end

---
---Enables or disables a trigger
---@param TriggerName BSTR
---@param Enabled BOOL
---@return long
function EnableTrigger(TriggerName, Enabled) end

---
---Activates a notepad window
---@param Title BSTR
---@return boolean
function ActivateNotepad(Title) end

---
---Accepts incoming chat calls
---@param Port short
---@return long
function ChatAcceptCalls(Port) end

---
---Adds a mapping direction to the auto-map sequence
---@param Direction BSTR
---@param Reverse BSTR
---@return long
function AddToMapper(Direction, Reverse) end

---
---Enables/disables a group of timers
---@param GroupName BSTR
---@param Enabled BOOL
---@return long
function EnableTimerGroup(GroupName, Enabled) end

---
---Sets the RGB value for the text of a custom colour
---@param WhichColour short
---@return long
function CustomColourText(WhichColour) end

---
---Deletes a timer
---@param TimerName BSTR
---@return long
function DeleteTimer(TimerName) end

---
---Calls a zChat chat server (makes an outgoing call)
---@param Server BSTR
---@param Port long
---@return long
function ChatCallzChat(Server, Port) end

---
---Changes the MUSHclient working directory
---@param Path BSTR
---@return long
function ChangeDir(Path) end

---
---Enables/disables a group of triggers
---@param GroupName BSTR
---@param Enabled BOOL
---@return long
function EnableTriggerGroup(GroupName, Enabled) end

---
---Gets details about an alias
---@param AliasName BSTR
---@param InfoType short
---@return VARIANT
function GetAliasInfo(AliasName, InfoType) end

---
---Converts a MUSHclient script error code into an human-readable description
---@param Code long
---@return BSTR
function ErrorDesc(Code) end

---
---Flushes the log file to disk
---@return long
function FlushLog() end

---
---Gets the list of aliases
---@return VARIANT
function GetAliasList() end

---
---Returns a single field from an SQL database
---@param Name BSTR
---@param Sql BSTR
---@return VARIANT
function DatabaseGetField(Name, Sql) end

---
---Returns a count of the changes to the database by the most recent SQL statement
---@param DbName BSTR
---@return long
function DatabaseChanges(DbName) end

---
---Gets the value of a global configuration option
---@param OptionName BSTR
---@return VARIANT
function GetGlobalOption(OptionName) end

---
---Return a table of all the columns returned by an SQL statement
---@param DbName BSTR
---@return VARIANT
function DatabaseColumnNames(DbName) end

---
---Displays debugging information about the world
---@param Command BSTR
---@return VARIANT
function Debug(Command) end

---
---Gets value of a named world option, as loaded from the world file
---@param OptionName BSTR
---@return VARIANT
function GetLoadedValue(OptionName) end

---
---Clears some recent lines from the output window.
---@param Count long
---@return void
function DeleteLines(Count) end

---
---Add or modify an accelerator key - with "Send To" parameter
---@param Key BSTR
---@param Send BSTR
---@param SendTo short
---@return long
function AcceleratorTo(Key, Send, SendTo) end

---
---Gets details about a specified line in the output window
---@param LineNumber long
---@param InfoType short
---@return VARIANT
function GetLineInfo(LineNumber, InfoType) end

---
---Gets the style for notes
---@return short
function GetNoteStyle() end

---
---Returns the mapping for how a particular colour will be displayed
---@param Which long
---@return long
function GetMapColour(Which) end

---
---Deletes a trigger
---@param TriggerName BSTR
---@return long
function DeleteTrigger(TriggerName) end

---
---Deletes all temporary timers
---@return long
function DeleteTemporaryTimers() end

---
---Adds a custom font for use by MUSHclient
---@param PathName BSTR
---@return long
function AddFont(PathName) end

---
---Clears an array
---@param Name BSTR
---@return long
function ArrayClear(Name) end

---
---Adds a one-shot, temporary speedwalk timer - simplified interface
---@param Seconds long
---@param SendText BSTR
---@return long
function DoAfterSpeedWalk(Seconds, SendText) end

---
---Exports values from an array into a single string
---@param Name BSTR
---@param Delimiter BSTR
---@return VARIANT
function ArrayExport(Name, Delimiter) end

---
---Exports keys from an array into a single string
---@param Name BSTR
---@param Delimiter BSTR
---@return VARIANT
function ArrayExportKeys(Name, Delimiter) end

---
---Gets the list of chat sessions
---@return VARIANT
function GetChatList() end

---
---Gets the value of a chat session option
---@param ID long
---@param OptionName BSTR
---@return VARIANT
function GetChatOption(ID, OptionName) end

---
---Gets the list of all the keys in an array
---@param Name BSTR
---@return VARIANT
function ArrayListKeys(Name) end

---
---Fixes up text for writing as HTML
---@param StringToConvert BSTR
---@return BSTR
function FixupHTML(StringToConvert) end

---
---Get information about a chat connection
---@param ChatID long
---@param InfoType short
---@return VARIANT
function GetChatInfo(ChatID, InfoType) end

---
---Gets one item from the auto-map sequence
---@param Item long
---@return VARIANT
function GetMappingItem(Item) end

---
---Calls a chat server (makes an outgoing call) using the MudMaster chat protocol
---@param Server BSTR
---@param Port long
---@return long
function ChatCall(Server, Port) end

---
---Takes a base-64 encoded string and decodes it.
---@param Text BSTR
---@return VARIANT
function Base64Decode(Text) end

---
---Tests to see if the specified array key exists
---@param Name BSTR
---@param Key BSTR
---@return boolean
function ArrayKeyExists(Name, Key) end

---
---Returns a count of the total changes to the database
---@param DbName BSTR
---@return long
function DatabaseTotalChanges(DbName) end

---
---Stops a file transfer in progress to that chat user
---@param ID long
---@return long
function ChatStopFileTransfer(ID) end

---
---Returns the last line of the selection in the output window
---@return long
function GetSelectionEndLine() end

---
---Returns the amount of time spent in script routines
---@return double
function GetScriptTime() end

---
---Returns the speedwalk string generated by the auto-mapper.
---@return VARIANT
function GetMappingString() end

---
---Returns the number of elements in a specified array
---@param Name BSTR
---@return long
function ArraySize(Name) end

---
---Returns the starting column of the selection in the output window
---@return long
function GetSelectionStartColumn() end

---
---Deletes an array
---@param Name BSTR
---@return long
function ArrayDelete(Name) end

---
---Adds a word to the user spell check dictionary
---@param OriginalWord BSTR
---@param ActionCode BSTR
---@param ReplacementWord BSTR
---@return long
function AddSpellCheckWord(OriginalWord, ActionCode, ReplacementWord) end

---
---Resets a previously-prepared SQL statement to the start
---@param DbName BSTR
---@return long
function DatabaseReset(DbName) end

---
---Assembles a block of text from recent MUD output
---@param Count long
---@return BSTR
function GetRecentLines(Count) end

---
---Changes your chat name
---@param NewName BSTR
---@return long
function ChatNameChange(NewName) end

---
---Disconnects a current chat call
---@param ID long
---@return long
function ChatDisconnect(ID) end

---
---Gets the list of variables
---@return VARIANT
function GetVariableList() end

---
---Sets of clears a bookmark on the nominated line
---@param LineNumber long
---@param Set BOOL
---@return void
function Bookmark(LineNumber, Set) end

---
---Pastes the clipboard contents to every connected person
---@return long
function ChatPasteEverybody() end

---
---Finalizes (wraps up) a previously-prepared SQL statement
---@param DbName BSTR
---@return long
function DatabaseFinalize(DbName) end

---
---Sends a message to the output window in specified colours - not terminated by a newline
---@param TextColour BSTR
---@param BackgroundColour BSTR
---@param Text BSTR
---@return void
function ColourTell(TextColour, BackgroundColour, Text) end

---
---Gets/sets the RGB colour for one of the 8 ANSI bold colours
---@param WhichColour short
---@return long
function BoldColour(WhichColour) end

---
---Deletes all temporary aliases
---@return long
function DeleteTemporaryAliases() end

---
---Sends a chat message to every connected chat user in the specified group
---@param Group BSTR
---@param Message BSTR
---@param Emote BOOL
---@return long
function ChatGroup(Group, Message, Emote) end

---
---Gets the list of world alphanumeric options
---@return VARIANT
function GetAlphaOptionList() end

---
---Returns an English string describing the most recent SQL error
---@param DbName BSTR
---@return BSTR
function DatabaseError(DbName) end

---
---Deletes a variable
---@param VariableName BSTR
---@return long
function DeleteVariable(VariableName) end

---
---Gets the clipboard contents
---@return BSTR
function GetClipboard() end

---
---Returns the number of bytes received from the world
---@return long
function GetReceivedBytes() end

---
---Flashes the MUSHclient icon on the Windows taskbar
---@return void
function FlashIcon() end

---
---Sends a ping message to the specified chat user
---@param ID long
---@return long
function ChatPing(ID) end

---
---Find the name of a specified column returned by an SQL statement
---@param DbName BSTR
---@param Column long
---@return BSTR
function DatabaseColumnName(DbName, Column) end

---
---Stops this world from accepting chat calls
---@return void
function ChatStopAcceptingCalls() end

---
---Gets a list of installed plugins.
---@return VARIANT[]
function GetPluginList() end

---
---Produces a hash (checksum) of a specified piece of text
---@param Text BSTR
---@return BSTR
function Hash(Text) end

---
---Sends a message to the MUD
---@param Message BSTR
---@return long
function Send(Message) end

---
---Returns the 24-character ID of the current plugin
---@return BSTR
function GetPluginID() end

---
---Disconnects the world from the MUD server
---@return long
function Disconnect() end

---
---Adds a comment to the auto-map sequence
---@param Comment BSTR
---@return long
function AddMapperComment(Comment) end

---
---Gets an object reference to the named world
---@param WorldName BSTR
---@return IDispatch*
function GetWorld(WorldName) end

---
---Gets the list of aliases in a specified plugin
---@param PluginID BSTR
---@return VARIANT
function GetPluginAliasList(PluginID) end

---
---Deletes an alias
---@param AliasName BSTR
---@return long
function DeleteAlias(AliasName) end

---
---Loads in a file for generating character names
---@param FileName BSTR
---@return long
function ReadNamesFile(FileName) end

---
---Gets/sets the RGB colour for one of the 8 ANSI normal colours
---@param WhichColour short
---@return long
function NormalColour(WhichColour) end

---
---Enables or disables an alias
---@param AliasName BSTR
---@param Enabled BOOL
---@return long
function EnableAlias(AliasName, Enabled) end

---
---Sends a message to the MUD and saves it in the command history buffer
---@param Message BSTR
---@return long
function SendPush(Message) end

---
---Sends a "request connections" message to the specified chat user
---@param ID long
---@return long
function ChatRequestConnections(ID) end

---
---Returns the contents of an SQL column, as text, float, integer, or null
---@param DbName BSTR
---@param Column long
---@return VARIANT
function DatabaseColumnValue(DbName, Column) end

---
---Make a note in the output window from text with ANSI colour codes imbedded
---@param Text BSTR
---@return void
function AnsiNote(Text) end

---
---Gets details about a specified plugin
---@param PluginID BSTR
---@param InfoType short
---@return VARIANT
function GetPluginInfo(PluginID, InfoType) end

---
---Gets a count of the number of items in the auto-map sequence
---@return long
function GetMappingCount() end

---
---Reverses a speed walk string
---@param SpeedWalkString BSTR
---@return BSTR
function ReverseSpeedwalk(SpeedWalkString) end

---
---Converts a named colour to a RGB colour code.
---@param Name BSTR
---@return long
function ColourNameToRGB(Name) end

---
---Replaces text in a notepad window
---@param Title BSTR
---@param Contents BSTR
---@return boolean
function ReplaceNotepad(Title, Contents) end

---
---Gets the world's notes
---@return BSTR
function GetNotes() end

---
---Returns selected system information from Windows
---@param Index long
---@return long
function GetSystemMetrics(Index) end

---
---Gets the contents of a variable belonging to a plugin
---@param PluginID BSTR
---@param VariableName BSTR
---@return VARIANT
function GetPluginVariable(PluginID, VariableName) end

---
---Returns a variant array which is a list of queued commands
---@return VARIANT
function GetQueue() end

---
---Gets details about a specified style run for a specified line in the output window
---@param LineNumber long
---@param StyleNumber long
---@param InfoType short
---@return VARIANT
function GetStyleInfo(LineNumber, StyleNumber, InfoType) end

---
---Gets the value of a named alias option
---@param AliasName BSTR
---@param OptionName BSTR
---@return VARIANT
function GetAliasOption(AliasName, OptionName) end

---
---Connects the world to the MUD server
---@return long
function Connect() end

---
---Sends a note to the output window
---@param Message BSTR
---@return void
function Note(Message) end

---
---Gets the list of timers
---@return VARIANT
function GetTimerList() end

---
---Gets details about a named trigger
---@param TriggerName BSTR
---@param InfoType short
---@return VARIANT
function GetTriggerInfo(TriggerName, InfoType) end

---
---Sets the clipboard contents
---@param Text BSTR
---@return void
function SetClipboard(Text) end

---
---Sets value of a named world option
---@param OptionName BSTR
---@param Value long
---@return long
function SetOption(OptionName, Value) end

---
---Gets the list of world options
---@return VARIANT
function GetOptionList() end

---
---Gets the list of timers in a specified plugin
---@param PluginID BSTR
---@return VARIANT
function GetPluginTimerList(PluginID) end

---
---Returns the position and size of the current world window
---@return BSTR
function GetWorldWindowPosition() end

---
---Sets the number of "unseen lines" for this world
---@param Counter long
---@return void
function SetUnseenLines(Counter) end

---
---Sends a message to the MUD immediately, bypassing the speedwalk queue
---@param Message BSTR
---@return long
function SendImmediate(Message) end

---
---Sets the notes for the world.
---@param Message BSTR
---@return void
function SetNotes(Message) end

---
---Gets the value of a named trigger option for a specified plugin
---@param PluginID BSTR
---@param TriggerName BSTR
---@param OptionName BSTR
---@return VARIANT
function GetPluginTriggerOption(PluginID, TriggerName, OptionName) end

---
---Sends a chat message to a particular person
---@param Who BSTR
---@param Message BSTR
---@param Emote BOOL
---@return long
function ChatPersonal(Who, Message, Emote) end

---
---Returns the type of data in an SQL column
---@param DbName BSTR
---@param Column long
---@return long
function DatabaseColumnType(DbName, Column) end

---
---Forces an immediate redraw for all windows for this world
---@return void
function Repaint() end

---
---Tests to see if a timer exists
---@param TimerName BSTR
---@return long
function IsTimer(TimerName) end

---
---Sets the colour of the foreground (text color) for the info bar
---@param Name BSTR
---@return void
function InfoColour(Name) end

---
---Move and resize the specified notepad window
---@param Title BSTR
---@param Left long
---@param Top long
---@param Width long
---@param Height long
---@return long
function MoveNotepadWindow(Title, Left, Top, Width, Height) end

---
---Move and resize a specific world window
---@param Left long
---@param Top long
---@param Width long
---@param Height long
---@param Which short
---@return void
function MoveWorldWindowX(Left, Top, Width, Height, Which) end

---
---Exports a world item in XML format
---@param Type short
---@param Name BSTR
---@return BSTR
function ExportXML(Type, Name) end

---
---Returns a list of IP addresses that correspond to a host name on the Internet
---@param HostName BSTR
---@return VARIANT
function GetHostAddress(HostName) end

---
---Adds text to the "info" tool bar
---@param Message BSTR
---@return void
function Info(Message) end

---
---Returns information about an image
---@param WindowName BSTR
---@param ImageId BSTR
---@param InfoType long
---@return VARIANT
function WindowImageInfo(WindowName, ImageId, InfoType) end

---
---Returns the most recently automatically allocated database key
---@param DbName BSTR
---@return BSTR
function DatabaseLastInsertRowid(DbName) end

---
---Returns the position and size of the main MUSHclient window
---@return BSTR
function GetMainWindowPosition() end

---
---Sets the transparency of the main MUSHclient window under Windows XP
---@param Key long
---@param Amount short
---@return boolean
function Transparency(Key, Amount) end

---
---Creates an image from another miniwindow
---@param WindowName BSTR
---@param ImageId BSTR
---@param SourceWindow BSTR
---@return long
function WindowImageFromWindow(WindowName, ImageId, SourceWindow) end

---
---Sets the background colour for the info bar
---@param Name BSTR
---@return void
function InfoBackground(Name) end

---
---Tests to see if a log file is open
---@return boolean
function IsLogOpen() end

---
---Gets value of a named world option
---@param OptionName BSTR
---@return long
function GetOption(OptionName) end

---
---List defined accelerators
---@return VARIANT
function AcceleratorList() end

---
---Sends a packet over the network using the UDP protocol
---@param IP BSTR
---@param Port short
---@param Text BSTR
---@return long
function UdpSend(IP, Port, Text) end

---
---Unloads an installed plugin
---@param PluginID BSTR
---@return long
function UnloadPlugin(PluginID) end

---
---Draws the alpha channel of an image into a miniwindow
---@param WindowName BSTR
---@param ImageId BSTR
---@param Left long
---@param Top long
---@param Right long
---@param Bottom long
---@param SrcLeft long
---@param SrcTop long
---@return long
function WindowGetImageAlpha(WindowName, ImageId, Left, Top, Right, Bottom, SrcLeft, SrcTop) end

---
---Gets the value of a named timer option for a specified plugin
---@param PluginID BSTR
---@param TimerName BSTR
---@param OptionName BSTR
---@return VARIANT
function GetPluginTimerOption(PluginID, TimerName, OptionName) end

---
---Plays a sound using DirectSound
---@param Buffer short
---@param FileName BSTR
---@param Loop BOOL
---@param Volume double
---@param Pan double
---@return long
function PlaySound(Buffer, FileName, Loop, Volume, Pan) end

---
---Pastes text into the command window, replacing the current selection
---@param Text BSTR
---@return BSTR
function PasteCommand(Text) end

---
---Reloads an installed plugin
---@param PluginID BSTR
---@return long
function ReloadPlugin(PluginID) end

---
---Discards the speed walk queue
---@return long
function DiscardQueue() end

---
---Gets the current value of a named world option
---@param OptionName BSTR
---@return VARIANT
function GetCurrentValue(OptionName) end

---
---Returns the Levenshtein Edit Distance between two words
---@param Source BSTR
---@param Target BSTR
---@return long
function EditDistance(Source, Target) end

---
---Draws a rectangle in a miniwindow
---@param WindowName BSTR
---@param Action short
---@param Left long
---@param Top long
---@param Right long
---@param Bottom long
---@param Colour1 long
---@param Colour2 long
---@return long
function WindowRectOp(WindowName, Action, Left, Top, Right, Bottom, Colour1, Colour2) end

---
---Set the height of the command (input) window
---@param Height short
---@return long
function SetCommandWindowHeight(Height) end

---
---Enables/disables a group of triggers, aliases and timers
---@param GroupName BSTR
---@param Enabled BOOL
---@return long
function EnableGroup(GroupName, Enabled) end

---
---Changes the shape of the mouse cursor
---@param Cursor long
---@return long
function SetCursor(Cursor) end

---
---Enables or disables the auto-mapper
---@param Enabled boolean
---@return void
function EnableMapping(Enabled) end

---
---Changes the font, font size and style for text on the info bar
---@param FontName BSTR
---@param Size short
---@param Style short
---@return void
function InfoFont(FontName, Size, Style) end

---
---Checks if a plugin supports a particular routine
---@param PluginID BSTR
---@param Routine BSTR
---@return long
function PluginSupports(PluginID, Routine) end

---
---Sets the world window title
---@param Title BSTR
---@return void
function SetTitle(Title) end

---
---Clears all text from the info bar
---@return void
function InfoClear() end

---
---Chooses which custom colour will be used for world notes.
---@param colour short
function NoteColour(colour) end

---
---Creates a hyperlink in the output window
---@param Action BSTR
---@param Text BSTR
---@param Hint BSTR
---@param TextColour BSTR
---@param BackColour BSTR
---@param URL BOOL
---@return void
function Hyperlink(Action, Text, Hint, TextColour, BackColour, URL) end

---
---Sets the background colour of the overall MUSHclient frame
---@param Colour long
---@return void
function SetFrameBackgroundColour(Colour) end

---
---Returns some or all commands from the command history
---@param Count long
---@return VARIANT
function GetCommandList(Count) end

---
---Chooses which RGB colour will be used for world notes - text colour
---@param colour long
function NoteColourFore(colour) end

---
---Writes to the log file
---@param Message BSTR
---@return long
function WriteLog(Message) end

---
---Saves a notepad window to disk
---@param Title BSTR
---@param FileName BSTR
---@param ReplaceExisting BOOL
---@return long
function SaveNotepad(Title, FileName, ReplaceExisting) end

---
---Sets the style for notes
---@param Style short
---@return void
function NoteStyle(Style) end

---
---Draws a horizontal rule in the output window
---@return void
function NoteHr() end

---
---Sets a background colour for the output window
---@param Colour long
---@return long
function SetBackgroundColour(Colour) end

---
---Tests to see if the world is connected to the MUD server
---@return boolean
function IsConnected() end

---
---Creates a unique ID for general use, or for making Plugin IDs
---@return BSTR
function GetUniqueID() end

---
---Creates a miniwindow
---@param WindowName BSTR
---@param Left long
---@param Top long
---@param Width long
---@param Height long
---@param Position short
---@param Flags long
---@param BackgroundColour long
---@return long
function WindowCreate(WindowName, Left, Top, Width, Height, Position, Flags, BackgroundColour) end

---
---A flag to indicate whether we backtracks are removed during mapping
---@class world
---@field RemoveMapReverses boolean

---
---Gets the length of the text in a notepad window
---@param Title BSTR
---@return long
function GetNotepadLength(Title) end

---
---Creates an image in a miniwindow
---@param WindowName BSTR
---@param ImageId BSTR
---@param Row8 long
---@param Row7 long
---@param Row6 long
---@param Row5 long
---@param Row4 long
---@param Row3 long
---@param Row2 long
---@param Row1 long
---@return long
function WindowCreateImage(WindowName, ImageId, Row8, Row7, Row6, Row5, Row4, Row3, Row2, Row1) end

---
---Gets the text from a notepad window
---@param Title BSTR
---@return BSTR
function GetNotepadText(Title) end

---
---Queues a command for sending at the "speed walk" rate.
---@param Message BSTR
---@param Echo boolean
---@return long
function Queue(Message, Echo) end

---
---Gets the status of a sound started by PlaySound
---@param Buffer short
---@return long
function GetSoundStatus(Buffer) end

---
---Gets the list of open notepads - returning their titles
---@param All boolean
---@return VARIANT
function GetNotepadList(All) end

---
---Creates a notepad and sends text to it
---@param Title BSTR
---@param Contents BSTR
---@return boolean
function SendToNotepad(Title, Contents) end

---
---Gets the name of a custom colour
---@param WhichColour short
---@return BSTR
function GetCustomColourName(WhichColour) end

---
---Returns information about a hotspot
---@param WindowName BSTR
---@param HotspotId BSTR
---@param InfoType long
---@return VARIANT
function WindowHotspotInfo(WindowName, HotspotId, InfoType) end

---
---Saves the state of the current plugin
---@return long
function SaveState() end

---
---Returns information about a miniwindow
---@param WindowName BSTR
---@param InfoType long
---@return VARIANT
function WindowInfo(WindowName, InfoType) end

---
---Moves a miniwindow
---@param WindowName BSTR
---@param Left long
---@param Top long
---@param Position short
---@param Flags long
---@return long
function WindowPosition(WindowName, Left, Top, Position, Flags) end

---
---Returns a list of the internal MUSHclient command names
---@return VARIANT
function GetInternalCommandsList() end

---
---Sends a low-level packet of data to the MUD
---@param Packet BSTR
---@return long
function SendPkt(Packet) end

---
---Replaces one substring with another
---@param Source BSTR
---@param SearchFor BSTR
---@param ReplaceWith BSTR
---@param Multiple boolean
---@return BSTR
function Replace(Source, SearchFor, ReplaceWith, Multiple) end

---
---Resets the time elapsed shown on the status bar
---@return void
function ResetStatusTime() end

---
---Turns pause mode on or off
---@param Flag BOOL
---@return void
function Pause(Flag) end

---
---Selects (highlights) the current command in the command window
---@return void
function SelectCommand() end

---
---Calls a routine in a plugin
---@param PluginID BSTR
---@param Routine BSTR
---@param Argument BSTR
---@return long
function CallPlugin(PluginID, Routine, Argument) end

---
---Moves a hotspot in a miniwindow
---@param WindowName BSTR
---@param HotspotId BSTR
---@param Left long
---@param Top long
---@param Right long
---@param Bottom long
---@return long
function WindowMoveHotspot(WindowName, HotspotId, Left, Top, Right, Bottom) end

---
---Resizes a miniwindow
---@param WindowName BSTR
---@param Width long
---@param Height long
---@param BackgroundColour long
---@return long
function WindowResize(WindowName, Width, Height, BackgroundColour) end

---
---Removes backtracks from a speed walk string
---@param Path BSTR
---@return BSTR
function RemoveBacktracks(Path) end

---
---Merges an image into a miniwindow based on an alpha mask
---@param WindowName BSTR
---@param ImageId BSTR
---@param MaskId BSTR
---@param Left long
---@param Top long
---@param Right long
---@param Bottom long
---@param Mode short
---@param Opacity double
---@param SrcLeft long
---@param SrcTop long
---@param SrcRight long
---@param SrcBottom long
---@return long
function WindowMergeImageAlpha(WindowName, ImageId, MaskId, Left, Top, Right, Bottom, Mode, Opacity, SrcLeft, SrcTop, SrcRight, SrcBottom) end

---
---Chooses which RGB colour name will be used for world notes - text and background
---@param Foreground BSTR
---@param Background BSTR
---@return void
function NoteColourName(Foreground, Background) end

---
---Tests to see if a trigger exists
---@param TriggerName BSTR
---@return long
function IsTrigger(TriggerName) end

---
---Gets the value of a named alias option for a specified plugin
---@param PluginID BSTR
---@param AliasName BSTR
---@param OptionName BSTR
---@return VARIANT
function GetPluginAliasOption(PluginID, AliasName, OptionName) end

---
---Sets the status line text
---@param Message BSTR
---@return void
function SetStatus(Message) end

---
---Sets the value of a chat session option
---@param ID long
---@param OptionName BSTR
---@param Value BSTR
---@return long
function SetChatOption(ID, OptionName, Value) end

---
---Draws text into a miniwindow
---@param WindowName BSTR
---@param FontId BSTR
---@param Text BSTR
---@param Left long
---@param Top long
---@param Right long
---@param Bottom long
---@param Colour long
---@param Unicode? BOOL
---@return long
function WindowText(WindowName, FontId, Text, Left, Top, Right, Bottom, Colour, Unicode) end

---
---Sets a foreground image for the output window
---@param FileName BSTR
---@param Mode short
---@return long
function SetForegroundImage(FileName, Mode) end

---
---Selects specified columns in the command window
---@param First long
---@param Last long
---@return long
function SetCommandSelection(First, Last) end

---
---Sends text to the command window
---@param Message BSTR
---@return long
function SetCommand(Message) end

---
---Seed the Mersenne Twister pseudo-random number generator
---@param Seed long
---@return void
function MtSrand(Seed) end

---
---Returns the host name that corresponds to an IP address on the Internet
---@param IPaddress BSTR
---@return BSTR
function GetHostName(IPaddress) end

---
---Chooses which RGB colour will be used for world notes - background colour
---@class world
---@field NoteColourBack long

---
---Adds a scroll-wheel handler to a miniwindow hotspot
---@param WindowName BSTR
---@param HotspotId BSTR
---@param MoveCallback BSTR
---@return long
function WindowScrollwheelHandler(WindowName, HotspotId, MoveCallback) end

---
---Converts an RGB colour code to its equivalent name
---@param Colour long
---@return BSTR
function RGBColourToName(Colour) end

---
---Returns the position and size of the specified notepad window
---@param Title BSTR
---@return BSTR
function GetNotepadWindowPosition(Title) end

---
---Resets the cached IP address of the world and proxy server
---@return void
function ResetIP() end

---
---Returns an array of all the UDP ports in use by this world
---@return VARIANT
function UdpPortList() end

---
---Translate German umluat sequences
---@param Text BSTR
---@return BSTR
function TranslateGerman(Text) end

---
---Blends an image into a miniwindow, using a specified blending mode
---@param WindowName BSTR
---@param ImageId BSTR
---@param Left long
---@param Top long
---@param Right long
---@param Bottom long
---@param Mode short
---@param Opacity double
---@param SrcLeft long
---@param SrcTop long
---@param SrcRight long
---@param SrcBottom long
---@return long
function WindowBlendImage(WindowName, ImageId, Left, Top, Right, Bottom, Mode, Opacity, SrcLeft, SrcTop, SrcRight, SrcBottom) end

---
---Changes the save method for this notepad window
---@param Title BSTR
---@param Method short
---@return boolean
function NotepadSaveMethod(Title, Method) end

---
---Listens for incoming packets using the UDP protocol
---@param IP BSTR
---@param Port short
---@param Script BSTR
---@return long
function UdpListen(IP, Port, Script) end

---
---Saves world configuration.
---@param Name BSTR
---@return boolean
function Save(Name) end

---
---Resets a named timer
---@param TimerName BSTR
---@return long
function ResetTimer(TimerName) end

---
---Sets or clears the "document has changed" flag
---@param ChangedFlag BOOL
---@return void
function SetChanged(ChangedFlag) end

---
---Sends a message to the MUD without echoing in the output window
---@param Message BSTR
---@return long
function SendNoEcho(Message) end

---
---Sets the value of a named timer option
---@param TimerName BSTR
---@param OptionName BSTR
---@param Value BSTR
---@return long
function SetTimerOption(TimerName, OptionName, Value) end

---
---Specifies the size of the rectangle in which text is displayed in the output window.
---@param Left long
---@param Top long
---@param Right long
---@param Bottom long
---@param BorderOffset long
---@param BorderColour long
---@param BorderWidth long
---@param OutsideFillColour long
---@param OutsideFillStyle long
---@return long
function TextRectangle(Left, Top, Right, Bottom, BorderOffset, BorderColour, BorderWidth, OutsideFillColour, OutsideFillStyle) end

---
---Sets a selection range in the output window
---@param StartLine long
---@param EndLine long
---@param StartColumn long
---@param EndColumn long
---@return void
function SetSelection(StartLine, EndLine, StartColumn, EndColumn) end

---
---Starts sending a file to the specified chat user
---@param ID long
---@param FileName BSTR
---@return long
function ChatSendFile(ID, FileName) end

---
---Draws a Bézier curve in a miniwindow
---@param WindowName BSTR
---@param Points BSTR
---@param PenColour long
---@param PenStyle long
---@param PenWidth long
---@return long
function WindowBezier(WindowName, Points, PenColour, PenStyle, PenWidth) end

---
---Sets value of a named world alphanumeric option
---@param OptionName BSTR
---@param Value BSTR
---@return long
function SetAlphaOption(OptionName, Value) end

---
---Sends a message to the MUD with various options
---@param Message BSTR
---@param Echo BOOL
---@param Queue BOOL
---@param Log BOOL
---@param History BOOL
---@return long
function SendSpecial(Message, Echo, Queue, Log, History) end

---
---Creates a pop-up menu inside a miniwindow
---@param WindowName BSTR
---@param Left long
---@param Top long
---@param Items BSTR
---@return BSTR
function WindowMenu(WindowName, Left, Top, Items) end

---
---Draws a polygon in a miniwindow
---@param WindowName BSTR
---@param Points BSTR
---@param PenColour long
---@param PenStyle long
---@param PenWidth long
---@param BrushColour long
---@param BrushStyle long
---@param Close BOOL
---@param Winding BOOL
---@return long
function WindowPolygon(WindowName, Points, PenColour, PenStyle, PenWidth, BrushColour, BrushStyle, Close, Winding) end

---
---Sets the font for the input window
---@param FontName BSTR
---@param PointSize short
---@param Weight short
---@param Italic boolean
---@return void
function SetInputFont(FontName, PointSize, Weight, Italic) end

---
---Draws an ellipse, rectangle or round rectangle, filled with an image
---@param WindowName BSTR
---@param Action short
---@param Left long
---@param Top long
---@param Right long
---@param Bottom long
---@param PenColour long
---@param PenStyle long
---@param PenWidth long
---@param BrushColour long
---@param ImageId BSTR
---@param EllipseWidth long
---@param EllipseHeight long
---@return long
function WindowImageOp(WindowName, Action, Left, Top, Right, Bottom, PenColour, PenStyle, PenWidth, BrushColour, ImageId, EllipseWidth, EllipseHeight) end

---
---Sets the name of a custom colour
---@param WhichColour short
---@param Name BSTR
---@return long
function SetCustomColourName(WhichColour, Name) end

---
---Stops trigger evaluation
---@param AllPlugins BOOL
---@return void
function StopEvaluatingTriggers(AllPlugins) end

---
---Sets the value of a named alias option
---@param AliasName BSTR
---@param OptionName BSTR
---@param Value BSTR
---@return long
function SetAliasOption(AliasName, OptionName, Value) end

---
---Gets details about a named trigger
---@param TriggerName BSTR
---@param MatchText VARIANT
---@param ResponseText VARIANT
---@param Flags VARIANT
---@param Colour VARIANT
---@param Wildcard VARIANT
---@param SoundFileName VARIANT
---@param ScriptName VARIANT
---@return long
function GetTrigger(TriggerName, MatchText, ResponseText, Flags, Colour, Wildcard, SoundFileName, ScriptName) end

---
---Shows or hides a miniwindow
---@param WindowName BSTR
---@param Show BOOL
---@return long
function WindowShow(WindowName, Show) end

---
---Sets a background image for the output window
---@param FileName BSTR
---@param Mode short
---@return long
function SetBackgroundImage(FileName, Mode) end

---
---Adds a hotspot  to a miniwindow
---@param WindowName BSTR
---@param HotspotId BSTR
---@param Left long
---@param Top long
---@param Right long
---@param Bottom long
---@param MouseOver BSTR
---@param CancelMouseOver BSTR
---@param MouseDown BSTR
---@param CancelMouseDown BSTR
---@param MouseUp BSTR
---@param TooltipText BSTR
---@param Cursor long
---@param Flags long
---@return long
function WindowAddHotspot(WindowName, HotspotId, Left, Top, Right, Bottom, MouseOver, CancelMouseOver, MouseDown, CancelMouseDown, MouseUp, TooltipText, Cursor, Flags) end

---
---Sets the scroll bar position, and hides or shows it
---@param Position long
---@param Visible BOOL
---@return long
function SetScroll(Position, Visible) end

---
---Enables or disables an timer
---@param TimerName BSTR
---@param Enabled BOOL
---@return long
function EnableTimer(TimerName, Enabled) end

---
---Queues a MUSHclient menu command
---@param Command BSTR
---@return long
function DoCommand(Command) end

---
---Lists all databases
---@return VARIANT
function DatabaseList() end

---
---Retrieves the value of a standard entity
---@param Entity BSTR
---@return BSTR
function GetXMLEntity(Entity) end

---
---Lists all hotspots installed into a miniwindow
---@param WindowName BSTR
---@return VARIANT
function WindowHotspotList(WindowName) end

---
---Gets the colour of various windows items
---@param Index long
---@return long
function GetSysColor(Index) end

---
---Move and resize the main MUSHclient window
---@param Left long
---@param Top long
---@param Width long
---@param Height long
---@return void
function MoveMainWindow(Left, Top, Width, Height) end

---
---Schedules a redraw for all windows for this world
---@return void
function Redraw() end

---
---Gets the value of an alphanumeric configuration option
---@param OptionName BSTR
---@return VARIANT
function GetAlphaOption(OptionName) end

---
---Returns pseudo-random number using the Mersenne Twister algorithm
---@return double
function MtRand() end

---
---Find a free port for UDP listening
---@param First long
---@param Last long
---@return long
function GetUdpPort(First, Last) end

---
---Make a selected notepad window read-only
---@param Title BSTR
---@param ReadOnly BOOL
---@return long
function NotepadReadOnly(Title, ReadOnly) end

---
---Spell checks an arbitrary string of text, invloking the spell-checker dialog
---@param Text BSTR
---@return VARIANT
function SpellCheckDlg(Text) end

---
---Returns the metaphone code for the supplied word
---@param Word BSTR
---@param Length short
---@return BSTR
function Metaphone(Word, Length) end

---
---Returns the contents of the specified wildcard for the named trigger
---@param TriggerName BSTR
---@param WildcardName BSTR
---@return VARIANT
function GetTriggerWildcard(TriggerName, WildcardName) end

---
---Stop playing a sound started by PlaySound
---@param Buffer short
---@return long
function StopSound(Buffer) end

---
---Changes the colour mapping - the way colours are displayed
---@param Original long
---@param Replacement long
---@return void
function MapColour(Original, Replacement) end

---
---Gets the value of a named trigger option
---@param TriggerName BSTR
---@param OptionName BSTR
---@return VARIANT
function GetTriggerOption(TriggerName, OptionName) end

---
---Returns an array of all the mapped colours
---@return VARIANT
function MapColourList() end

---
---Strips ANSI colour sequences from a string
---@param Message BSTR
---@return BSTR
function StripANSI(Message) end

---
---Gets the list of open worlds - returning their world IDs
---@return VARIANT
function GetWorldIdList() end

---
---The property of whether commands are logged to the log file
---@class world
---@field LogInput short

---
---Tests to see if an alias exists
---@param AliasName BSTR
---@return long
function IsAlias(AliasName) end

---
---Move and resize a world window
---@param Left long
---@param Top long
---@param Width long
---@param Height long
---@return void
function MoveWorldWindow(Left, Top, Width, Height) end

---
---Returns a unique number
---@return long
function GetUniqueNumber() end

---
---Pushes the current command into the command history list
---@return BSTR
function PushCommand() end

---
---The property of whether notes are logged to the log file
---@class world
---@field LogNotes short

---
---Loads a plugin from disk
---@param FileName BSTR
---@return long
function LoadPlugin(FileName) end

---
---The property of whether MUD output is logged to the log file
---@class world
---@field LogOutput long

---
---Changes the text and background colour of the selected notepad window
---@param Title BSTR
---@param TextColour BSTR
---@param BackgroundColour BSTR
---@return long
function NotepadColour(Title, TextColour, BackgroundColour) end

---
---Sets the value of a variable
---@param VariableName BSTR
---@param Contents BSTR
---@return long
function SetVariable(VariableName, Contents) end

---
---Sets the value of an MXP entity
---@param Name BSTR
---@param Contents BSTR
---@return void
function SetEntity(Name, Contents) end

---
---Sends a message to the output window - not terminated by a newline
---@param Message BSTR
---@return void
function Tell(Message) end

---
---Sends a message to the MUD and logs it
---@param Message BSTR
---@return long
function LogSend(Message) end

---
---Converts wildcard matching text to a regular expression
---@param Text BSTR
---@return BSTR
function MakeRegularExpression(Text) end

---
---Spell checks the text in the command window
---@param StartCol long
---@param EndCol long
---@return long
function SpellCheckCommand(StartCol, EndCol) end

---
---Chooses which RGB colour will be used for world notes - text and background
---@param Foreground long
---@param Background long
---@return void
function NoteColourRGB(Foreground, Background) end

---
---Opens a supplied URL in your default web browser
---@param URL BSTR
---@return long
function OpenBrowser(URL) end

---
---Returns the TCP/IP address of the current world.
---@return BSTR
function WorldAddress() end

---
---Opens a log file.
---@param LogFileName BSTR
---@param Append BOOL
---@return long
function OpenLog(LogFileName, Append) end

---
---Invokes the MUSHclient colour picker dialog
---@param Suggested long
---@return long
function PickColour(Suggested) end

---
---Changes the status of the current world window
---@param Parameter short
---@return void
function SetWorldWindowStatus(Parameter) end

---
---Trace mode property
---@class world
---@field Trace long

---
---Sends a debugging message to the localizing translator script
---@param Message BSTR
---@return long
function TranslateDebug(Message) end

---
---Adds an item to  the list shown for Shift+Tab completion
---@param Item BSTR
---@return long
function ShiftTabCompleteItem(Item) end

---
---Sets the value of a named trigger option
---@param TriggerName BSTR
---@param OptionName BSTR
---@param Value BSTR
---@return long
function SetTriggerOption(TriggerName, OptionName, Value) end

---
---Draws an arc in a miniwindow
---@param WindowName BSTR
---@param Left long
---@param Top long
---@param Right long
---@param Bottom long
---@param x1 long
---@param y1 long
---@param x2 long
---@param y2 long
---@param PenColour long
---@param PenStyle long
---@param PenWidth long
---@return long
function WindowArc(WindowName, Left, Top, Right, Bottom, x1, y1, x2, y2, PenColour, PenStyle, PenWidth) end

---
---Gets details about a named trigger for a specified plugin
---@param PluginID BSTR
---@param TriggerName BSTR
---@param InfoType short
---@return VARIANT
function GetPluginTriggerInfo(PluginID, TriggerName, InfoType) end

---
---Shows or hides the "info" tool bar
---@param Visible BOOL
---@return void
function ShowInfoBar(Visible) end

---
---Deletes all hotspots from a miniwindow
---@param WindowName BSTR
---@return long
function WindowDeleteAllHotspots(WindowName) end

---
---Loads a font into a miniwindow
---@param WindowName BSTR
---@param FontId BSTR
---@param FontName BSTR
---@param Size double
---@param Bold BOOL
---@param Italic BOOL
---@param Underline BOOL
---@param Strikeout BOOL
---@param Charset short
---@param PitchAndFamily short
---@return long
function WindowFont(WindowName, FontId, FontName, Size, Bold, Italic, Underline, Strikeout, Charset, PitchAndFamily) end

---
---Draws an image into a miniwindow with optional rotation, scaling, reflection and shearing
---@param WindowName BSTR
---@param ImageId BSTR
---@param Left float
---@param Top float
---@param Mode short
---@param Mxx float
---@param Mxy float
---@param Myx float
---@param Myy float
---@return long
function WindowTransformImage(WindowName, ImageId, Left, Top, Mode, Mxx, Mxy, Myx, Myy) end

---
---Sets a single pixel in a miniwindow to the specified colour
---@param WindowName BSTR
---@param x long
---@param y long
---@param Colour long
---@return long
function WindowSetPixel(WindowName, x, y, Colour) end

---
---Gets the colour of a single pixel in a miniwindow
---@param WindowName BSTR
---@param x long
---@param y long
---@return long
function WindowGetPixel(WindowName, x, y) end

---
---Simulate input from the MUD, for debugging purposes
---@param Text BSTR
---@return void
function Simulate(Text) end

---
---Returns the port number of the current world.
---@return long
function WorldPort() end

---
---Returns information about a font
---@param WindowName BSTR
---@param FontId BSTR
---@param InfoType long
---@return VARIANT
function WindowFontInfo(WindowName, FontId, InfoType) end

---
---Generates an ANSI colour sequence
---@param Code short
---@return BSTR
function ANSI(Code) end

---
---Draws a line in a miniwindow
---@param WindowName BSTR
---@param x1 long
---@param y1 long
---@param x2 long
---@param y2 long
---@param PenColour long
---@param PenStyle long
---@param PenWidth long
---@return long
function WindowLine(WindowName, x1, y1, x2, y2, PenColour, PenStyle, PenWidth) end

---
---Adds a timer
---@param TimerName BSTR
---@param Hour short
---@param Minute short
---@param Second double
---@param ResponseText BSTR
---@param Flags long
---@param ScriptName BSTR
---@return long
function AddTimer(TimerName, Hour, Minute, Second, ResponseText, Flags, ScriptName) end

---
---The number of milliseconds delay between speed walk commands
---@class world
---@field SpeedWalkDelay short

---
---Lists all images installed into a miniwindow
---@param WindowName BSTR
---@return VARIANT
function WindowImageList(WindowName) end

---
---Plays a sound
---@param SoundFileName BSTR
---@return long
function Sound(SoundFileName) end

---
---Spell checks an arbitrary string of text
---@param Text BSTR
---@return VARIANT
function SpellCheck(Text) end

---
---Returns the number of seconds this world has been connected.
---@return long
function GetConnectDuration() end

---
---Retrieves the value of an MXP server-defined entity
---@param Name BSTR
---@return BSTR
function GetEntity(Name) end

---
---Outputs the supplied message to the world Trace
---@param Message BSTR
---@return void
function TraceOut(Message) end

---
---Gets screen device capabilities
---@param Index long
---@return long
function GetDeviceCaps(Index) end

---
---Deletes a hotspot from a miniwindow
---@param WindowName BSTR
---@param HotspotId BSTR
---@return long
function WindowDeleteHotspot(WindowName, HotspotId) end

---
---Draws an image into a miniwindow respecting the alpha channel
---@param WindowName BSTR
---@param ImageId BSTR
---@param Left long
---@param Top long
---@param Right long
---@param Bottom long
---@param Opacity double
---@param SrcLeft long
---@param SrcTop long
---@return long
function WindowDrawImageAlpha(WindowName, ImageId, Left, Top, Right, Bottom, Opacity, SrcLeft, SrcTop) end

---
---Lists all fonts loaded into a miniwindow
---@param WindowName BSTR
---@return VARIANT
function WindowFontList(WindowName) end

---
---Gets information about the current world
---@param InfoType long
---@return VARIANT
function GetInfo(InfoType) end

---
---Draws an image into a miniwindow
---@param WindowName BSTR
---@param ImageId BSTR
---@param Left long
---@param Top long
---@param Right long
---@param Bottom long
---@param Mode short
---@param SrcLeft long
---@param SrcTop long
---@param SrcRight long
---@param SrcBottom long
---@return long
function WindowDrawImage(WindowName, ImageId, Left, Top, Right, Bottom, Mode, SrcLeft, SrcTop, SrcRight, SrcBottom) end

---
---Deletes a miniwindow
---@param WindowName BSTR
---@return long
function WindowDelete(WindowName) end

---
---Adds a drag handler to a miniwindow hotspot
---@param WindowName BSTR
---@param HotspotId BSTR
---@param MoveCallback BSTR
---@param ReleaseCallback BSTR
---@param Flags long
---@return long
function WindowDragHandler(WindowName, HotspotId, MoveCallback, ReleaseCallback, Flags) end

---
---Gets the MUSHclient version string.
---@return BSTR
function Version() end

---
---Draws a gradient in a rectangle
---@param WindowName BSTR
---@param Left long
---@param Top long
---@param Right long
---@param Bottom long
---@param StartColour long
---@param EndColour long
---@param Mode short
---@return long
function WindowGradient(WindowName, Left, Top, Right, Bottom, StartColour, EndColour, Mode) end

---
---Gets the world's name
---@return BSTR
function WorldName() end

---
---Resets all timers
---@return void
function ResetTimers() end

---
---Gets the list of variables in a specified plugin
---@param PluginID BSTR
---@return VARIANT
function GetPluginVariableList(PluginID) end

---
---Changes the tooltip text for a hotspot in a miniwindow
---@param WindowName BSTR
---@param HotspotId BSTR
---@param TooltipText BSTR
---@return long
function WindowHotspotTooltip(WindowName, HotspotId, TooltipText) end

---
---Trims leading and trailing spaces from a string
---@param Source BSTR
---@return BSTR
function Trim(Source) end

---
---Sets the Z-Order for a miniwindow
---@param WindowName BSTR
---@param Order long
---@return long
function WindowSetZOrder(WindowName, Order) end

---
---Sets the value of an array item
---@param Name BSTR
---@param Key BSTR
---@param Value BSTR
---@return long
function ArraySet(Name, Key, Value) end

---
---Performs a filtering operation over part of the miniwindow.
---@param WindowName BSTR
---@param Left long
---@param Top long
---@param Right long
---@param Bottom long
---@param Operation short
---@param Options double
---@return long
function WindowFilter(WindowName, Left, Top, Right, Bottom, Operation, Options) end

---
---Gets the list of arrays
---@return VARIANT
function ArrayListAll() end

---
---Returns the address of the main MUSHclient frame window
---@return long
function GetFrame() end

---
---Closes the log file
---@return long
function CloseLog() end

---
---Lists all miniwindows
---@return VARIANT
function WindowList() end

---
---Does a note using ANSI codes for the chat system
---@param NoteType short
---@param Message BSTR
---@return void
function ChatNote(NoteType, Message) end

---
---Disconnects all current chat calls
---@return long
function ChatDisconnectAll() end

---
---Calculates the width of text in a miniwindow
---@param WindowName BSTR
---@param FontId BSTR
---@param Text BSTR
---@param Unicode? BOOL
---@return long
function WindowTextWidth(WindowName, FontId, Text, Unicode) end

---
---Gets details about a named timer for a specified plugin
---@param PluginID BSTR
---@param TimerName BSTR
---@param InfoType short
---@return VARIANT
function GetPluginTimerInfo(PluginID, TimerName, InfoType) end

---
---Loads an image into a miniwindow from a disk file
---@param WindowName BSTR
---@param ImageId BSTR
---@param FileName BSTR
---@return long
function WindowLoadImage(WindowName, ImageId, FileName) end

---
---Gets the list of all the values in an array
---@param Name BSTR
---@return VARIANT
function ArrayListValues(Name) end

---
---Gets the key of the first element in the array (if any)
---@param Name BSTR
---@return VARIANT
function ArrayGetFirstKey(Name) end

---
---Writes the contents of a miniwindow to disk as a graphics file
---@param WindowName BSTR
---@param FileName BSTR
---@return long
function WindowWrite(WindowName, FileName) end

---
---Sets the RGB value for the background of a custom colour
---@param WhichColour short
---@return long
function CustomColourBackground(WhichColour) end

---
---Gets the value of a named timer option
---@param TimerName BSTR
---@param OptionName BSTR
---@return VARIANT
function GetTimerOption(TimerName, OptionName) end

---
---Creates a GUID - Global Unique Identifier
---@return BSTR
function CreateGUID() end

---
---Closes an SQLite database
---@param DbName BSTR
---@return long
function DatabaseClose(DbName) end

---
---Adds a one-shot, temporary timer - simplified interface
---@param Seconds double
---@param SendText BSTR
---@return long
function DoAfter(Seconds, SendText) end

---
---Tests to see if the specified array exists
---@param Name BSTR
---@return boolean
function ArrayExists(Name) end

---
---Returns the starting line of the selection in the output window
---@return long
function GetSelectionStartLine() end

---
---Returns the number of bytes sent to the world
---@return long
function GetSentBytes() end

---
---Deletes all temporary triggers
---@return long
function DeleteTemporaryTriggers() end

---
---Returns the position and size of a specific world window
---@param Which short
---@return BSTR
function GetWorldWindowPositionX(Which) end

---
---Deletes command history list.
---@return void
function DeleteCommandHistory() end

---
---Adjust an RGB colour
---@param Colour long
---@param Method short
---@return long
function AdjustColour(Colour, Method) end

---
---Deletes a group of timers
---@param GroupName BSTR
---@return long
function DeleteTimerGroup(GroupName) end

---
---Returns the endling column of the selection in the output window
---@return long
function GetSelectionEndColumn() end

---
---Executes a previously-prepared SQL statement
---@param DbName BSTR
---@return long
function DatabaseStep(DbName) end

---
---Gets the key of the last element in the array (if any)
---@param Name BSTR
---@return VARIANT
function ArrayGetLastKey(Name) end

---
---A flag to indicate whether we are echoing command input to the output window
---@class world
---@field EchoInput boolean

---
---Imports configuration data in XML format
---@param XML BSTR
---@return long
function ImportXML(XML) end

---
---Deletes the all items from the auto-mapper sequence.
---@return long
function DeleteAllMapItems() end

---
---Shows help for a script function, or a list of functions
---@param Name BSTR
---@return void
function Help(Name) end

---
---Returns the contents of all the SQL columns after a step
---@param DbName BSTR
---@return VARIANT
function DatabaseColumnValues(DbName) end

---
---Adds a trigger
---@param TriggerName BSTR
---@param MatchText BSTR
---@param ResponseText BSTR
---@param Flags long
---@param Colour short
---@param Wildcard short
---@param SoundFileName BSTR
---@param ScriptName BSTR
---@return long
function AddTrigger(TriggerName, MatchText, ResponseText, Flags, Colour, Wildcard, SoundFileName, ScriptName) end

---
---Executes a command as if you had typed it into the command window
---@param Command BSTR
---@return long
function Execute(Command) end

---
---Creates an array
---@param Name BSTR
---@return long
function ArrayCreate(Name) end

---
---Returns information about a database
---@param DbName BSTR
---@param InfoType long
---@return VARIANT
function DatabaseInfo(DbName, InfoType) end

---
---Adds a one-shot, temporary note timer - simplified interface
---@param Seconds long
---@param NoteText BSTR
---@return long
function DoAfterNote(Seconds, NoteText) end

---
---Deletes a group of aliases
---@param GroupName BSTR
---@return long
function DeleteAliasGroup(GroupName) end

---
---Prepares an SQL statement for execution
---@param DbName BSTR
---@param Sql BSTR
---@return long
function DatabasePrepare(DbName, Sql) end

---
---Deletes a group of triggers
---@param GroupName BSTR
---@return long
function DeleteTriggerGroup(GroupName) end

---
---Sets the main output window title
---@param Title BSTR
---@return void
function SetMainTitle(Title) end

---
---Adds a trigger - extended arguments
---@param TriggerName BSTR
---@param MatchText BSTR
---@param ResponseText BSTR
---@param Flags long
---@param Colour short
---@param Wildcard short
---@param SoundFileName BSTR
---@param ScriptName BSTR
---@param SendTo short
---@param Sequence short
---@return long
function AddTriggerEx(TriggerName, MatchText, ResponseText, Flags, Colour, Wildcard, SoundFileName, ScriptName, SendTo, Sequence) end

---
---Gets details about a named alias for a specified plugin
---@param PluginID BSTR
---@param AliasName BSTR
---@param InfoType short
---@return VARIANT
function GetPluginAliasInfo(PluginID, AliasName, InfoType) end

---
---Returns the name of the current plugin
---@return BSTR
function GetPluginName() end

---
---Opens an SQLite database
---@param DbName BSTR
---@param Filename BSTR
---@param Flags long
---@return long
function DatabaseOpen(DbName, Filename, Flags) end

---
---Checks to see if a particular plugin is installed
---@param PluginID BSTR
---@return boolean
function IsPluginInstalled(PluginID) end

---
---Resets all outstanding MXP/Pueblo tags
---@return void
function Reset() end

---
---A flag to indicate whether we are mapping the world
---@class world
---@field Mapping boolean

---
---Creates a pop-up menu inside the command window
---@param Items BSTR
---@param Default BSTR
---@return BSTR
function Menu(Items, Default) end

---
---Enables/disables a group of aliases
---@param GroupName BSTR
---@param Enabled BOOL
---@return long
function EnableAliasGroup(GroupName, Enabled) end

---
---Gets the list of triggers in a specified plugin
---@param PluginID BSTR
---@return VARIANT
function GetPluginTriggerList(PluginID) end

---
---Gets details about an alias
---@param AliasName BSTR
---@param MatchText VARIANT*
---@param ResponseText VARIANT*
---@param Parameter VARIANT*
---@param Flags VARIANT*
---@param ScriptName VARIANT*
---@return long
function GetAlias(AliasName, MatchText, ResponseText, Parameter, Flags, ScriptName) end

---
---Opens a named document
---@param FileName BSTR
---@return IDispatch*
function Open(FileName) end

---
---Converts "escape sequences" like \t to their equivalent codes.
---@param Source BSTR
---@return BSTR
function FixupEscapeSequences(Source) end

---
---Returns the contents of the specified wildcard for the named alias
---@param AliasName BSTR
---@param WildcardName BSTR
---@return VARIANT
function GetAliasWildcard(AliasName, WildcardName) end

---
---Generates a random character name
---@return VARIANT
function GenerateName() end

---
---Gets the default value of a named world option
---@param OptionName BSTR
---@return VARIANT
function GetDefaultValue(OptionName) end

---
---Adds a one-shot, temporary, timer to carry out some special action
---@param Seconds long
---@param SendText BSTR
---@param SendTo short
---@return long
function DoAfterSpecial(Seconds, SendText, SendTo) end

---
---Executes SQL code against an SQLite database
---@param DbName BSTR
---@param Sql BSTR
---@return long
function DatabaseExec(DbName, Sql) end

---
---Sends a message to a chat user (raw format)
---@param ID long
---@param Message short
---@param Text BSTR
---@return long
function ChatMessage(ID, Message, Text) end

---
---Gets count of lines received
---@return long
function GetLineCount() end

---
---Sets the font for the output window.
---@param FontName BSTR
---@param PointSize short
---@return void
function SetOutputFont(FontName, PointSize) end

---
---Sets the position of the game toolbars on the screen.
---@param Which short
---@param Float BOOL
---@param Side short
---@param Top long
---@param Left long
---@return long
function SetToolBarPosition(Which, Float, Side, Top, Left) end

---
---Performs a filtering operation on one pixel
---@param Pixel long
---@param Operation short
---@param Options double
---@return long
function FilterPixel(Pixel, Operation, Options) end

---
---Deletes the most recently-added item from the auto-mapper sequence.
---@return long
function DeleteLastMapItem() end

---
---Gets the current command in the command window
---@return BSTR
function GetCommand() end

---
---Looks up what chat ID (identifier) corresponds to a particular chat name
---@param Who BSTR
---@return long
function ChatGetID(Who) end

---
---Sends a chat message to every connected chat user
---@param Message BSTR
---@param Emote BOOL
---@return long
function ChatEverybody(Message, Emote) end

---
---Gets the list of global options
---@return VARIANT
function GetGlobalOptionList() end

---
---Returns the contents of an SQL column, as text
---@param DbName BSTR
---@param Column long
---@return BSTR
function DatabaseColumnText(DbName, Column) end

---
---Gets the list of triggers
---@return VARIANT
function GetTriggerList() end

---
---Blends a single pixel with another, using a specified blending mode
---@param Blend long
---@param Base long
---@param Mode short
---@param Opacity double
---@return long
function BlendPixel(Blend, Base, Mode, Opacity) end

---
---Encodes a string using base-64 encoding.
---@param Text BSTR
---@param MultiLine BOOL
---@return VARIANT
function Base64Encode(Text, MultiLine) end

---
---Imports values into an array from a single string
---@param Name BSTR
---@param Values BSTR
---@param Delimiter BSTR
---@return long
function ArrayImport(Name, Values, Delimiter) end

---
---Sends a message to the output window in specified colours
---@param TextColour BSTR
---@param BackgroundColour BSTR
---@param Text BSTR
---@return void
function ColourNote(TextColour, BackgroundColour, Text) end

---
---Sends a "peek connections" message to the specified chat user
---@param ID long
---@return long
function ChatPeekConnections(ID) end

---
---Returns the number of lines in the output window
---@return long
function GetLinesInBufferCount() end

---
---Gets the value of an array item
---@param Name BSTR
---@param Key BSTR
---@return VARIANT
function ArrayGet(Name, Key) end

---
---Gets the contents of a variable
---@param VariableName BSTR
---@return VARIANT
function GetVariable(VariableName) end

---
---Gets details about a timer
---@param TimerName BSTR
---@param InfoType short
---@return VARIANT
function GetTimerInfo(TimerName, InfoType) end

---
---Appends text to a notepad window
---@param Title BSTR
---@param Contents BSTR
---@return boolean
function AppendToNotepad(Title, Contents) end

---
---Pastes the clipboard contents to that person
---@param ID long
---@return long
function ChatPasteText(ID) end

---
---Draws ellipses, filled rectangles, round rectangles, chords, pies in a miniwindow
---@param WindowName BSTR
---@param Action short
---@param Left long
---@param Top long
---@param Right long
---@param Bottom long
---@param PenColour long
---@param PenStyle long
---@param PenWidth long
---@param BrushColour long
---@param BrushStyle long
---@param Extra1 long
---@param Extra2 long
---@param Extra3 long
---@param Extra4 long
---@return long
function WindowCircleOp(WindowName, Action, Left, Top, Right, Bottom, PenColour, PenStyle, PenWidth, BrushColour, BrushStyle, Extra1, Extra2, Extra3, Extra4) end

---
---Gets details about a timer
---@param TimerName BSTR
---@param Hour VARIANT*
---@param Minute VARIANT*
---@param Second VARIANT*
---@param ResponseText VARIANT*
---@param Flags VARIANT*
---@param ScriptName VARIANT*
---@return long
function GetTimer(TimerName, Hour, Minute, Second, ResponseText, Flags, ScriptName) end

---
---Clears all output from the output window.
---@return void
function DeleteOutput() end

---
---Returns the 24-character ID of the current world
---@return BSTR
function GetWorldID() end

---
---Deletes a group of triggers, aliases and timers
---@param GroupName BSTR
---@return long
function DeleteGroup(GroupName) end

---
---Gets the list of open worlds - returning their world names
---@return VARIANT
function GetWorldList() end

---
---Evaluates a speed walk string
---@param SpeedWalkString BSTR
---@return BSTR
function EvaluateSpeedwalk(SpeedWalkString) end

---
---Enables or disables the specified plugin
---@param PluginID BSTR
---@param Enabled BOOL
---@return long
function EnablePlugin(PluginID, Enabled) end

---
---Changes the font and style of the selected notepad window
---@param Title BSTR
---@param FontName BSTR
---@param Size short
---@param Style short
---@param Charset short
---@return long
function NotepadFont(Title, FontName, Size, Style, Charset) end

---
---Gets an object reference to the world given its unique ID
---@param WorldID BSTR
---@return IDispatch*
function GetWorldById(WorldID) end

