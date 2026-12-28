Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798485890;
	b=2FcxKBaDvYethWTLkFwcs2h5GY3eHvth9LTEGy2KVcjqIf+duUZmTMO/qhdS7SsznHq+
	 kMOcbQsEh6kANpnpo6aZJtvO+NDmjCCnolncpShUlF0yuXftWyF7HDgo85KCeT85EiUah
	 bvNmMKPxSmOGd4ozyEsCamwi1FNzJayNA7RZQ9e6nShS8Pg1D6CXShUAXXnIzR0fK/wpT
	 ksTJ2du/Fq+urecskkjjum1tRTS+ESHhLgpx866M5M7QWgPRw+SeGASojdaY5iLlF5Xj/
	 Hqig6YSfKW1tCaxajtakVW24/pzLjIYKkgEZEDhjfzBCZJi2kNbPwDHB7f4Z26z16Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798485890;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xY0NGNGnlX0gG71D4vyBLton7Zo+a9llK/ll+Fd3ZF8=;
	b=E7z5AurolCkI9NM78PE69KOid737vgeo782neF5AsVB+yOxVdnjdUQsllgCmNrNxQD42
	 ZTouKYj+eZO6O55OkvDY2fupclADL8HMQtl7vwLCvGjkHh8nUMGIAEBbd5ReVLMxGk6GB
	 wAfuU+dpaarJoM3KTn0szgJ9Smbwhr1Henobc5LFqfqbtr6T+RzuFfp72cy2RBve7bRXe
	 lA6LnCVOgy5QJxzOYAqXflJQXxFKtN4ZcsuoRc/97y+ctSsTBAfZfsEB/+nJdPDe20Moy
	 HYnt5/rHXHyYdtqLheY/kKZ29Ow63qEulocF+iNFcaj268bMa3N8fJygomZzr2rRvzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TS5xbsfJ;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ABF3606A31F
	for <regressions@lists.linux.dev>; Mon, 28 Dec 2026 19:24:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ABF3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TS5xbsfJ
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-8665dbe1d36so3621620a34.1
        for <regressions@lists.linux.dev>; Mon, 28 Dec 2026 11:24:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798485888; x=1799090688; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xY0NGNGnlX0gG71D4vyBLton7Zo+a9llK/ll+Fd3ZF8=;
        b=TS5xbsfJYOLgomtYPCbR3Uh1wuP+3vHV4ksXN90l3CR5TlUDTN1PSt79TCKrTkoczT
         KqaU0Zc0joApbJmUaVDXcClev8QaiSWk5swkcEvYkjwLrrlF7CEfpq96UNC3UHabp53n
         NhQVzok1LPftzYIdXwmBdYJdy8RcZLgs3s8IWMpL/hwtRGGBDgBRdGo2sE0ga8bcyhYM
         VIfWCSlVsuoaOB1Bn/drV8PVt8zdKOYRZL854Ne87uErnrIsOBPZKtR7BR+yQ0FbCUYG
         kSP3XQUk6bZqd8rOo8rxMhEEi3fHArLl/ezGSxdcLwO9FOY8ANE4ZdJDyBnqNvYqSkvp
         QpCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798485888; x=1799090688;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xY0NGNGnlX0gG71D4vyBLton7Zo+a9llK/ll+Fd3ZF8=;
        b=kP88V3OOFkdqj899w6GjhvJW5yVry9eeHJu4vRtSRGAzjgotSr/st28av4jBTT8n4h
         tTQKzDi08nKlf1LCRsAAMvhyDVWUAJpE17dytnuUYRjfPhIEtscDbibGTLaKvWhtWULw
         33X2F+8yT//0PmLwX3KVZVX/UM2UypQQJqQHhnD4skkjvstBg+SSI0unh5uwE9QUs7x8
         4TgxkMrZLNpBJr2dkrAkqvkSwnPCTf8LRf9C+HipCnX+SeFdr3zc+oyFbkWlD+rVRYCW
         DLAPe2sJygto29T2bGIpH8KTMNrYstegMRVcbRsc/DkLjL3ShbCXcGfW/f2UEkDnIh66
         4UDA==
X-Forwarded-Encrypted: i=1; AL+hErGSLXNrXkA8hSafHoLsJ+LH/HmKtwDzPccukc8SpBcamAWXaSo0Hopw5/h3kyAQZSvyaoliQga3y7z7Zw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGMIp2hPGXMR8nxBfzkzqlASvAIESUCkHRK7dFKCC4m0MJ1hY6r
	bLz/kJ4wG7YF61uKzaAqtzNLQ5TE1kvrZXmIOMguk27T3+zW5FGYcTOS
X-Gm-Gg: AZFdTZd3cbOkbPl15OPyk+1CeFCucu2pkZj61Eb79W7Y6LepsnJ5rWO2YyD0xo/nfrV
	XMPyJemEbq9WP1WYTLAZ3Skm4ugmkWAY9r3MMngoJHY8uS5Sk+rnHsfBFSJpmfgSo6CUo/k6yy0
	gQvcOCcCGv1cH1md20D6Hqdqws5DSEH7Z1Vjy+KArMthTmz5SXy9X+8EectuxxZx1AX15aY6qk8
	nKazhPmabCKAx80OrQmT4xtv4YKu4NDfY63EZe9yxA6tj5BTzvYiqS/3Mq3/SjOiJVIqOwxumzR
	lAWjqzKsJEXEZbqhpOQK9REfxT2+gdt2O2h2VzkypnAmqqKpqx7LxSvs/8FTtAy8kyNUhtg9usw
	jJCBAIQOian9lf+iBjDNWAzpT3AgyfdLruYqdjNlQUqd+zMJKK0POdrhXY59jIF7tAymIAqaZZD
	7B4rMLaUjHXEDO3j2kjFTD0vBfas5fG1HqtbSsHMrJCdF03EJhV3tq9uUzZe9yb6zrxhqagqN5B
	vY9ZVvXZGcZMxCwTWLwonvbKnYIhm+yCXx6ueGpVcCbWaYrYaWJk7PEh078BJdJqDAw9yrowXkY
	8wav9brtOs4ecmBEkLgUgsftbMGqW/ux40yOUFaQbl1menj2E5G5r6mAD4p7FIizjn8IDcqLNmR
	rO1OMoY08w0HUSg23kNL+HZK3JGKWDICZU+s=
X-Received: by 2002:a05:6830:314a:b0:866:70ac:c1be with SMTP id 46e09a7af769-86684018e06mr16206851a34.20.1798485888420;
        Mon, 28 Dec 2026 11:24:48 -0800 (PST)
Received: from linux (static-198-54-128-124.cust.tzulo.com. [198.54.128.124])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1ab624sm27914152a34.4.2026.12.28.11.24.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 11:24:48 -0800 (PST)
Sender: George Gaidarov <gdgaidarov@gmail.com>
From: George Gaidarov <gdgaidarov+lkml@gmail.com>
To: boris@bur.io
Cc: linux-btrfs@vger.kernel.org,
	regressions@lists.linux.dev,
	dsterba@suse.com,
	mason@kernel.org,
	fdmanana@suse.com,
	johannes.thumshirn@wdc.com,
	naohiro.aota@wdc.com,
	George Gaidarov <gdgaidarov+lkml@gmail.com>
Subject: [PATCH 0/2] btrfs: zoned: filesystem can not be mounted after a clean unmount since 7.4
Date: Mon, 28 Dec 2026 19:24:05 +0000
Message-ID: <20261228192407.618242-1-gdgaidarov+lkml@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Since v7.4 a zoned filesystem no longer removes its used-up SYSTEM block
groups. The sys_chunk_array of the super block has room for 21 (single
profile; 15 with DUP or RAID1), the error for the next one is ignored, and
after a clean unmount the mount fails:

  BTRFS critical (device zloop0): unable to find chunk map for logical 16907173888 length 16384
  BTRFS error (device zloop0): failed to read chunk root
  BTRFS error (device zloop0): open_ctree failed: -EIO

#regzbot introduced: cd5e2d2f2ea2
#regzbot title: btrfs: zoned: SYSTEM block groups pile up until the filesystem can not be mounted

Reproducer (needs CONFIG_BLK_DEV_ZONED_LOOP, v6.16+):

  modprobe zloop
  mkdir -p /tmp/zloop/0 /mnt/zoned
  echo "add id=0,capacity_mb=768,zone_size_mb=4,conv_zones=0,base_dir=/tmp/zloop" \
        > /dev/zloop-control
  mkfs.btrfs -f -m single -d single /dev/zloop0
  mount /dev/zloop0 /mnt/zoned
  head -c 100M /dev/zero > /mnt/zoned/file
  for i in $(seq 130); do
          btrfs balance start -d /mnt/zoned
          btrfs filesystem sync /mnt/zoned; sleep 1
  done
  btrfs filesystem df /mnt/zoned    # System total: 108 MiB instead of 4
  umount /mnt/zoned
  mount /dev/zloop0 /mnt/zoned

To clean up: umount /mnt/zoned; echo "remove id=0" > /dev/zloop-control;
rm -r /tmp/zloop

SYSTEM block groups (4 MiB each) after 10, 20, 30 ... 130 balances with these
commands (for-next is 305eb10105bd; a scripted version on null_blk with more
checks gave the same picture in 3 or more runs per kernel):

  v7.3, cd5e2d2f2ea2~1     1 1 1 ... 1 1       mounts
  cd5e2d2f2ea2             3 5 7 ... 25 27     mount fails
  v7.4, for-next           3 5 7 ... 25 27     mount fails
  for-next + patch 1       1 1 1 ... 1 1       mounts

The balance is only the fastest way to allocate and remove block groups. The
automatic reclaim does the same: I first saw it with fsyncs of small files on
a nearly full disk.

Cause: the commit added a condition to btrfs_delete_unused_bgs() that keeps a
SYSTEM block group if the space info without it would be smaller than
system_space_target(), and that target counts zone_unusable. A zoned block
group that was written to its end is all zone_unusable, so it is nearly
always kept. Patch 1 changes that. Regular disks are not affected,
zone_unusable is 0 there. The early allocation in reserve_chunk_space() and
the follow-up 5612507486cdb are not involved: with the early allocation
switched off the count grows in the same way.

Patch 2 is an older problem (v5.14) that turns this into a filesystem that
can not be mounted: the -EFBIG of the full array is ignored. With patch 2 the
22nd allocation aborts instead; such a filesystem mounts and recovers with
patch 1 (with -o skip_balance if a balance was running). Patch 1 is for 7.4
stable, patch 2 for 5.15 and later.

On a real disk it takes longer, some 40 TB written and freed again with
256 MiB zones. But it never recovers: unmounting and mounting does not remove
them on 7.4.

Workaround on 7.4: "btrfs balance start -f -s" removes them while the
filesystem is mounted (8 > 1 and 5 > 1 here), but only before the array is
full: with up to 21 SYSTEM block groups (single profile) the filesystem
still mounts. After that I found no way back: mount -o ro, rescue=all,
usebackuproot, btrfs check and btrfs restore all fail on such a disk.

George Gaidarov (2):
  btrfs: zoned: remove used-up SYSTEM block groups again
  btrfs: abort the transaction if the system chunk array is full

 fs/btrfs/block-group.c |  8 ++++++--
 fs/btrfs/volumes.c     | 10 +++++++++-
 2 files changed, 15 insertions(+), 3 deletions(-)

-- 
2.56.1

