Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394449;
	b=X7BQa4M9AkSUrrOsg5yPxdxEJX5zMyoJNHt+DXX3GoOdlwB4Mvluwh/LGUp6FAIFuye/
	 x8rwxafcRmet3dprfI9L9NVegg1YviFd9mDOCj2E4S6sAN2bVplPVXePCL1BIX8gTUJJQ
	 rXFc1iu8SMF/rLaRFF+r7eB/1WAgjaHXWz8PvPO/xeenALFCcG1H/rvhK/PF2cxnT8oTe
	 oo+/69bC6+nBLGJ/BGup5W0qEPlcWOGkA5yEl6MJPqVd/WYMQtdWj5wOMocn2qtTUpTFw
	 RUC0tXJbM3bQ8MUCcnmXf7PaqGt0rRuMeuAglnkjenuGPT/g6lfr0Qfln8hxSZLJQbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394449;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=kHelPlkCpQdz9cmXZ9l301MOAvEIDqUpL0llBWHcF8U=;
	b=Mo+UfByasDEk5MyvCKqPpXHGoR7LAUG8TD3zfmeDaKX4KaPjeL/tQZDvNTbRUCLAU/RE
	 TEPa+NDzYWeGPtpX0jHKxNJRWBobYe7V0t9OskPng4xCgSWGwJiglvv0Mfdioe38iH42u
	 kSDa1x1zqDCNh75L7ZtybWhHomKYV4olNMHpn4p6CvUgeO1FbaN5jzBwEMma/1C4RtFac
	 tDrnu+NTlzet5nSwMEL/ciJ7TBw/qFUFq86AHFREF+ivuG+kLnHZ2DLBAJHBX3UEPxzHZ
	 /0LLaZucZCAcANz3DBF8idVxMUD/MU/uD7fFIhm/92romBkGFjvr7pQC0+egQ8uIXTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=debian.org;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pk5QVy9h;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94A74606A336
	for <regressions@lists.linux.dev>; Fri,  4 Dec 2026 14:27:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94A74606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pk5QVy9h
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so7767715e9.0
        for <regressions@lists.linux.dev>; Fri, 04 Dec 2026 06:27:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796394448; x=1796999248; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kHelPlkCpQdz9cmXZ9l301MOAvEIDqUpL0llBWHcF8U=;
        b=Pk5QVy9hOGk9QeEXJ4Uky9fyPU7tmpjwamchVqUE/+lNgRX0VUaueDzeovwP/FITtG
         crDjpUdUEm3cKzJTS3h91hYbwgDYOqN34OoplFjUGz4RLXeVJtsRmQ8/WX8MQBBTH82z
         uFIzxx26XwYkOtlj2jG4azK1W/viaakhACLUhAzZA96s2UXTvcV8N3XWvrb6g0vvCLsd
         MBbNbpzLJHBAb1raA0lWOXSQadOP4ALr1/zTDeiiQkqckTOvn/2XR+7PJxaR8J1zYGYZ
         5WEMu5jB65U4kJpK5Tp44NyuSZ5nfR/qW0PcfZTVEpyICyDIRbgW2SXXoq4VxNJB52py
         ULBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796394448; x=1796999248;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kHelPlkCpQdz9cmXZ9l301MOAvEIDqUpL0llBWHcF8U=;
        b=WBWJq59UqQPjYYapt1o+UsrVwhtd3QmJcUwnXyHvqt8dXrG3aLyD3qQtA6s/vTRpL+
         GKK7bJpRVy/ynagtYeuGSwctN4k6LstwhB2ibgyQfot0W7bXrKwVLgKjXbgWOInrqRP5
         qshESg28vWofjzNEg8dfIsu06ySw0RT5AwE3udeNNPwhFT52Xs3KqSIFlunB71IPRtvW
         JjQpLVa6tkaXQl3+nbESpOZ9NjhpWDpzD4C2ZoH+A5mebTyc2MHvVZpfapGPVMkkEsTN
         CGuD1VyU7lOftZcdYF9BnC0RtmpXoIciL28QddM6uU+X4yVP3DkFTa1Vhr3k7rkSYYVX
         Rm6A==
X-Forwarded-Encrypted: i=1; AL+hErFT0mCpgv/u8UbMFbgBsMUKg0VnFs2yk8RM8grcm6i4KvXYHeekQat7d6iInvas9OZkJNmKyTpXSMZuTw==@lists.linux.dev
X-Gm-Message-State: APuU4Z/6iM+bOCgFNnXtVWCxfcd/knArqPFpT/vJhgXbsvbOgJyssRkg
	3laMmIcwjVbGFhD3SgcipP5NrVqVUfiguPjwOIgOuA08fP3xJtD5CEeF
X-Gm-Gg: AZFdTZcV8w122mP/YhW73Qj6C1VQQ+RqvcOeCoTtieoeInOezPvUMcw8Azsh3/bp/QZ
	DAi9cgx5Fi2NWvor6N1QzXnmXfeXpykdcYQIMcOm6n/hycgq8NBTb8WL3kW3+tXivZ180UuoP8P
	GSmt8nwZ/JPjkpblCePIUMzaB2kOCbyMXy1bodLyalsOb3IRCd07XyiKkSyaA9tGLobMpqez/M1
	OJ+r4wPgiu2uJUJ+NpXX7Prj/brxFi4uJZ1bEoGYEU2t+qAMY17zN4R1xVDx2GIr/T4Cis5kM/M
	CtbHaInn9LDXw7Tt/skk8qfWwS8LFrf5F8hEj63qLXZpP/BZ1YcCcy9Vb1L5hT19H0JXUoFoqpL
	Q6p5azFqVh0N4QTdi7hG6oU0ID+fF8xUKhusAKQNyDlIlU9QXUOzRwDkb5lXdyjLjII3a2NaekL
	ukaJ4IaKgxKZFvRR+hXQKjU6M2TvkyvbaZL7wGnOP6kE4ImHr7rZRlt33z6dcf3B+VviGL51GVz
	kI8k7XNliHHOvHwGMVpWfBsT14c470tdkK/+xW3rdjvCu9JaAVnDnst6SAGZ+yfOdXaDOFtrR3L
	gu9VvBEHMdcd/2SPG1AGki9sKGZzscJt1yk9m7j8FHRI8lqSrHLO3Q3Ok4tnpgV1
X-Received: by 2002:a05:600c:a4d:b0:4af:c210:5b3f with SMTP id 5b1f17b1804b1-4bbeb8c92b2mr43670755e9.24.1796394447788;
        Fri, 04 Dec 2026 06:27:27 -0800 (PST)
Received: from eldamar.lan (c-82-192-247-196.customer.ggaweb.ch. [82.192.247.196])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbeb6f0085sm45487935e9.4.2026.12.04.06.27.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:27:27 -0800 (PST)
Sender: Salvatore Bonaccorso <salvatore.bonaccorso@gmail.com>
Received: by eldamar.lan (Postfix, from userid 1000)
	id 969A1DC0535; Fri, 04 Dec 2026 15:27:26 +0100 (CET)
From: Salvatore Bonaccorso <carnil@debian.org>
To: Julien Leclerc <julien.leclerc@saatchi.fr>,
	Jeff Layton <jlayton@kernel.org>
Cc: linux-nfs@vger.kernel.org,
	1153524@bugs.debian.org,
	Chuck Lever <chuck.lever@oracle.com>,
	regressions@lists.linux.dev,
	stable@vger.kernel.org,
	Benjamin Coddington <bcodding@redhat.com>,
	Christian Brauner <brauner@kernel.org>,
	Salvatore Bonaccorso <carnil@debian.org>
Subject: [PATCH 3/4] NLM/NFSD: Fix lock notifications for async-capable filesystems
Date: Fri,  4 Dec 2026 15:20:31 +0100
Message-ID: <20261204142703.1100372-4-carnil@debian.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261204142703.1100372-1-carnil@debian.org>
References: <20261204142703.1100372-1-carnil@debian.org>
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

From: Benjamin Coddington <bcodding@redhat.com>

commit 7e64c5bc497cf17872b38003307f320e8f077880 upstream.

Instead of checking just the exportfs flag, use the new
locks_can_async_lock() helper which allows NLM and NFSD to once again
support lock notifications for all filesystems which use posix_lock_file().

Signed-off-by: Benjamin Coddington <bcodding@redhat.com>
Link: https://lore.kernel.org/r/865c40da44af67939e8eb560d17a26c9c50f23e0.1726083391.git.bcodding@redhat.com
Reviewed-by: Jeff Layton <jlayton@kernel.org>
Signed-off-by: Christian Brauner <brauner@kernel.org>
Signed-off-by: Salvatore Bonaccorso <carnil@debian.org>
---
 fs/lockd/svclock.c  |  7 +++----
 fs/nfsd/nfs4state.c | 19 ++++---------------
 2 files changed, 7 insertions(+), 19 deletions(-)

diff --git a/fs/lockd/svclock.c b/fs/lockd/svclock.c
index ab5e9ba9015b..73204014d2c7 100644
--- a/fs/lockd/svclock.c
+++ b/fs/lockd/svclock.c
@@ -30,7 +30,6 @@
 #include <linux/sunrpc/svc_xprt.h>
 #include <linux/lockd/nlm.h>
 #include <linux/lockd/lockd.h>
-#include <linux/exportfs.h>
 
 #define NLMDBG_FACILITY		NLMDBG_SVCLOCK
 
@@ -481,7 +480,7 @@ nlmsvc_lock(struct svc_rqst *rqstp, struct nlm_file *file,
 	    struct nlm_host *host, struct nlm_lock *lock, int wait,
 	    struct nlm_cookie *cookie, int reclaim)
 {
-	struct inode		*inode = nlmsvc_file_inode(file);
+	struct inode		*inode __maybe_unused = nlmsvc_file_inode(file);
 	struct nlm_block	*block = NULL;
 	int			error;
 	int			mode;
@@ -496,7 +495,7 @@ nlmsvc_lock(struct svc_rqst *rqstp, struct nlm_file *file,
 				(long long)lock->fl.fl_end,
 				wait);
 
-	if (!exportfs_lock_op_is_async(inode->i_sb->s_export_op)) {
+	if (!locks_can_async_lock(nlmsvc_file_file(file)->f_op)) {
 		async_block = wait;
 		wait = 0;
 	}
@@ -550,7 +549,7 @@ nlmsvc_lock(struct svc_rqst *rqstp, struct nlm_file *file,
 	 * requests on the underlaying ->lock() implementation but
 	 * only one nlm_block to being granted by lm_grant().
 	 */
-	if (exportfs_lock_op_is_async(inode->i_sb->s_export_op) &&
+	if (locks_can_async_lock(nlmsvc_file_file(file)->f_op) &&
 	    !list_empty(&block->b_list)) {
 		spin_unlock(&nlm_blocked_lock);
 		ret = nlm_lck_blocked;
diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index 061ce98eb414..6487d9706de0 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -8369,9 +8369,6 @@ nfsd4_lock(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 	fp = lock_stp->st_stid.sc_file;
 	switch (lock->lk_type) {
 		case NFS4_READW_LT:
-			if (nfsd4_has_session(cstate) ||
-			    exportfs_lock_op_is_async(sb->s_export_op))
-				flags |= FL_SLEEP;
 			fallthrough;
 		case NFS4_READ_LT:
 			spin_lock(&fp->fi_lock);
@@ -8382,9 +8379,6 @@ nfsd4_lock(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 			type = F_RDLCK;
 			break;
 		case NFS4_WRITEW_LT:
-			if (nfsd4_has_session(cstate) ||
-			    exportfs_lock_op_is_async(sb->s_export_op))
-				flags |= FL_SLEEP;
 			fallthrough;
 		case NFS4_WRITE_LT:
 			spin_lock(&fp->fi_lock);
@@ -8404,15 +8398,10 @@ nfsd4_lock(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 		goto out;
 	}
 
-	/*
-	 * Most filesystems with their own ->lock operations will block
-	 * the nfsd thread waiting to acquire the lock.  That leads to
-	 * deadlocks (we don't want every nfsd thread tied up waiting
-	 * for file locks), so don't attempt blocking lock notifications
-	 * on those filesystems:
-	 */
-	if (!exportfs_lock_op_is_async(sb->s_export_op))
-		flags &= ~FL_SLEEP;
+	if (lock->lk_type & (NFS4_READW_LT | NFS4_WRITEW_LT) &&
+		nfsd4_has_session(cstate) &&
+		locks_can_async_lock(nf->nf_file->f_op))
+			flags |= FL_SLEEP;
 
 	nbl = find_or_allocate_block(lock_sop, &fp->fi_fhandle, nn);
 	if (!nbl) {
-- 
2.55.0

