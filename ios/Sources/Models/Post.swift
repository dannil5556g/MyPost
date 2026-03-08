import Foundation
import SwiftData

@Model
final class Post {
    @Attribute(.unique) var id: String

    var createdAt: Date
    var text: String

    var mediaFileName: String?
    var mediaTypeRaw: String?

    var likesCount: Int
    var commentsCount: Int
    var repostsCount: Int
    var savesCount: Int

    @Relationship var author: UserProfile?

    init(
        id: String = UUID().uuidString,
        createdAt: Date = Date(),
        text: String,
        mediaFileName: String? = nil,
        mediaTypeRaw: String? = nil,
        likesCount: Int = 0,
        commentsCount: Int = 0,
        repostsCount: Int = 0,
        savesCount: Int = 0,
        author: UserProfile? = nil
    ) {
        self.id = id
        self.createdAt = createdAt
        self.text = text
        self.mediaFileName = mediaFileName
        self.mediaTypeRaw = mediaTypeRaw
        self.likesCount = likesCount
        self.commentsCount = commentsCount
        self.repostsCount = repostsCount
        self.savesCount = savesCount
        self.author = author
    }
}
