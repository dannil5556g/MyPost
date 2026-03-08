import Foundation
import SwiftData

@Model
final class UserProfile {
    @Attribute(.unique) var id: String
    var username: String
    var displayName: String
    var bio: String
    var avatarFileName: String?

    var followersCount: Int
    var followingCount: Int

    init(
        id: String = UUID().uuidString,
        username: String,
        displayName: String,
        bio: String = "",
        avatarFileName: String? = nil,
        followersCount: Int = 0,
        followingCount: Int = 0
    ) {
        self.id = id
        self.username = username
        self.displayName = displayName
        self.bio = bio
        self.avatarFileName = avatarFileName
        self.followersCount = followersCount
        self.followingCount = followingCount
    }
}
