Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394447;
	b=5Jg8d/OZpex9V17smKqDwT4tO8hWE7LzYDpI3XjrFtVc9hHyHAwklqsrDKeG/dPmpxlc
	 Gleoj6nCUcaD1C+VAuizDu7BucIX3o79PWUlbS+1FNtv2BvHatKybVtBRdmSXI4liNmtD
	 wbthkYR9tiDB9FhiRRLwoUIbA6Eq6VrAfudBEwYJ8sY42yLcge1VSD9Xx18YzU+KAsoSz
	 0dayDf8tRFt7YcFFHqMf4KUn/yNST5Pw2EVlnoj8fKBxfVX6c1d5r1zilDVtfl2Z6RVGB
	 XncDBN0TB8Ypm7U29DuRVq4emZILOBUejpO1iLnTwxEpuPKI9tG+9hCHK8EAqYYL/VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394447;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ZHNwUt5G1V9cXQnYhODVKxrV3fgAmNZTG6uqCt2JJXE=;
	b=y6Ug2eB5NOqmcMwEf2XG4Zb+wxhFjleEAeuSjEtt1oziStCZEz9wGfPcFZ2XjibGJDjI
	 tN25m4SZW4OAtSb52epQB/8nZt9vDkgQyUA0DMl2bgFrSPXWYMCESuXFr1oPbHagzI7ql
	 zEfTalFRGBxhywhaeoRtRrUNdSPwAt23mBrWhlfSkC9lU+s7BkrzPK+++N4ZmgvGPBlL+
	 Hu+//tEP3en/pTIEMp2WTS9Y9Gpssvfdr1KtmeOForkGMAfUx2H39d4T43fOZWLugRcQS
	 4wTlsZ0CFlYER4JbAqLLyu0ePjFpIjl3nnXhKSddzgR0oI+9oUze25qTdo//ZvOaDwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=debian.org;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="e3SZ/Dqu";
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD303606A330
	for <regressions@lists.linux.dev>; Fri,  4 Dec 2026 14:27:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD303606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e3SZ/Dqu
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so10861115e9.1
        for <regressions@lists.linux.dev>; Fri, 04 Dec 2026 06:27:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796394445; x=1796999245; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZHNwUt5G1V9cXQnYhODVKxrV3fgAmNZTG6uqCt2JJXE=;
        b=e3SZ/Dqu6wsMEJY1iJgcyT3AffmsTesXqPhI7dfAJDF078JtUM7iluUeRO4s+V7mAc
         fdDCn/cEIo8naAqMfFbrHJrMVt5Yg1EwcvLb5Mw1LxDUBRhURJLDKty+RvhiECGzgV6i
         bjxxT2ACtbAxKiHUDzJyCJ3LfkOvsxCR7VkR2ONrTfoUKjQGfoevqf3blyEKvLydiR7Q
         E+XvyqYF0RYOjcbLyH4rZDHAp3jdbMkLp0eB6ws677/XaChMdno32Jg0GSMq+yvXQDOS
         BWHc1SrXljcXBETRfNMp3JHXB1ds2DXL3s8BvuVTRohYqUB5eagF1meHXTKMNwHnUiFM
         3FhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796394445; x=1796999245;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZHNwUt5G1V9cXQnYhODVKxrV3fgAmNZTG6uqCt2JJXE=;
        b=YrX7BYhIbZL3nBvj5xv1XaIThvpoOhrlw865qnx2UQPt9WkhJOnI/AiKUUOG+G/wrm
         uvfkM9pG5mC/oTQ9ks7wsDCfvNCd0tQ/vRFeNxfzkylaenTiQc6GL/juORmERK4FKHnn
         qsL/VFRmoRPXGDyrm/lErtFyQ67U6ZJ4mQxjRt9gbbSvpXOtyZcHlAufTQRHLn55w9JF
         Ex/f1Rbegn5oc9yspOmj4Y3zzxxw7micCfZo03lxRw/zdHWbZVN6BxOmT33E3hCWno+7
         LltGgLc5L1B0i/LcS5i0qsbrmnwBGm8MrAThPgjduJpTkcrLoPh/lvO7wlPIqvTiaRQf
         RhTA==
X-Forwarded-Encrypted: i=1; AL+hErHMdflw5dQgrgwTXSjKtDJGm9Jk1cgJzsn8/oJxi4XtxcmmhK6pEXFTuVaI5O8KHTDU0rrsNFOZgaQWqQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z8FxAm5jdsc/HQdudC2b/MQleuxXs4vyKHOR8fdKP7BgZgVYos0
	rHNaSUeRppzVJuG/MgjUsX66uo55xhm4yI1C4u3Qi0ryWKAWo0Aj4BV0
X-Gm-Gg: AZFdTZdu6BvadFKNBev1+7eweZ+wUY0dnrB8dagYIZdi7lnVGIkA/6dFOn5pwh85805
	LUMbzQrvaOJqpDclsxYTBkE4AEB7hfPG10BLJNDDS83G37/5HixPVkG/LNwb08M5PHIP/D14DRo
	w4DyGnjajEEjvaTp4MVqcIlpoBaE61idOh9cjS+LHvfYsxWzCpKAGgFObVNyh3QYmSIT4u3FCCZ
	TWN3zkoQolf4eHC2IrawtDLZmLMoH3fkXp/X0Or/GbZyaMk/R7/aZxuPUPE12it2st4UmdUANBi
	NrMmilhC0xThTCofHtNaujg3UJ44N4QTu5zYQQFUIi2AiMrv+PyRbGIkM+WusPvjNs3NzlN8r4X
	b4yLdunx3XaqnWsHs3HB5AJ/ZmLX19ek/ijvpCZ/GoqHPSXkhlNiFd4PzUd48xmzE/qa/wxfhP+
	NMB/sDOkNXhnkylPQ+YF7u1dppTFQ4LyFV2NGwMnCRRL2gKQ8i+WTeMJSpsp9o4sLWFjJhdTqof
	lH/M1P/EEkSK7xccvMISRXRiW6VqKBY94qISjFfXDCPkH7LVIoaddNy5z2s8yYra7bYGThXkA4K
	MdHZfz0BBtthXsJ1wdc/zkw1/esyGczfN2Eyb3ZNg/0/jMIHWymiWdGplEA7QJmV5ZkagntZwwB
	Yh+BfkwxrVA==
X-Received: by 2002:a05:600c:4e52:b0:4b4:a551:681a with SMTP id 5b1f17b1804b1-4bbeb8512bemr44579835e9.3.1796394445148;
        Fri, 04 Dec 2026 06:27:25 -0800 (PST)
Received: from eldamar.lan (c-82-192-247-196.customer.ggaweb.ch. [82.192.247.196])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbeb6f0085sm45486035e9.4.2026.12.04.06.27.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:27:24 -0800 (PST)
Sender: Salvatore Bonaccorso <salvatore.bonaccorso@gmail.com>
Received: by eldamar.lan (Postfix, from userid 1000)
	id 04DEBDC04A2; Fri, 04 Dec 2026 15:27:23 +0100 (CET)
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
Subject: [PATCH 1/4] fs: Introduce FOP_ASYNC_LOCK
Date: Fri,  4 Dec 2026 15:20:29 +0100
Message-ID: <20261204142703.1100372-2-carnil@debian.org>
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

commit 8cf9a01edc216b16b5839eb793ac544d2c97ce97 upstream.

Some lock managers (NLM, kNFSD) fastidiously avoid blocking their
kernel threads while servicing blocking locks.  If a filesystem supports
asynchronous lock requests those lock managers can use notifications to
quickly inform clients they have acquired a file lock.

Historically, only posix_lock_file() was capable of supporting asynchronous
locks so the check for support was simply file_operations->lock(), but with
recent changes in DLM, both GFS2 and OCFS2 also support asynchronous locks
and have started signalling their support with EXPORT_OP_ASYNC_LOCK.

We recently noticed that those changes dropped the checks for whether a
filesystem simply defaults to posix_lock_file(), so async lock
notifications have not been attempted for NLM and NFSv4.1+ for most
filesystems.  While trying to fix this it has become clear that testing
both the export flag combined with testing ->lock() creates quite a
layering mess.  It seems appropriate to signal support with a fop_flag.

Add FOP_ASYNC_LOCK so that filesystems with ->lock() can signal their
capability to handle lock requests asynchronously.  Add a helper for
lock managers to properly test that support.

Signed-off-by: Benjamin Coddington <bcodding@redhat.com>
Link: https://lore.kernel.org/r/3330d5a324abe2ce9c1dafe89cacdc6db41945d1.1726083391.git.bcodding@redhat.com
Reviewed-by: Jeff Layton <jlayton@kernel.org>
Signed-off-by: Christian Brauner <brauner@kernel.org>
[Salvatore Bonaccorso: Resolve conflict in include/linux/fs.h. v6.12
already defines FOP_UNSIGNED_OFFSET as bit 5, so FOP_ASYNC_LOCK goes in
as (1 << 6), its value in v6.13.]
Signed-off-by: Salvatore Bonaccorso <carnil@debian.org>
---
 include/linux/filelock.h | 5 +++++
 include/linux/fs.h       | 2 ++
 2 files changed, 7 insertions(+)

diff --git a/include/linux/filelock.h b/include/linux/filelock.h
index bb44224c6676..c412ded9171e 100644
--- a/include/linux/filelock.h
+++ b/include/linux/filelock.h
@@ -180,6 +180,11 @@ static inline void locks_wake_up(struct file_lock *fl)
 	wake_up(&fl->c.flc_wait);
 }
 
+static inline bool locks_can_async_lock(const struct file_operations *fops)
+{
+	return !fops->lock || fops->fop_flags & FOP_ASYNC_LOCK;
+}
+
 /* fs/locks.c */
 void locks_free_lock_context(struct inode *inode);
 void locks_free_lock(struct file_lock *fl);
diff --git a/include/linux/fs.h b/include/linux/fs.h
index fc63611ac3c6..57a9f2e1e23c 100644
--- a/include/linux/fs.h
+++ b/include/linux/fs.h
@@ -2177,6 +2177,8 @@ struct file_operations {
 #define FOP_HUGE_PAGES		((__force fop_flags_t)(1 << 4))
 /* Treat loff_t as unsigned (e.g., /dev/mem) */
 #define FOP_UNSIGNED_OFFSET	((__force fop_flags_t)(1 << 5))
+/* Supports asynchronous lock callbacks */
+#define FOP_ASYNC_LOCK		((__force fop_flags_t)(1 << 6))
 
 /* Wrap a directory iterator that needs exclusive inode access */
 int wrap_directory_iterator(struct file *, struct dir_context *,
-- 
2.55.0

