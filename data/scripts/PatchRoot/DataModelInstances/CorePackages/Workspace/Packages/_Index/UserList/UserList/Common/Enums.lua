-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T02:52:03Z
-- Luau bytecode version: 14 | Luau type version: 3
return {
    ListFormFactor = { Wide = "Wide", PeekView = "PeekView" },
    AppFormFactor = { Unknown = "UNKNOWN", Wide = "WIDE", Compact = "COMPACT" },
    ConnectionType = { Friend = "Friend" },
    EntityType = { User = "User", Contact = "Contact" },
    UserPresence = {
        None = "None",
        Active = "Active",
        Away = "Away",
        InExperience = "InExperience"
    },
    LayoutMode = { Vertical = "vertical", Horizontal = "horizontal" },
    RowLayoutMode = { Compact = "compact", Wide = "wide" },
    ButtonTypes = {
        Accept = "Accept",
        Add = "Add",
        Chat = "Chat",
        Join = "Join",
        JoinExperience = "JoinExperience",
        Dismiss = "Dismiss",
        Pending = "Pending",
        View = "View",
        Invite = "Invite",
        Invited = "Invited"
    },
    CtaSurfaces = { SocialTabsPage = "SocialTabsPage", FriendsLandingPage = "FriendsLandingPage" },
    ClientCtaActions = {
        ViewProfile = "ViewProfile",
        RequestFriendship = "RequestFriendship",
        AcceptFriendRequest = "AcceptFriendRequest",
        DeclineFriendRequest = "DeclineFriendRequest",
        PendingFriendRequest = "PendingFriendRequest"
    },
    ContextInfoTypes = {
        MutualFriends = "MutualFriends",
        HaveContact = "HaveContact",
        FromCI = "FromCI",
        FromQR = "FromQR",
        FromExperience = "FromExperience",
        OffNetworkFriendRequest = "OffNetworkFriendRequest",
        Loading = "Loading"
    },
    Joinability = { Joinable = "Joinable", NotJoinable = "NotJoinable" }
}
