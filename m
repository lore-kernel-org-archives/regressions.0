Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268532;
	b=dyZMAkZOslNKT1FCIwYiK+3GyJL7ICkqxCMXQE2rZJLR5nwWtDg9ZDYLy8uOFhc58faF
	 qYyWp70r6qmSo9oJ/FGqDggJtcfMdaqnLQgi9jLu1RVDGElWuHaQiGEtL6ysXQm2JBYi+
	 90yNnVs+bJ79lJBOvEeXbnlpb6bcif8YNN3+31/ilZ/7zoeAjNc0dgSCxN7JL3lmxllDy
	 waabxP7D6/5+OMqMCFCs9RoLTYVJ5C6ZPWg/Jg5iiWAVEASq3mtg/QYiH0AYFbkD+nj07
	 aPowNj8nXxOz4LpINiw6LGZM5CZwgh6Q/BlzHx6e42u1MiR8XmGlYmB10OcOuwDAdcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268532;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AB04JvA9kK0F2hlCMmIVibRO/AMtlfFL4hmRheOg1qY=;
	b=wLenn3Fzj5DVtxkCkA+z7EtFpjMRdI88WozyHQdOKolEkleczQ9sCnIHQ66ZZl5db0jE
	 X9UWquq9EDdgPcH069rCFzkaDolqCMKi0js04FOdxArYmwkex6vUpVIJzBKSbSg5PKvUy
	 LlbQzatoYjkEOVg2PyFUuL1YWfgttdvLkVxciB0tLAmw52GsfuAUdGkfmuJCNuQvKtRLl
	 Q8Cxti8Vm1LDs8xFSNEwy5NqRJbVqjpTdOUDdrfnXvMZRzUbK6KsmmjBIDBwWVwixiFSJ
	 futkzzhKjbs/iCoOxZ5DWPuuaNvmWP3Gt7xNBrSOctMCAWUBg2xrZPieDCA2zglpTdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=method-b.uk;
	spf=pass smtp.mailfrom=method-b.uk;
	dkim=pass header.d=method-b.uk header.i=@method-b.uk header.a=rsa-sha256 header.s=google header.b="Iws/EZO6";
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C894E606A32F
	for <regressions@lists.linux.dev>; Mon, 14 Dec 2026 17:15:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C894E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=method-b.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=method-b.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=method-b.uk header.i=@method-b.uk header.a=rsa-sha256 header.s=google header.b=Iws/EZO6
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-49d05d51553so26732055e9.2
        for <regressions@lists.linux.dev>; Mon, 14 Dec 2026 09:15:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=method-b.uk; s=google; t=1797268530; x=1797873330; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AB04JvA9kK0F2hlCMmIVibRO/AMtlfFL4hmRheOg1qY=;
        b=Iws/EZO6fQ1O6krLdwykBIdSJAm8MJJzXygBwx2hPwrn6rQVCBX27+knIYV0DKkUZn
         TpvLq9RfAu7BZAK4KjIRvoo6N6yKWzZHOY+5gRMbSqjMdi/pffg6Ent/HU1ynOww43ek
         /tlDrwkwoPH2EHpAia4KmiJrmyfHoWqPFvkmI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797268530; x=1797873330;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AB04JvA9kK0F2hlCMmIVibRO/AMtlfFL4hmRheOg1qY=;
        b=i3dQxEZEz3LATYIcNa5Hsl9BD2aUnQkMyHloTR9oNBSxLJSxim0j0KZPbalJFZMJz5
         vSPEOqCsvnmjazMwnmmSL18v2OkWsdgmahffLq1q95AiLSVZgFaSyp4Dv9j7UQ/NliWq
         l3ySE+JLqaSk7m3eCZ3f9Em/j+8GWtrMG8uUudU3xuyGHRnL5HnrUOzl2PQJ93F7wf27
         Y9YSAEagiZJPuzC5kvFzJDPJNRVnR1RSdBPg6KLAgtJcJNOpw/KPyiYJU7ie+NWAZqj7
         OUKt02xnJeW5Q1dmKIO5DDZ9jJGvwV55molBBcnlSpPOSa4+hOziEOVk/PvIle11iCQX
         svJQ==
X-Forwarded-Encrypted: i=1; AL+hErHx95FrVnQHywVTAt3jCwokbVq7CEwwHKOwZkBAsGsZVBP9Dr1HHbmOWIsLBNDZXixG95HE8J2ZWKAt+Q==@lists.linux.dev
X-Gm-Message-State: APuU4Z/y5hng0r6uhKxrSGtYrqsSomASoYQ7jItPaeL8TYQwFx0TNyfz
	WExrO9Ieq/lUoFuuzFtH4W4IHApQ1GP+eqBHxpDauTY64vnnyobhhm0Hji9gYJxs59A=
X-Gm-Gg: AZFdTZeAIxu+A+bpYSE9qXjRRqddovMe5Bm+po3SK74D7+tT79MbjL3AtFZRPXSZr4G
	t0nkx1yNV4gj4bU5yJEBypDbj8Lt1H4M53qkQPcPveLbFNuGB/bWe84emF2M/h/NvYwrpGl4Q3u
	GsxXVITJDHZD9CjS8R2lGkk9wG1PF3NNscGH8nXu+XxXBVba42tRARMnuzD1xmSMMJGY0xYlyJ5
	jJxhurl1iTz7wp6raLXt+SsKhhMxJqZabimfzHZbll3X88m7GFWu4pTxbCCqr0aZye2jQb5IQUn
	SaP7LJHKZbQcpVddL6wIUHiBaDCZXBPVgyR83c/B/w94EKRb9HZP+V9lkh6tR6+HBWhA2uppBIT
	ZDg1wM6+Xp1Q2oK4MkKhWHA3NtnSsWh89oXCNal2UyxXmYeoHR1Uc2AlBOGGb9gdxh4Zs/81GIC
	bgLF8LCPqFRTJFlvuMWdebk0VQMKSYdsfzUKpATJrZaMVIcJHJhhIkrsckDa2Jz5rb8uWsxUuYC
	t8l68FjgFmIm+aYHSum9Z+TQ6t5PI1fP9WLzZvLwHwGmob+skdU17TntL338nhE4zTVCMuLg0cy
	njWOHdWAD8ren56Z/apM6pNdizRuAC9XZvHcj43PEGFOJZSrdo1YfYMl7ivdmstnCsbxwGiq991
	nBG/Ptq4mjufgXOjVNFoDGBz75TDyOCsdCgaIuS7lhfiL6Qk=
X-Received: by 2002:a05:600c:310f:b0:4bb:d968:7cd6 with SMTP id 5b1f17b1804b1-4bc3688d821mr123778575e9.8.1797268529438;
        Mon, 14 Dec 2026 09:15:29 -0800 (PST)
Received: from mbl-desktop5.home ([193.9.15.111])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd87fca15csm19546785e9.4.2026.12.14.09.15.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:15:28 -0800 (PST)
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
Subject: [PATCH 3/3] 9p: fix NULL deref in v9fs_vfs_getattr_dotl()
Date: Mon, 14 Dec 2026 17:14:26 +0000
Message-ID: <20261214171426.1490134-4-mike@method-b.uk>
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

The previous patch adds two early exits that jump to the fill: label
before st has been set, so the code there dereferences NULL. A stat()
on a cache=loose mount hits it, and so does any
statx(AT_STATX_DONT_SYNC), which umount(8) does on every cache mode.

Only touch st if we actually got one.

Signed-off-by: Michael Mulqueen <mike@method-b.uk>
---
 fs/9p/vfs_inode_dotl.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/fs/9p/vfs_inode_dotl.c b/fs/9p/vfs_inode_dotl.c
index e7b7053c82f2..69b37148d358 100644
--- a/fs/9p/vfs_inode_dotl.c
+++ b/fs/9p/vfs_inode_dotl.c
@@ -492,9 +492,10 @@ v9fs_vfs_getattr_dotl(const struct mnt_idmap *idmap,
 fill:
 	generic_fillattr(&nop_mnt_idmap, request_mask, inode, stat);
 	/* Change block size to what the server returned */
-	stat->blksize = st->st_blksize;
-
-	kfree(st);
+	if (st) {
+		stat->blksize = st->st_blksize;
+		kfree(st);
+	}
 	return 0;
 }
 
-- 
2.53.0

