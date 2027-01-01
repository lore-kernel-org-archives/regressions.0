Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798821241;
	b=ryxxrnsksFyeE3FW0JKk2L/kNCrKncGLtURxxfx1GJtGs59aDMdwI1Lbw02cAU7HGUqx
	 14agG73+RNQXDgLgLqGV90pSRdYQZ7OLS5cBlwkPbpXCzCP0Urxww2AYFNtG+1Z8Ejs00
	 doG7Sz7iPvHEO0B09h2s7gFJ8ahrg8ZM3srq1JPOa/mWV2+TStviQRLHDJNew6A1Shsbw
	 OjjNbLKQYGDjvaw5FA+ERyRIXdy+cTBhlQkBXEqcXFmQ5jYOjKQ2Wr68puWAqqr6YmEXK
	 7Pt+Mi48Wlvu4jIqguIYex30hotEKamMYvjPKwBrQwdYEpXz9gSn3UsIx1ZD2we4vdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798821241;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rMYy9fWSQa39KK1EH1viPRVR5zvRV00lf5D8TgojOkQ=;
	b=0ShMdVRJujLpNm1laRnrFglQ2vMdbqyoNWKpLrdLCnpCdnviFmlMJrgOOYA+N4pMSpeA
	 /8LRTbKYh0EGOiTlRq5YV6XW2kxCc4+RsM5MhjoYZeLzz83cXcXCkFr0t3pjv0CD0VIi8
	 ECixY2yEp2/eem3oM5qKcS0UaITCDvvwQ2mUVKqr+9FtFgC5e1cos0F7hcX7r1m6QyhX6
	 dgm5GBDQanu3PHVfK5vT/McQqPihEsDq6PUknPyy1ewMFzy6Y1PPEKve8OtYoFvxk5UKv
	 DSlogDX8TRrtu5dGx45/GcIcBoYYKN7fveVtBC2gJD4K7awQXnHIpLHXXXOFzBPNubg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bFEccoSH;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC3F4606A31F
	for <regressions@lists.linux.dev>; Fri,  1 Jan 2027 16:34:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC3F4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bFEccoSH
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4f16b711e33so3097335f8f.2
        for <regressions@lists.linux.dev>; Fri, 01 Jan 2027 08:34:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798821239; x=1799426039; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rMYy9fWSQa39KK1EH1viPRVR5zvRV00lf5D8TgojOkQ=;
        b=bFEccoSHAAI7Mn9K7mPpoQthSYIanM1tNXOBABvfiHpvgM2so7L+zJXXjDPSJne1pJ
         WxT/sxPKLgfbVUs/9DQYTp0H5wk6LXseM54suCh/j5ggr4HYsMcXuZcQyw9IWZRLrCm9
         OKCeAnpvVz0TOnnCYQBaY4j1NGGBKHTNIZqcJ0oqSR40uIWHYRb6vUpSTagsfMYxPmjb
         3UjpxvLR00wzE4PxAQzNtXXY5YuESmY5ci16j3SlnnfaoNDkroph+OQeG3f2Eo6CKHu0
         7KWaissLqLCM/H19Db8divZyn4++9guvllbZyHasoU7+VV6tonlG4tXCrXJC+S9apEEd
         Gfrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798821239; x=1799426039;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rMYy9fWSQa39KK1EH1viPRVR5zvRV00lf5D8TgojOkQ=;
        b=z0LfWXjA4sL3PlhvprGkbFZFrK3jFE1HcJTcBpQ8ML0NfwvQZYxRzPx0o2DM1LOqL+
         w0yEyjy6kFkkfjIMMebY9Iw2LME8kpCRqmTau727CKIca8fgVvCApMxnbK6P6eCoW/wm
         1BPF4K19O4opbQVSERc8GG3XBMZ5qSf5yvg/VYIDawDq48oYbF3ojo17EPbSjJQixLc/
         wzl3LJCayWlwQ7MsMRNepb4MzJmYsRjgPQ/TZ1csDpqIXaQLeRe3wOA6ST1ANZO7S7h3
         yBd56QdZDxGTEq49AE7MmG4RSnvLmchARf2bNCepdBDAEFE032cXX+p0EbhusJjMYPMw
         qczw==
X-Forwarded-Encrypted: i=1; AL+hErFnl/4f/w52zvULreTTG00b9+WLT9gZu+WJ0oOt/PPJ/p7bw2l8oRcBPnAno6KQjcuZriF1+bYcYdiHLQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFkvGVML/IcL+5BT/PwxVm7zZQFRZRQsVUfV8ikNKiTwqtwCZNW
	oy0uj29FFJfIuOdjMUJhK5PTr0bD8YgTWxxi1e4hTosrpV7cQQ+AKlj0
X-Gm-Gg: AZFdTZcZ03H05KgzLcj7WfMm8ZtzcsUNbIvqRLZD4rH1Cyjg/pJ3fzw5NjaocPpismX
	QwIwMpQ8Qp4PusdlSb1FA7BSnQhM2VrBUsS5XTmSsxLGAM7STupgVdAE1EZtxdykmMHOmASoiSn
	4QRAEgINw2HTuRiMRHmQ2tES/9r7/OkyKk5l4be5hWrcg1QYrXl3r3x3kQoL0dZOVOhF+f25Bh1
	Fe733MuB4UfZn9xpc26vM/+ZcszpSgBBGPmpsWRnjz1paKbjYJ1vLlGeSd7dH92l/+c7FjM74uU
	7B8CpxUQod2L1MPFCpge4PA4zbpEAfv1wexlKaIRLILnXqtcoBknwmG+uoR3VZyHicROh2n9Zaj
	zH7/UMmb1H/NujKuhtkIhZvBHFWSQoQYDh67brG6nHik0g9M1A8rzT7txCSDwMIfWo92DMpWwYh
	BGdRI7sXUrzjg9CAWS5bWgbF+s7KeibCENxPRjfEUyeCQwo3cJP6OxcuAFS1kK23QaLsN01w1fO
	Hh7hsbNBqbyjxoiB5i0ZFkx4+TZsI0B/CkxJ1LmsqKgCC9T30nOMksLYjl26XTjCAuGXSz8hsKI
	KwkC+cRXN241NDPVqp4TKRnpnkZt75XWodg=
X-Received: by 2002:a05:6000:2085:b0:4f1:5c06:7671 with SMTP id ffacd0b85a97d-4f15c067a15mr31582409f8f.26.1798821239185;
        Fri, 01 Jan 2027 08:33:59 -0800 (PST)
Received: from LENOVO.zte.com.cn ([178.135.16.214])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm82670923f8f.9.2027.01.01.08.33.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 08:33:58 -0800 (PST)
From: Karim Al Houssam al Jobeily <karimjobeily@gmail.com>
To: Carlos Maiolino <cem@kernel.org>
Cc: Brian Foster <bfoster@redhat.com>,
	Christoph Hellwig <hch@lst.de>,
	"Darrick J. Wong" <djwong@kernel.org>,
	Jan Kara <jack@suse.cz>,
	linux-xfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH 1/2] xfs: write back the EOF folio before zeroing for a write beyond EOF
Date: Fri,  1 Jan 2027 18:32:50 +0200
Message-ID: <20270101163252.471705-2-karimjobeily@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270101163252.471705-1-karimjobeily@gmail.com>
References: <20270101163252.471705-1-karimjobeily@gmail.com>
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

With blocksize < PAGE_SIZE, the folio that straddles EOF can hold data
in blocks beyond EOF that are holes: a store through a shared mapping
can go anywhere up to the end of the page, while ->page_mkwrite only
reserves blocks up to EOF.

For a write that starts beyond EOF, xfs_file_write_zero_eof() zeroes
from EOF to the start of the write. Until commit c770f997a422 ("xfs:
only flush when COW fork blocks overlap data fork holes") that zero
range wrote such a folio back, as it flushed dirty page cache over a
hole. Writeback zeroes the folio beyond EOF and write-protects it.
Since that commit, a hole without COW blocks over it is skipped without
a look at the page cache, and the folio stays as it is.

A buffered write still gets pagecache_isize_extended() from iomap once
i_size is updated. A direct write does not, and it writes back and
invalidates the page cache over its own range only. So after a direct
write that starts beyond EOF, in a later page:

	pwrite(fd, buf, 1000, 0);		/* 1k blocksize */
	p = mmap(NULL, 4096, PROT_READ | PROT_WRITE, MAP_SHARED, fd, 0);
	p[0] = 1;
	memset(p + 3600, 0xee, 400);
	pwrite(dfd, abuf, 4096, 8192);		/* O_DIRECT */
	pread(fd, buf, 4096, 0);		/* 1) */
	memset(p + 1500, 0x44, 2000);
	msync(p, 4096, MS_SYNC);		/* 2) */

1) Bytes 3600..3999 read back as 0xee instead of zeroes. They are
   written to disk if a later write allocates that block.

2) The stores to 1500..3499 do not fault, as the folio is still mapped
   writable, so no blocks are reserved for them. Writeback skips them,
   msync() returns 0, and they read back as zeroes once the folio is
   evicted.

fsx from fstests shows it as well. With 1k and 2k blocks, 9 of 10 runs
of

	fsx -q -S 0 -e 1 -Z -r 4096 -w 4096 -t 4096 -N 20000 <file>

fail, after 494 to 11636 operations.

Write the folio with EOF back before the zero range again if the block
size is smaller than the page size. For a buffered write this also
means that what was stored beyond EOF is zeroed before i_size moves,
as it was before that commit, and not only afterwards and only if the
folio is still dirty by then.

Found with a randomized file operation tester that compares every read
with an in-memory model and stores data beyond EOF through mmap, run
on User Mode Linux; the sequence above was reduced from its failures.
An AI coding assistant (Claude) was used to write the tester, to
analyse the failures and to prepare this patch.

Fixes: c770f997a422 ("xfs: only flush when COW fork blocks overlap data fork holes")
Cc: stable@vger.kernel.org # v7.1+
Signed-off-by: Karim Al Houssam al Jobeily <karimjobeily@gmail.com>
---
I built c770f997a422 and its parent a8eb41376df9: the parent passes the
sequence above and 20000 operations of the fsx line, the commit fails
both (400 stale and 2000 lost bytes; fsx after 3638 operations). That
is one fsx run each, with a random seed.

The writeback is done here and not in the zero range itself, where the
flush was before, because a write beyond EOF is the only case I found
that needs it: ftruncate(), fallocate(), FALLOC_FL_ZERO_RANGE, clone
and copy_file_range() that extend the file in the same way give the
right result without it. Brian, if you would rather have the folio
batch pick up a dirty folio over a hole beyond EOF, note that zeroing
it there does not write-protect it, so 2) is then left to patch 2.

The zoned iomap_begin still flushes a dirty hole (2f46c239fce6), so I
expect zoned inodes not to be affected; I could not test them.

 fs/xfs/xfs_file.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/fs/xfs/xfs_file.c b/fs/xfs/xfs_file.c
index f55a2de84..6a493d368 100644
--- a/fs/xfs/xfs_file.c
+++ b/fs/xfs/xfs_file.c
@@ -429,7 +429,21 @@ xfs_file_write_zero_eof(
 	trace_xfs_zero_eof(ip, isize, iocb->ki_pos - isize);
 
 	xfs_ilock(ip, XFS_MMAPLOCK_EXCL);
-	error = xfs_zero_range(ip, isize, iocb->ki_pos - isize, ac, NULL);
+
+	/*
+	 * If the block size is smaller than the page size, the folio that
+	 * straddles EOF can hold data that was stored through a mapping in
+	 * blocks beyond EOF.  Those blocks are holes, which xfs_zero_range()
+	 * skips.  Write the folio back first: that zeroes it beyond EOF and
+	 * write-protects it.
+	 */
+	error = 0;
+	if (i_blocksize(VFS_I(ip)) < PAGE_SIZE)
+		error = filemap_write_and_wait_range(VFS_I(ip)->i_mapping,
+				isize, isize);
+	if (!error)
+		error = xfs_zero_range(ip, isize, iocb->ki_pos - isize, ac,
+				NULL);
 	xfs_iunlock(ip, XFS_MMAPLOCK_EXCL);
 
 	return error;
-- 
2.43.0

