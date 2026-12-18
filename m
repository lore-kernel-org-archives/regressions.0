Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797581054;
	b=xEwiJ6yqU4yAK2L78Vum/QcIH+0MwV651uXf7tHOaakp6zSuGvMCQS+Ph9su5OuwNf3T
	 m4NMMgmGJhJH1m8eqQGaGI+mwha5drwMDgYwijKOy1O6F/9KUUSm1w0mRW0VxJcL9uh5r
	 GOB2dlIa2D8ZoMWBSyp9foaytrfXhfe0axOpq1wGpztgj25Sto+G4GhfnV/bIgNb7vEyy
	 Y4ofQDfFP7Y5/uExZxqEqtYT0+yPX0nyd0hDqQWXWfvKX98CUX0fujtMhWbjTcjvzM+K8
	 3flFF1kuhgTRSMNhBKcFDqsNwoFUwVIfNVlgLSJ4gB+8Gw66vCfjwksFYMPI0b2aR7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797581054;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=fipnbuDJES53aRh0SQfz7IrutDcSGuC7zyvAPqFUF9Y=;
	b=zJTiXheHpIlh0rvRuDoeMdEY4nG+ghxa43Ij9gmmyyIEfbU1WGt/ggMiqsHV1M8eutzc
	 H4xEFXb1nL/CZQL1399/LVKPeR9fvc8YXbgbssdYQl6FZTNklpzQ2F9/86Pezj1s8fVRX
	 Sro1o2jVPy+RsNhWcgXMHBztoUhLdjq7SHBRO0QWUmJsImiIVxDovVuwcIVbVXvAlCQtc
	 Gg5/9hszcKPKi6zNeuWYLtVOQeXtiV+glAtet0PNfbf/ioaSzfgZnJuvjqyFT5gzPPB0A
	 fe7N5zEjAZ1rVOagyZJtWBB7hA7Iv2ydvk2qk/WU9bm97OUq9y4P3YiDk+ufRGK6JbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=BHVJY6fc;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4DDF606A32E
	for <regressions@lists.linux.dev>; Fri, 18 Dec 2026 08:04:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4DDF606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=BHVJY6fc
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so3604185e9.1
        for <regressions@lists.linux.dev>; Fri, 18 Dec 2026 00:04:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797581051; x=1798185851; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fipnbuDJES53aRh0SQfz7IrutDcSGuC7zyvAPqFUF9Y=;
        b=BHVJY6fcpkVQCu4qLwWHuBqW3VYogmGGyWUzG91GuUXfANAeCs1LFgHtr0wEbhzIxS
         rRPdGF3UrPkZWXyIZFs/QWNwhWCkXOJ92WN8MKxoZV/9RDS+DhckOuqs4q4CHfS01T0u
         v2maKOFIW+aJeEou3K6Y45ffqlHEnwi74XGP/LlAIePy4FyX94HlXm5H0FVTbqi2GHda
         rjVNPcCTYi+aokq14CpYHQV9nzyHK8UDkcEC69D3vS05uI14GVYQuczKbcr6hyqPW9P9
         abOEfmo6zkx72LuLEch7Sg2UfaH2o9CWQnCjeWl4BVbXWN+5jaxxQ13WyVuK93gxEJJT
         gTPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797581051; x=1798185851;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fipnbuDJES53aRh0SQfz7IrutDcSGuC7zyvAPqFUF9Y=;
        b=nbue7+ifAztPaJNaWJjKQFf5hOrjr202D/1sy+XnI+o7aFr5eQmGygQiHrKpV1zVyp
         Jo8Y8aIkEmEtAkM6JjRmY3wkMMY9icCHiaSNWvPU5OItMuycXgX8ak/atpfaqUYDOteI
         FklSVWd7RQeC50ab77WFKgMQVca+8mIBRu8r7YWn93/L84ahlq/slenhb1BuyPqScdjI
         0ToO++9sRLSml+dXr1j79gcdjcba87QsA7XfxobDaxymflDcT3WuKImcdNhVcm9EYgK6
         wjVtQpl4CrDTXO1Rx6KivIpEvnFUiEjIcxUxz35j9QkZKkUAjfxhEqgXNzOVXNsd6kLh
         FFQA==
X-Forwarded-Encrypted: i=1; AL+hErGoU6/Er8JFSqqeJD+pjuvUhYv22FQPzUV9RBh2O+DO8355yBIc7vVzv1bs6TRLx6E7iYUleSENFrCASg==@lists.linux.dev
X-Gm-Message-State: AB4q+uGcMoyKigXUF/3OxNanjxXSWkzTpsJ/thLhGIPJ92+Ko8F8q/WQ
	4ZEtBO3Z4EpDCzxED3vmzkcGAGo6F7wzgbfp2TNvqwnKfu9L0DCR3lH9c91AeF6zyUs=
X-Gm-Gg: AZFdTZeNgtx6n11qlHXrARtKFsZwf2doW0JjDOq3HLc+SgzkPhpe46ICD7LzNaC3rv4
	Gfy0P4CsXpm7LUtq6Eu1A36Oa/X5f05pb6N8D6KMlKPRa1a0zfKnK7EAMBPkD0s3R/FbVlgEEVa
	XHpbsn5pWCZQQDG4LJCFtZE51WvEUnT/aAcK/SWK9MoA8TSEGQY070t2R4zWFYnw3FkHtn1cN3j
	rXmAbMhMkwBVZG+No4kfU8YtYtt4XdH51x0gQC1+O4Oy0m4NpmXYyWvYQFqA4CJOYCHBQ2gALVe
	nR2/NIeeZZEoe7nribvSMP2lUATHwvhu+W2yFAgu+DcG5qCxQKivrTxbZ6jsE412L3TD3YQ0AxL
	o3GobUz6aQzT1UQv9IlXmOxiUJi9gxOlabOReYhmkz3WGfcWD+yZusab69NUY1K3uPCQlr5yEr5
	w9JtobjQ84Mf010jTVW7RiHUScSXYHo33QdmgDSRBxg9DgYDlmRJoHWl0PXTosHwH9oypMR75A1
	vDcksC5bek8gNw8Gop3lzFAtF2W5xmFIjU2CmJwjiCT685Ccpg+AkUBNzXFQpt4y1aP+4w390wF
	Zj/p49vIOaX+r1xvmCXMXfnvqCbnHG/1YcK+c+7YqJeKvnz+BvCCVrQ7bIgsTDpXJd60F+EOany
	CF7ORAHKr0xub/VBkeTBPWhLVVs2Kvd33Me5NkHYfOYZMk5mrFiLnHKn35rMWlyR4hnL5+TO6Y8
	PCktKjE0dh+PWH2lQ0SlGhPibm9HP/KggohbQDSjg=
X-Received: by 2002:a05:600c:4e8a:b0:4bd:95ad:c44a with SMTP id 5b1f17b1804b1-4bd9e0f30a4mr73156615e9.5.1797581049375;
        Fri, 18 Dec 2026 00:04:09 -0800 (PST)
Received: from localhost.localdomain (90.52.65.37.rev.sfr.net. [37.65.52.90])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec982a2dcbsm7332785f8f.57.2026.12.18.00.04.08
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 00:04:09 -0800 (PST)
From: =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Nass?= <frederic.nass@clyso.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Ming Lei <tom.leiming@gmail.com>,
	"Darrick J. Wong" <djwong@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	Luis Chamberlain <mcgrof@kernel.org>,
	Tal Zussman <tz2294@columbia.edu>,
	Ng Tian Xun <luckilystar08@gmail.com>,
	=?UTF-8?q?Th=C3=A9ophile=20Bastian?= <contact@tobast.fr>,
	Ilya Dryomov <idryomov@gmail.com>,
	ceph-devel@vger.kernel.org,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH] block: don't take i_rwsem in blkdev_llseek()
Date: Fri, 18 Dec 2026 09:03:59 +0100
Message-ID: <20261218080359.19123-1-frederic.nass@clyso.com>
X-Mailer: git-send-email 2.49.0
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since commit c0e473a0d226 ("block: fix race between set_blocksize and
read paths"), buffered reads and writes on a block device hold the bdev
inode's i_rwsem in shared mode across the whole I/O, while
blkdev_llseek() takes it in exclusive mode.  lseek() on a block device
therefore has to wait for the buffered reads in flight on that device
to complete, and readers arriving behind a waiting lseek() have to wait
in turn.  Processes doing lseek() + read() on the same block device end
up running one at a time.

This is visible on any device with noticeable read latency.  With a
dm-delay target adding 100ms to each read, and N processes each doing
20 times "dd bs=100k skip=<random> count=1" on it, each process takes:

  N    before this patch    after this patch
  1          2.1s                 2.1s
  4          8.3s                 2.1s
  8         17.3s                 2.2s

While this runs, all but one of the dd processes are blocked in:

  blkdev_llseek
  ksys_lseek
  do_syscall_64

pread() and O_DIRECT reads are not affected.  The problem was first
reported on an RBD device backed by a slow HDD cluster, after the
commit was backported to 6.1.y.

blkdev_llseek() does not need the lock.  It only passes the device size
to fixed_size_llseek().  i_size_read() is safe without i_rwsem, and the
size of a block device is updated under bd_size_lock rather than
i_rwsem, so the lock never made the size stable in the first place.
The file position is handled by generic_file_llseek_size(), which takes
f_lock for SEEK_CUR where needed.  The lock is a leftover from the time
block_llseek() open coded the f_pos update under i_mutex: commit
5d48f3a2de56 ("block_dev: switch to fixed_size_llseek()") removed the
open coded update but kept the mutex.

Remove it.

The regression was root-caused, and this patch and its tests were
prepared, with the help of an AI coding assistant (Claude Code).

Fixes: c0e473a0d226 ("block: fix race between set_blocksize and read paths")
Cc: stable@vger.kernel.org
Reported-by: Théophile Bastian <contact@tobast.fr>
Closes: https://lists.ceph.io/hyperkitty/list/ceph-users@ceph.io/thread/P3YST27UQPQ7KREREY6OZUHWADOLIGFX/
Link: https://lore.kernel.org/linux-block/CAFgQXt9Z6DJ6mrkhDwbeu3Qaj7F2e2oDOre8cecNbDGjeBCmmQ@mail.gmail.com/
Signed-off-by: Frédéric Nass <frederic.nass@clyso.com>
Reviewed-by: Ming Lei <tom.leiming@gmail.com>
---
This is the formal submission of the diff from the regression report
linked above, as Ming asked there.  The code change is the same.  Ming's
Reviewed-by was given in that thread.  Ng Tian Xun also reported testing
it there on x86-64 and arm64.

My own tests were done in a KVM guest on v7.4-rc7 (741be8d29b7e) and on
v6.1.187, the stable release the problem was reported against.

Reproducer (dm-delay adding 100ms to each read, over a sparse loop file):

	truncate -s 2400M /tmp/loop.img
	L=$(losetup -f --show /tmp/loop.img)
	dmsetup create slow --table "0 $(blockdev --getsz $L) delay $L 0 100"
	D=/dev/mapper/slow
	loop() {
		RANDOM=$1
		for _ in $(seq 20); do
			dd if=$D bs=100k skip=$((RANDOM % 22500)) count=1 \
				of=/dev/null 2>/dev/null
		done
	}
	time loop 1
	time (for i in 1 2 3 4; do loop $i & done; wait)

Time per process, before -> after:

	            1 process      4 processes     8 processes
	v7.4-rc7    2.1s -> 2.1s   8.3s -> 2.1s    17.3s -> 2.2s
	v6.1.187    2.1s -> 2.1s   8.3s -> 2.1s    19.7s -> 2.2s

Also checked:
- lseek() results on a loop device for SEEK_SET/SEEK_CUR/SEEK_END with
  in-range and out-of-range offsets, SEEK_DATA/SEEK_HOLE, and SEEK_END
  after growing and shrinking the device: identical before and after.
- 90s of lseek()/read() from 8 threads plus buffered writes, racing with
  BLKBSZSET, loop device resizes and BLKDISCARD, on a PROVE_LOCKING +
  KASAN build of the patched v7.4-rc7: no warning, no lockdep or KASAN
  report.
- The patch applies as is to linux-6.1.y, linux-6.6.y, linux-6.12.y and
  linux-6.18.y.

Not tested: blktests, xfstests, 32-bit, architectures other than x86_64.

 block/fops.c | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/block/fops.c b/block/fops.c
index 084379778..acc60a0b5 100644
--- a/block/fops.c
+++ b/block/fops.c
@@ -587,12 +587,8 @@ const struct address_space_operations def_blk_aops = {
 static loff_t blkdev_llseek(struct file *file, loff_t offset, int whence)
 {
 	struct inode *bd_inode = bdev_file_inode(file);
-	loff_t retval;
 
-	inode_lock(bd_inode);
-	retval = fixed_size_llseek(file, offset, whence, i_size_read(bd_inode));
-	inode_unlock(bd_inode);
-	return retval;
+	return fixed_size_llseek(file, offset, whence, i_size_read(bd_inode));
 }
 
 static int blkdev_fsync(struct file *filp, loff_t start, loff_t end,

base-commit: 741be8d29b7ed4f9410ff8e70589e93b816f150a
-- 
2.39.5

