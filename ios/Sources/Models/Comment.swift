import Foundation
import SwiftData

@Model
final class Comment {
    @Attribute(.unique) var id: String

    var createdAt: Date
    var text: String

    var likesCount: Int

    @Relationship var author: UserProfile?
    @Relationship var post: Post?

    var parentCommentId: String?

    init(
        id: String = UUID().uuidString,
        createdAt: Date = Date(),
        text: String,
        likesCount: Int = 0,
        author: UserProfile? = nil,
        post: Post? = nil,
        parentCommentId: String? = nil
    ) {
        self.id = id
        self.createdAt = createdAt
        self.text = text
        self.likesCount = likesCount
        self.author = author
        self.post = post
        self.parentCommentId = parentCommentId
    }
}
