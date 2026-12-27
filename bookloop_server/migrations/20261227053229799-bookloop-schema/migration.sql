BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "app_notification" (
    "id" bigserial PRIMARY KEY,
    "userId" bigint NOT NULL,
    "title" text NOT NULL,
    "body" text NOT NULL,
    "type" text NOT NULL,
    "referenceId" bigint,
    "isRead" boolean NOT NULL DEFAULT false,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "app_notif_user_read_idx" ON "app_notification" USING btree ("userId", "isRead");
CREATE INDEX "app_notif_created_idx" ON "app_notification" USING btree ("createdAt");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "book" (
    "id" bigserial PRIMARY KEY,
    "title" text NOT NULL,
    "author" text NOT NULL,
    "isbn" text,
    "edition" text,
    "category" text NOT NULL,
    "subject" text
);

-- Indexes
CREATE INDEX "book_title_idx" ON "book" USING btree ("title");
CREATE INDEX "book_author_idx" ON "book" USING btree ("author");
CREATE INDEX "book_isbn_idx" ON "book" USING btree ("isbn");
CREATE INDEX "book_category_idx" ON "book" USING btree ("category");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "book_transaction" (
    "id" bigserial PRIMARY KEY,
    "listingId" bigint NOT NULL,
    "buyerId" bigint NOT NULL,
    "sellerId" bigint NOT NULL,
    "offerId" bigint,
    "transactionType" text NOT NULL,
    "status" text NOT NULL,
    "agreedPrice" double precision,
    "exchangeNotes" text,
    "meetupLocation" text,
    "buyerConfirmedHandover" boolean NOT NULL DEFAULT false,
    "sellerConfirmedHandover" boolean NOT NULL DEFAULT false,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "completedAt" timestamp without time zone
);

-- Indexes
CREATE INDEX "book_tx_listing_idx" ON "book_transaction" USING btree ("listingId");
CREATE INDEX "book_tx_buyer_idx" ON "book_transaction" USING btree ("buyerId");
CREATE INDEX "book_tx_seller_idx" ON "book_transaction" USING btree ("sellerId");
CREATE INDEX "book_tx_status_idx" ON "book_transaction" USING btree ("status");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "college" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "city" text NOT NULL,
    "emailDomain" text,
    "isActive" boolean NOT NULL DEFAULT true,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "college_name_city_unique" ON "college" USING btree ("name", "city");
CREATE INDEX "college_email_domain_idx" ON "college" USING btree ("emailDomain");
CREATE INDEX "college_active_idx" ON "college" USING btree ("isActive");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "conversation" (
    "id" bigserial PRIMARY KEY,
    "listingId" bigint NOT NULL,
    "buyerId" bigint NOT NULL,
    "sellerId" bigint NOT NULL,
    "lastMessageText" text,
    "lastMessageAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "conversation_listing_buyer_unique" ON "conversation" USING btree ("listingId", "buyerId");
CREATE INDEX "conversation_buyer_idx" ON "conversation" USING btree ("buyerId");
CREATE INDEX "conversation_seller_idx" ON "conversation" USING btree ("sellerId");
CREATE INDEX "conversation_last_msg_idx" ON "conversation" USING btree ("lastMessageAt");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "favourite" (
    "id" bigserial PRIMARY KEY,
    "userId" bigint NOT NULL,
    "listingId" bigint NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "favourite_user_listing_unique" ON "favourite" USING btree ("userId", "listingId");
CREATE INDEX "favourite_user_idx" ON "favourite" USING btree ("userId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "listing" (
    "id" bigserial PRIMARY KEY,
    "sellerId" bigint NOT NULL,
    "bookId" bigint NOT NULL,
    "title" text NOT NULL,
    "description" text NOT NULL,
    "transactionType" text NOT NULL,
    "condition" text NOT NULL,
    "originalPrice" double precision,
    "askingPrice" double precision,
    "isNegotiable" boolean NOT NULL DEFAULT true,
    "rentalRate" double precision,
    "rentalDurationDays" bigint,
    "securityDeposit" double precision,
    "returnConditions" text,
    "exchangePreferredBooks" text,
    "exchangePreferredCategories" text,
    "exchangeCashAdjustment" double precision,
    "collegeId" bigint NOT NULL,
    "branch" text,
    "semester" bigint,
    "status" text NOT NULL DEFAULT 'available'::text,
    "isFeatured" boolean NOT NULL DEFAULT false,
    "viewCount" bigint NOT NULL DEFAULT 0,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "listing_seller_idx" ON "listing" USING btree ("sellerId");
CREATE INDEX "listing_college_status_idx" ON "listing" USING btree ("collegeId", "status");
CREATE INDEX "listing_tx_type_idx" ON "listing" USING btree ("transactionType");
CREATE INDEX "listing_created_idx" ON "listing" USING btree ("createdAt");
CREATE INDEX "listing_book_idx" ON "listing" USING btree ("bookId");
CREATE INDEX "listing_status_featured_idx" ON "listing" USING btree ("status", "isFeatured");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "listing_image" (
    "id" bigserial PRIMARY KEY,
    "listingId" bigint NOT NULL,
    "imageUrl" text NOT NULL,
    "storagePath" text,
    "displayOrder" bigint NOT NULL DEFAULT 0
);

-- Indexes
CREATE INDEX "listing_image_order_idx" ON "listing_image" USING btree ("listingId", "displayOrder");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "message" (
    "id" bigserial PRIMARY KEY,
    "conversationId" bigint NOT NULL,
    "senderId" bigint NOT NULL,
    "messageText" text NOT NULL,
    "imageUrl" text,
    "readAt" timestamp without time zone,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "message_conv_created_idx" ON "message" USING btree ("conversationId", "createdAt");
CREATE INDEX "message_sender_idx" ON "message" USING btree ("senderId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "offer" (
    "id" bigserial PRIMARY KEY,
    "listingId" bigint NOT NULL,
    "buyerId" bigint NOT NULL,
    "sellerId" bigint NOT NULL,
    "proposedPrice" double precision,
    "offerType" text NOT NULL,
    "proposedExchangeBook" text,
    "rentalDays" bigint,
    "message" text,
    "status" text NOT NULL DEFAULT 'pending'::text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "offer_listing_idx" ON "offer" USING btree ("listingId");
CREATE INDEX "offer_buyer_idx" ON "offer" USING btree ("buyerId");
CREATE INDEX "offer_seller_idx" ON "offer" USING btree ("sellerId");
CREATE INDEX "offer_status_idx" ON "offer" USING btree ("status");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "rental_record" (
    "id" bigserial PRIMARY KEY,
    "transactionId" bigint NOT NULL,
    "startDate" timestamp without time zone NOT NULL,
    "expectedReturnDate" timestamp without time zone NOT NULL,
    "actualReturnDate" timestamp without time zone,
    "depositAmount" double precision NOT NULL,
    "rentalRate" double precision NOT NULL,
    "buyerConfirmedReturn" boolean NOT NULL DEFAULT false,
    "sellerConfirmedReturn" boolean NOT NULL DEFAULT false,
    "status" text NOT NULL DEFAULT 'reserved'::text
);

-- Indexes
CREATE UNIQUE INDEX "rental_record_tx_unique" ON "rental_record" USING btree ("transactionId");
CREATE INDEX "rental_record_status_idx" ON "rental_record" USING btree ("status");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "report" (
    "id" bigserial PRIMARY KEY,
    "reporterId" bigint NOT NULL,
    "listingId" bigint NOT NULL,
    "reason" text NOT NULL,
    "description" text,
    "status" text NOT NULL DEFAULT 'open'::text,
    "adminNotes" text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "resolvedAt" timestamp without time zone
);

-- Indexes
CREATE INDEX "report_status_idx" ON "report" USING btree ("status");
CREATE INDEX "report_listing_idx" ON "report" USING btree ("listingId");
CREATE INDEX "report_reporter_idx" ON "report" USING btree ("reporterId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "review" (
    "id" bigserial PRIMARY KEY,
    "transactionId" bigint NOT NULL,
    "reviewerId" bigint NOT NULL,
    "reviewedUserId" bigint NOT NULL,
    "rating" bigint NOT NULL,
    "comment" text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "review_tx_reviewer_unique" ON "review" USING btree ("transactionId", "reviewerId");
CREATE INDEX "review_reviewed_user_idx" ON "review" USING btree ("reviewedUserId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "user_profile" (
    "id" bigserial PRIMARY KEY,
    "authUserId" text NOT NULL,
    "name" text NOT NULL,
    "email" text NOT NULL,
    "profileImage" text,
    "collegeId" bigint,
    "branch" text,
    "academicYear" text,
    "role" text NOT NULL DEFAULT 'student'::text,
    "verificationStatus" text NOT NULL DEFAULT 'unverified'::text,
    "verificationNotes" text,
    "isSuspended" boolean NOT NULL DEFAULT false,
    "fcmToken" text,
    "notificationsEnabled" boolean NOT NULL DEFAULT true,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "user_profile_auth_user_unique" ON "user_profile" USING btree ("authUserId");
CREATE UNIQUE INDEX "user_profile_email_unique" ON "user_profile" USING btree ("email");
CREATE INDEX "user_profile_college_idx" ON "user_profile" USING btree ("collegeId");
CREATE INDEX "user_profile_verification_idx" ON "user_profile" USING btree ("verificationStatus");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "app_notification"
    ADD CONSTRAINT "app_notification_fk_0"
    FOREIGN KEY("userId")
    REFERENCES "user_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "book_transaction"
    ADD CONSTRAINT "book_transaction_fk_0"
    FOREIGN KEY("listingId")
    REFERENCES "listing"("id")
    ON DELETE RESTRICT
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "book_transaction"
    ADD CONSTRAINT "book_transaction_fk_1"
    FOREIGN KEY("buyerId")
    REFERENCES "user_profile"("id")
    ON DELETE RESTRICT
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "book_transaction"
    ADD CONSTRAINT "book_transaction_fk_2"
    FOREIGN KEY("sellerId")
    REFERENCES "user_profile"("id")
    ON DELETE RESTRICT
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "book_transaction"
    ADD CONSTRAINT "book_transaction_fk_3"
    FOREIGN KEY("offerId")
    REFERENCES "offer"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "conversation"
    ADD CONSTRAINT "conversation_fk_0"
    FOREIGN KEY("listingId")
    REFERENCES "listing"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "conversation"
    ADD CONSTRAINT "conversation_fk_1"
    FOREIGN KEY("buyerId")
    REFERENCES "user_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "conversation"
    ADD CONSTRAINT "conversation_fk_2"
    FOREIGN KEY("sellerId")
    REFERENCES "user_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "favourite"
    ADD CONSTRAINT "favourite_fk_0"
    FOREIGN KEY("userId")
    REFERENCES "user_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "favourite"
    ADD CONSTRAINT "favourite_fk_1"
    FOREIGN KEY("listingId")
    REFERENCES "listing"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "listing"
    ADD CONSTRAINT "listing_fk_0"
    FOREIGN KEY("sellerId")
    REFERENCES "user_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "listing"
    ADD CONSTRAINT "listing_fk_1"
    FOREIGN KEY("bookId")
    REFERENCES "book"("id")
    ON DELETE RESTRICT
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "listing"
    ADD CONSTRAINT "listing_fk_2"
    FOREIGN KEY("collegeId")
    REFERENCES "college"("id")
    ON DELETE RESTRICT
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "listing_image"
    ADD CONSTRAINT "listing_image_fk_0"
    FOREIGN KEY("listingId")
    REFERENCES "listing"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "message"
    ADD CONSTRAINT "message_fk_0"
    FOREIGN KEY("conversationId")
    REFERENCES "conversation"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "message"
    ADD CONSTRAINT "message_fk_1"
    FOREIGN KEY("senderId")
    REFERENCES "user_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "offer"
    ADD CONSTRAINT "offer_fk_0"
    FOREIGN KEY("listingId")
    REFERENCES "listing"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "offer"
    ADD CONSTRAINT "offer_fk_1"
    FOREIGN KEY("buyerId")
    REFERENCES "user_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "offer"
    ADD CONSTRAINT "offer_fk_2"
    FOREIGN KEY("sellerId")
    REFERENCES "user_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "rental_record"
    ADD CONSTRAINT "rental_record_fk_0"
    FOREIGN KEY("transactionId")
    REFERENCES "book_transaction"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "report"
    ADD CONSTRAINT "report_fk_0"
    FOREIGN KEY("reporterId")
    REFERENCES "user_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "report"
    ADD CONSTRAINT "report_fk_1"
    FOREIGN KEY("listingId")
    REFERENCES "listing"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "review"
    ADD CONSTRAINT "review_fk_0"
    FOREIGN KEY("transactionId")
    REFERENCES "book_transaction"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "review"
    ADD CONSTRAINT "review_fk_1"
    FOREIGN KEY("reviewerId")
    REFERENCES "user_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "review"
    ADD CONSTRAINT "review_fk_2"
    FOREIGN KEY("reviewedUserId")
    REFERENCES "user_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "user_profile"
    ADD CONSTRAINT "user_profile_fk_0"
    FOREIGN KEY("collegeId")
    REFERENCES "college"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR bookloop
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('bookloop', '20261227053229799-bookloop-schema', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261227053229799-bookloop-schema', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20260129180959368', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260129180959368', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20260213194423028', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260213194423028', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20260129181112269', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260129181112269', "timestamp" = now();


COMMIT;
