Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797331239;
	b=KKBUjT7u0pfJYm7Jib0jO4af1Na+FRFjeH4uLB7UHcX6GB90rZeI98WJRE/eDjHwE9Lh
	 l7BKUlh6aTdhTiUkfJAl9pjDnY9pJOafxjhZ7h50uYNLdNL9nxruUw7/eMEOuat9y+ezc
	 ps/j6iI5wpjqDMwZH6fcerG7tOHRLTll46ifBujw5mPzIDSD17+8SQwkvv/54yPi8u7d1
	 lojs0TYMrTAafjGCDcyT+a/ZVQgT2dRu1D5xkLbI7rwG7bWa6JaDgvtmbqtiWKkliN49e
	 XO1bfyINjzxrXe3ylduQK7JhP6CGSrWfPQzFFhO4GQH4HyKWYDloImYDF0MjLbl7pWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331239;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=L04OL+vGei+17xhlDx6CM4Ow+CU5zSUPAUrppaT2nF0=;
	b=gMq+ZgigDHSfMtDg0+TjR9++LhA1hRYjMGSQAs/FehIx5xNaeS4Evy/tz6rv/x6/eEbL
	 WUBk8GQMf4Wm17RphZbFgG9SiuugXVnKC0ZO+M1JizzJhR8/sFlWw030OW/FzVEmcV9E6
	 Y4gzZ0ES1vgbsLBNTWp/CltYFAeyE9Px3SXVijPXD4CmD29Pt0aVm2LeMK6dKnUdMaUfF
	 uFVnJY4W14eYVejW7GPySD91HNlsg2lFH5ottBlfqROna7jOskANEXNC+d7m3MlFB3/5n
	 rXUEeiV9VoGiQUrEMqR3VhvF5FSAoMY2IRSCVjIgCcQ3jD9SEMSGSfAJn6nrTHR5ckA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=MDprWlrj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 904FC606A31D
	for <regressions@lists.linux.dev>; Tue, 15 Dec 2026 10:40:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 904FC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=MDprWlrj
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1e8so622315a12.3
        for <regressions@lists.linux.dev>; Tue, 15 Dec 2026 02:40:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797331237; cv=none;
        d=google.com; s=arc-20260327;
        b=V2kF5ymvULpgtHiv9SBg+kCGt1u+eJIxddDaI8aOg5FzPxRwFTXLKfP8GjUl1418ui
         fYWLHS+ED/GUpbskJjXrCcZdC5kEvADIWT1qZE3J0AMWucidNO26NAE8MuGtONA2CQxF
         CHfeefXRQdcExXYQDGFS3Odc4V6HWt6iOVDuhuG6BXnukg/WYcHq3QQqO+fsxrXYa8G8
         lcUsw1Xq0CdzMdVTogcOZM4PBItqGKBngPWlZuuL7eIvXgCiVQs/CmkMY1A2rU6/XO1y
         Wtd4tkQdW/YRwD6Dwz+ZjxJEHTkvRoOtM4vcAv1BqccGGscIsaApkXRgtDqf+KR24AK5
         ZT/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=L04OL+vGei+17xhlDx6CM4Ow+CU5zSUPAUrppaT2nF0=;
        fh=RoA76uAFqXzvwJlBg1EEedWi0dtUTToqAmvxXFTkei0=;
        b=buQh3u7AbifSjRzNINZah83pOQEzUvnU3MUlyksS75Rht4mmhDcADgi6DkvoD27/Uz
         hQxWdEE6PcIJuKmShl9dGPBMbsr1bv/LHfgXy7FRBYereiDT1pRvUocp5wJaX6ZsonFW
         OEAgOPBEiAUxVo8PWY7rHf5yZ4LMxGlApYM/JzOdKxPCPr+FmlHE25/y95sIIQKiUBKa
         x4Yo2BAF7Xp6/RbbTGpzB2noZA9MvO5HauinVISJPt4yRiEiG8CkA7caGX9FKo/S4/7w
         m5FgLsvgaOJQHcEmAl/34j0dqj+Cqm8/NRDjVEHLhBqvqz1bIC/nNtPJ58JQbpVGhcg7
         QwIQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797331237; x=1797936037; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L04OL+vGei+17xhlDx6CM4Ow+CU5zSUPAUrppaT2nF0=;
        b=MDprWlrjfWPg4GAFf8k2D0SPzmvA8nsB93dT7XQVx+3ZMv0bUyL2xEupU1fsRVLbM3
         KTwANnVMWP+kA/7eBkL2qY7arxpLx6rXJoWQbFeTFOOoYACSp+y9NUskr+WKyaH2v7JF
         k/eHyIRgt86kpEJ8hK2SZd3j82C4DT0Uk4INnKyakMtdmcM/WJuHBERkMFiuKWzlooFd
         pUquqendttTAxgvIJEVuTaQjI8raAub6eRFJdzwVcTAr1H6jRf145p+msAlMopmWYcGS
         Nvsk4CXkCCTolb4iVPNFF19azL5Uexi2lPtuseM3Dux/G02EsD2ASn5V5bpr9sNAUFPk
         ycIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331237; x=1797936037;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=L04OL+vGei+17xhlDx6CM4Ow+CU5zSUPAUrppaT2nF0=;
        b=SHBCLdE94BS5InoRARnwVEAtOgYmOD/agd6QCZO1roW9BTvorf+FHRojjO5Ll4sKeO
         DcAE92EALDL5tv4Q3oCW66HY2zeOxFEkLIldXcOgf/lV8WW67c2fnIgOUwnsUATAoBna
         1tRSRaMF8Xw6zYlWA+yBVcX0q961kOc8FlnXrrmc8otwAo1tJMxZ0DGQO2DMDN7eDxVU
         l/4YZkDrtW3bs4WfCu71Bfprqwp6KTAJaPkJ/yYx2GPSKhOziJgFCkOqpzs6ioUXAwDc
         dvRFtuSeXNsNQDgulEIIPiNhdIK3fJVW32w5aFKVsfGLtE3ATlQNK7m5Av5XB6bQSd6B
         UBOw==
X-Forwarded-Encrypted: i=1; AL+hErH9VVHanziK7E8U4gyjFuaEW8DiwoBxt+Pdz9Q/Yl0Y8ayT/mtYN25j5X2zuGtM6OIKIJWoRrnc7s9RrQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uF9fb2JKPxS1e73XZ9i7YPYixFzA8jSnZk9KY1znPpqlmKoHu9A
	lB4cScs58euPA519qf7GKZ5dqYLx9e5f9vAySytDSgVg94/t+oP9fWuDaHKN3GIQ0Kh4PfAgfFH
	CCsetuRnE4m/yWO9NIYu1Bv0a4rMB4GSEttrj8HjVbw==
X-Gm-Gg: AZFdTZcRCMDi+R6Df8LEqADvHkpzWQeARm7czXFqyyAU6vvd0JAlRYLHQOatkTJVfzs
	LLB5Yav62GjpXsaK0thUq3dhRbzAPeOwvK+LBvW/Cr4J6jgI20r90B5W1qAp3kHSiu4zmu4zYEA
	FZ3hVqPmA1tPIQvehLBCsWIZBgq+fjB4u/Bteixjpe76YurJit4leZ4UUv2gLeLmuOf9DRjpXlu
	4YXdTUxS9bwGXpWGtJtRQT6ZN4Q9i/zyXCc1i2D4M5e/mgIiWxnBdjqEiTCe3NtW7WHV85AXx0F
	G8y9DJMMb18r1ENV9OVtxfZXJrtzWU8y0IgwyFLn7TodePdrqBqQ1P8nL6FeojtIAPxVYk9Vcd5
	kg45dlr+jn5uqHA4nk7ww4WiAHOgNk8XJItK8iln6v2orwPRoEwMjJvZgeCZKhU9K1MnSGRT/ia
	fSW6DaH48mP9Dt079gMgdoT89T3GVVrqhByb7iyn2Itg6wF/3RY0WoWfXK2sN5tZLZx4li
X-Received: by 2002:a05:6402:1d53:b0:6c4:a908:5c4 with SMTP id
 4fb4d7f45d1cf-6c4a9080f4emr4327066a12.38.1797331236713; Tue, 15 Dec 2026
 02:40:36 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?B?RnLDqWTDqXJpYyBOYXNz?= <frederic.nass@clyso.com>
Date: Tue, 15 Dec 2026 11:40:08 +0100
X-Gm-Features: Aa3M54ocFDFt10FZUcY0anY74vatMp_PG7Mg6n3js2PQ863y1K-T2SIGmbNup8M
Message-ID: <CAFgQXt9Z6DJ6mrkhDwbeu3Qaj7F2e2oDOre8cecNbDGjeBCmmQ@mail.gmail.com>
Subject: [REGRESSION] block: lseek()+read() on one block device is serialized
 across processes since c0e473a0d226
To: Jens Axboe <axboe@kernel.dk>, "Darrick J. Wong" <djwong@kernel.org>
Cc: linux-block@vger.kernel.org, regressions@lists.linux.dev, 
	stable@vger.kernel.org, Christoph Hellwig <hch@lst.de>, Luis Chamberlain <mcgrof@kernel.org>, 
	Tal Zussman <tz2294@columbia.edu>, Ilya Dryomov <idryomov@gmail.com>, ceph-devel@vger.kernel.org, 
	=?UTF-8?Q?Th=C3=A9ophile_Bastian?= <contact@tobast.fr>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

Since commit c0e473a0d226 ("block: fix race between set_blocksize and
read paths"), several processes doing lseek() followed by a buffered
read() on the same block device no longer run in parallel. On a device
with noticeable read latency, N such processes each take about N times
as long as one. The commit was backported to 6.1.y (311427c9384d, in
v6.1.159), 6.6.y and 6.12.y, so it is now showing up on distribution
kernels. It was reported by Th=C3=A9ophile Bastian on the ceph-users list,
with random reads on an RBD device backed by a slow HDD cluster [1].

#regzbot introduced: c0e473a0d226

Cause, as far as I can tell
---------------------------

blkdev_read_iter() now does

        inode_lock_shared(bd_inode);
        ret =3D filemap_read(iocb, to, ret);
        inode_unlock_shared(bd_inode);

so i_rwsem is held shared for the whole buffered read, including the
wait for the I/O. blkdev_llseek() has always taken the same lock
exclusive:

        inode_lock(bd_inode);
        retval =3D fixed_size_llseek(file, offset, whence, i_size_read(bd_i=
node));
        inode_unlock(bd_inode);

With several processes doing lseek()+read() on the same bdev, every
lseek() queues as a writer behind the read in flight, and the next
readers queue behind the waiting writers. In practice exactly one read
is in flight at any time.

Stack samples taken on 6.1.187 while 4 dd processes run (3 samples, 4
tasks each) always show three tasks in

        blkdev_llseek+0x2f/0x60
        ksys_lseek+0x69/0xb0
        do_syscall_64+0x5d/0xb0

and one in

        folio_wait_bit_common+0x13d/0x350
        filemap_get_pages+0x60a/0x630
        filemap_read+0xdb/0x340
        blkdev_read_iter+0xf0/0x190
        vfs_read+0x23f/0x310
        ksys_read+0x6b/0xf0

Reproducer (no special hardware, dm-delay over a sparse loop file)
-------------------------------------------------------------------

        truncate -s 2400M /tmp/loop.img
        L=3D$(losetup -f --show /tmp/loop.img)
        dmsetup create slow --table "0 $(blockdev --getsz $L) delay $L 0 10=
0"
        D=3D/dev/mapper/slow

        loop() {
                RANDOM=3D$1
                for _ in $(seq 20); do
                        dd if=3D$D bs=3D100k skip=3D$((RANDOM % 22500)) cou=
nt=3D1 \
                                $DDFLAGS of=3D/dev/null 2>/dev/null
                done
        }

        time loop 1
        time (for i in 1 2 3 4; do loop $i & done; wait)
        DDFLAGS=3Diflag=3Ddirect; time (for i in 1 2 3 4; do loop $i & done=
; wait)

Results (wall time of each loop of 20 reads, 100 ms delay per read):

        kernel                      1 loop   4 loops     4 loops, O_DIRECT
        6.1.158 (Debian 6.1.0-41)   2.1 s    2.1 s       -
        6.1.187 (Debian 6.1.0-53)   2.1 s    7.6-8.2 s   2.2 s
        6.1.194 (Debian 6.1.0-58)   2.1 s    7.6-8.2 s   -
        6.18.3                      2.1 s    7.4-7.8 s   2.1 s
        7.4-rc7                     2.1 s    8.3 s       2.1 s

Replacing lseek()+read() with pread() makes the 4 processes parallel
again (2.1 s each on 6.1.187), with the file descriptor kept open or
not. The same slowdown is seen on an rbd device, and the processes are
parallel again when each one uses its own mapping of the same image,
i.e. its own bdev inode.

v7.4-rc7 (741be8d29b7e) behaves the same: 2.1 s for one process, 8.3 s
per process with four, 17.3 s with eight.

Tested change
-------------

blkdev_llseek() only passes the device size to fixed_size_llseek().
i_size_read() is safe without i_rwsem, the size of a block device is
updated under bd_size_lock rather than i_rwsem, and
generic_file_llseek_size() does its own f_lock handling for SEEK_CUR.
The lock looks like a leftover from the time block_llseek() open coded
the f_pos update under i_mutex (before v3.11).

With the lock removed (diff below, against 741be8d29b7e), time per
process, before -> after:

                    1 process      4 processes     8 processes
        v7.4-rc7    2.1s -> 2.1s   8.3s -> 2.1s    17.3s -> 2.2s
        v6.1.187    2.1s -> 2.1s   8.3s -> 2.1s    19.7s -> 2.2s

Also checked with the change applied:
- lseek() results on a loop device for SEEK_SET/SEEK_CUR/SEEK_END with
  in-range and out-of-range offsets, SEEK_DATA/SEEK_HOLE, and SEEK_END
  after growing and shrinking the device: identical before and after.
- 90s of lseek()/read() from 8 threads plus buffered writes, racing with
  BLKBSZSET, loop device resizes and BLKDISCARD, on a PROVE_LOCKING +
  KASAN build of v7.4-rc7: no warning, no lockdep or KASAN report.
- The diff applies as is to linux-6.1.y, 6.6.y, 6.12.y and 6.18.y.

Not tested: blktests, xfstests, 32-bit, architectures other than x86_64.

I am not a block layer developer and cannot tell whether anything else
relies on that lock, so please take the diff as a tested suggestion
rather than a patch submission. If it is the right fix I will gladly
send it properly with a Signed-off-by, and I am happy to test any other
fix instead.

For transparency: the root cause analysis, the reproducer and the diff
were prepared with the help of an AI coding assistant (Claude Code); the
measurements were taken on lab machines, mostly KVM guests.

Thanks,
Fr=C3=A9d=C3=A9ric Nass

Ceph Solutions Architect,
Ceph Ambassador France,
Ceph Foundation

[1] https://lists.ceph.io/hyperkitty/list/ceph-users@ceph.io/thread/P3YST27=
UQPQ7KREREY6OZUHWADOLIGFX/

diff --git a/block/fops.c b/block/fops.c
index 084379778..acc60a0b5 100644
--- a/block/fops.c
+++ b/block/fops.c
@@ -587,12 +587,8 @@ const struct address_space_operations def_blk_aops =3D=
 {
 static loff_t blkdev_llseek(struct file *file, loff_t offset, int whence)
 {
        struct inode *bd_inode =3D bdev_file_inode(file);
-       loff_t retval;

-       inode_lock(bd_inode);
-       retval =3D fixed_size_llseek(file, offset, whence, i_size_read(bd_i=
node));
-       inode_unlock(bd_inode);
-       return retval;
+       return fixed_size_llseek(file, offset, whence, i_size_read(bd_inode=
));
 }

 static int blkdev_fsync(struct file *filp, loff_t start, loff_t end,
