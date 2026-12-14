Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268523;
	b=ZiXo9klYuWxn4whNR3eyCrTzwR4W8TZzdxGgmXtPF4rJz3WlS3KYl+HKEKw7W8T6MNxJ
	 4oyW0hnMZQLEVWkpsd3LibSMeN7TeHhsJXQdqaXUdMj3uFy+iAaRBka/8uM7gmXvqSqSX
	 z4jboqOnR0fSehinISzU2gsLW5Oz7IXHqArw8ZHwY9i1MCOyXF60CJJX0DuEKMcM+n/Zm
	 6kRGtAbncrjeJfeWvXqXJCDs8jxR3rRAZwRYOXDAGLa4nEAYLRHS+dPryuRE4TK7xYe2W
	 kMnDCZ6+Yt/CGjSn+GENKXIdf6u9aUgH5nUN8ldQ7bs6bVS//3Nr71ENJZ9Zo59eeSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9ME2dheQNrIWKTLdmZcTmq9vzmFyJDyRNNufs+1Pg/Y=;
	b=HHM7Jxz8Vfrcn6SgWIzJTtI1FSb+w8ZD/eaaGJQjaYMh0SFGYJEPPjYQeoIb+/+/3uFZ
	 RnvRlNzkCKG3zsLXt8flpAj8dfIxZvFk4dUk1ZxwoxeStaPio4WL6qRWIXyiLu6OBAus/
	 bdHBYr0gJSlSBXTX7pu2Ojq0dLMNveqE3zu7+MRqbNl3VSc7DE6Lvm2DNHfgUrwppTGlW
	 mfB5SVqSHuK0mLgPqp/K7kmBvIvSVth9OASa00KatxJW61ra3lEuIXQIKeQPz0q4xeUqU
	 TcePIgB5zyNrBzwfJ6NPlqDooZ5yrfOfaKPJvkCcH8xmF9gQ9XBoP7TCvTGYxW7A0Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=method-b.uk;
	spf=pass smtp.mailfrom=method-b.uk;
	dkim=pass header.d=method-b.uk header.i=@method-b.uk header.a=rsa-sha256 header.s=google header.b=DLu4HHOG;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AC3F606A31D
	for <regressions@lists.linux.dev>; Mon, 14 Dec 2026 17:15:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AC3F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=method-b.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=method-b.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=method-b.uk header.i=@method-b.uk header.a=rsa-sha256 header.s=google header.b=DLu4HHOG
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so1876954f8f.2
        for <regressions@lists.linux.dev>; Mon, 14 Dec 2026 09:15:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=method-b.uk; s=google; t=1797268522; x=1797873322; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9ME2dheQNrIWKTLdmZcTmq9vzmFyJDyRNNufs+1Pg/Y=;
        b=DLu4HHOGTcTQeDwMhFx41/Bjvl7CvNzJ4zZqh9EN9lXxLp47eEJrIfRXoG9N+ruM3g
         lyY2H73/SvEX+HmpEBHhS0e0B0pp41noyTzmy5xJ9PpqwbnA5TpQNxwaEW9RaZlQF78x
         /lKOtOklwlFOGgTWQr6YX/4vL8MLlU+uWR284=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797268522; x=1797873322;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9ME2dheQNrIWKTLdmZcTmq9vzmFyJDyRNNufs+1Pg/Y=;
        b=UZxNya/LQ17VRqkRnj9x5+O0gd5JXh5mVsg2P9BeFKzHhk4qZqQHwiWBFfYSMtvQXy
         CL/DPzvxKFJ7FRiisJQoELA/Hlc9DX0G4nmu1ayY8U4esDi5Dt+W8vVE/B1ORJ7n9QR/
         lMbzu92ousixFhPD1jwJ9Y9N4D/xGmfgos/eQ7sPZSDTmx/3U9YDIWz1nFqRXpeba0Y5
         QXhaklZ3XdmrEs29JZV+30jYVJbXS/ExhrpnggUqnzo6Ddp+AUbV03BQ9uqtsgEBQcsU
         d+LWR+MB3KbFjDmvLc7dqdb7ei41GkShJZnZ9aSOZeyoNjOKOQdjRRbbWk0vXPn9jcsX
         PJDg==
X-Forwarded-Encrypted: i=1; AL+hErFpdhHLGRfOFZfAOszsDX98dzmKTJt9nF5gGpySTeG+YUhd780iGBHzvdm5D19mCgC2s13ITUePS8Rl/A==@lists.linux.dev
X-Gm-Message-State: APuU4Z/t1yjIO0P9Qyj3lDP4IcapGTUZYJJbYZu2gyWqshpxGh7osux2
	l67tjBZ6ro6iSoQBwKtnl8ytrkGEtwUqI418aXYzzkUlvEUNmhh7SaZ5UgBvZAl9K+k=
X-Gm-Gg: AZFdTZc1SJue6OsW3eyXDFdOAZ4IeUn3Is72qQ+Cbp2zA2lSbHiVfy6nWSHpJPw8n2w
	fVESk4Rd5tm2GIjjsgaRQlCuOHtzuMS645/ivr6FI1EcTDqkIN3XAZC5D8eRDo/fEHlpI39Mfo3
	QQ5GSPAbTnAf49Bqm6Nopi9IUJM4IMfWt14Xm9xdoma5jLed47X6KIv/gwffqRZJ6B1uiAg6PGE
	BIKNNhZlrQlTTGUeO8TnQhgT1PY3EPytrhwfTMzGxwav+jD/Zc0YJS/jX0ml5Bm2dq0NKs3V1qK
	3WeWxnX+YdHBgl64Sfc9w5fBUMHuRMAvtupAa5Ph7YND75rY0LOWSbxqWiZGAr8v4Ns8ovvowJb
	6gHfO0utahJhwHVNnBM9x6X0zIb6A15jdjrCrXp1+mGUu7iIXd4B6I76L31oPVd9eQAeuiJIAR1
	6NPCJxDIare4dPpgZ3Q+99ZzADe97jQnKXsmqdJYEzAp5oLVKqkvR1rl6+4BJ+U/C+QdTxzZKrg
	kluJ0n5Pwmsut0gcP7UxyPfOV+gUCOoqFFcpImH3FfORbfSFkO0wEZJKkxQXksH6QGZ9tRibILq
	WP1ATeHbJhGnLFgsBya8FsEx68EOeZ42i1mchtGh+K+/yu5o8+uErhMyyhbRZFbG/d69tIvU/fd
	ATXltAfBwpfTpCC4zFwYKS2/28okhZoMyOpyN9kOVjBwo/5Y=
X-Received: by 2002:a05:600c:468a:b0:4bb:7bee:5496 with SMTP id 5b1f17b1804b1-4bc34d238b9mr142463385e9.13.1797268521724;
        Mon, 14 Dec 2026 09:15:21 -0800 (PST)
Received: from mbl-desktop5.home ([193.9.15.111])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd87fca15csm19546785e9.4.2026.12.14.09.15.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:15:20 -0800 (PST)
From: Michael Mulqueen <mike@method-b.uk>
To: Dominique Martinet <asmadeus@codewreck.org>,
	Eric Van Hensbergen <ericvh@kernel.org>,
	Latchesar Ionkov <lucho@ionkov.net>
Cc: Christian Schoenebeck <linux_oss@crudebyte.com>,
	David Howells <dhowells@redhat.com>,
	Pierre Barre <pierre@barre.sh>,
	Thorsten Leemhuis <regressions@leemhuis.info>,
	v9fs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	regressions@lists.linux.dev,
	Michael Mulqueen <mike@method-b.uk>
Subject: [PATCH 1/3] 9p: fix i_size update race in getattr with writeback caching
Date: Mon, 14 Dec 2026 17:14:24 +0000
Message-ID: <20261214171426.1490134-2-mike@method-b.uk>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261214171426.1490134-1-mike@method-b.uk>
References: <20261214171426.1490134-1-mike@method-b.uk>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Pierre Barre <pierre@barre.sh>

With writeback caching (cache=mmap), v9fs_stat2inode() and
v9fs_stat2inode_dotl() unconditionally overwrite i_size from the server
response, even when dirty pages may exist locally. This causes processes
using lseek(SEEK_END) to see incorrect file sizes, leading to data
corruption when extending files while concurrent stat() calls occur.

Fix by passing V9FS_STAT2INODE_KEEP_ISIZE when CACHE_WRITEBACK is
enabled to preserve the client's authoritative i_size.

Fixes: d9bc0d11e33b ("fs/9p: Consolidate file operations and add readahead and writeback")
Cc: stable@vger.kernel.org
Signed-off-by: Pierre Barre <pierre@barre.sh>
Link: https://lore.kernel.org/v9fs/20251227180137.730385-1-pierre@barre.sh/
Tested-by: Michael Mulqueen <mike@method-b.uk>
Signed-off-by: Michael Mulqueen <mike@method-b.uk>
---
 fs/9p/vfs_inode.c      | 7 ++++++-
 fs/9p/vfs_inode_dotl.c | 7 ++++++-
 2 files changed, 12 insertions(+), 2 deletions(-)

diff --git a/fs/9p/vfs_inode.c b/fs/9p/vfs_inode.c
index 73776416902c..d9207b8c2308 100644
--- a/fs/9p/vfs_inode.c
+++ b/fs/9p/vfs_inode.c
@@ -1016,7 +1016,12 @@ v9fs_vfs_getattr(const struct mnt_idmap *idmap, const struct path *path,
 	if (IS_ERR(st))
 		return PTR_ERR(st);
 
-	v9fs_stat2inode(st, d_inode(dentry), dentry->d_sb, 0);
+	/*
+	 * With writeback caching, the client is authoritative for i_size.
+	 * Don't let the server overwrite it with a potentially stale value.
+	 */
+	v9fs_stat2inode(st, d_inode(dentry), dentry->d_sb,
+		(v9ses->cache & CACHE_WRITEBACK) ? V9FS_STAT2INODE_KEEP_ISIZE : 0);
 	generic_fillattr(&nop_mnt_idmap, request_mask, d_inode(dentry), stat);
 
 	p9stat_free(st);
diff --git a/fs/9p/vfs_inode_dotl.c b/fs/9p/vfs_inode_dotl.c
index b224a0893177..2cef6af94df2 100644
--- a/fs/9p/vfs_inode_dotl.c
+++ b/fs/9p/vfs_inode_dotl.c
@@ -471,7 +471,12 @@ v9fs_vfs_getattr_dotl(const struct mnt_idmap *idmap,
 	if (IS_ERR(st))
 		return PTR_ERR(st);
 
-	v9fs_stat2inode_dotl(st, d_inode(dentry), 0);
+	/*
+	 * With writeback caching, the client is authoritative for i_size.
+	 * Don't let the server overwrite it with a potentially stale value.
+	 */
+	v9fs_stat2inode_dotl(st, d_inode(dentry),
+		(v9ses->cache & CACHE_WRITEBACK) ? V9FS_STAT2INODE_KEEP_ISIZE : 0);
 	generic_fillattr(&nop_mnt_idmap, request_mask, d_inode(dentry), stat);
 	/* Change block size to what the server returned */
 	stat->blksize = st->st_blksize;
-- 
2.53.0

