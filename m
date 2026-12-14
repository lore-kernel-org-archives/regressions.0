Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268504;
	b=zPyYOlKabzuSncjN1wd38HPchyhR4a35YAscUYEc5/G7BZzY/ADes2dimrpWtnvz36Po
	 puMsIswxqNrzEwmjvCPr6FDXPHoZ2C4Rjnle1UFsl8xd0GK1Ijrubko9sia9y5SLOqVGC
	 gW0LjZwcyaWFSRtQwQFJTH/7wD5OK/2J6K0YaW0HdE06Ujvfe378HZeM07bDYryeqbemE
	 f92CD5tzkzViqc18E7Uf7hT6QUxwPiJadp++oRXrpl6D9n/qEjxNb4Kf4MAcRKHYqLY+D
	 5AbdtaH8PYapYtGSCkw00dogsd0Kmyj6Mq+fMYkzKp3X96eCKZHisHIyWb9EwY5STbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268504;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Az+/ku0i+NdLTbcAabTDlfPcR/6vtrJfuNC5TqL6znM=;
	b=T4WDkT1VBC26ROm1Vlx+nWk7YdOG6ZT39qeHSb8UxF+xUO3csAweFJrz5kpBaiDnna6+
	 kBtHj5R48cYqFSzCCi9UIFb5CFf+SE+dzKUDjVg7Hux2lrI4/7nvRcIwHWFmzuysMNYm9
	 f1Vi1Hc2gFEYY8J3yHEBl1wjlG1FObkMQzSA0byYmTuXtXdusdHvX50zCPdrYAMhD7pjI
	 M+1mpt178FPcpz8dPUn8cj2wY/gfFa29Fbpbylhj85njSVNg+/xViH+1jG7gPsnz8QvG1
	 acooSS+MD6EeV7iTIg6h/3qtQEHFFCsahemyXi2WnFf7HOqztB8CvgUYfcABQ0hGohA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=method-b.uk;
	spf=pass smtp.mailfrom=method-b.uk;
	dkim=pass header.d=method-b.uk header.i=@method-b.uk header.a=rsa-sha256 header.s=google header.b=WUlI0WC0;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B932606A329
	for <regressions@lists.linux.dev>; Mon, 14 Dec 2026 17:15:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B932606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=method-b.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=method-b.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=method-b.uk header.i=@method-b.uk header.a=rsa-sha256 header.s=google header.b=WUlI0WC0
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so28819775e9.0
        for <regressions@lists.linux.dev>; Mon, 14 Dec 2026 09:15:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=method-b.uk; s=google; t=1797268501; x=1797873301; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Az+/ku0i+NdLTbcAabTDlfPcR/6vtrJfuNC5TqL6znM=;
        b=WUlI0WC071O4H6Zo99mUcpba6rE2qE++N19gzF1KriR3Vnzr3N2tUVdFnoY2Vpq7eI
         IkpcrX6vzRJ+6eCrF27UVl5L6HPkpMyGovOryLBJKGVDUTdZZyh2QxEFoy80wCo8URGR
         rPuU7ydNoPIviDWBt7aPIrBecV+Qmfbvx7Tlo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797268501; x=1797873301;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Az+/ku0i+NdLTbcAabTDlfPcR/6vtrJfuNC5TqL6znM=;
        b=oTx2CYxFt4W9blDaziiHLi2igfuxEibPlmSxjye7Xw2jY9bmITh8iosF4uWoKM86mV
         XZKFEhLp/p/yrg6BGZYUQoRyxWav87Y8Vn86u2P9HdZCXuAAQfCdfja3rlXNRVTR1ghW
         guW1BVLqjfN/GZK/IIXZFLuzMid6wtvjIIlLC2f29f8LCVbobcJq/k/FAFtXAhDTLvRI
         GOm5FAT43VcCyV/cbYUzXwZW3BFzCyShv1cfij6PhrOyJlYwdIfHB4WAkck/7JNL0K9r
         6enZBqKgJ/gGIx3KyJK8K+yCLCYmiVAy+kY7sj/J4S8qRuRufiMKNQ5/esC6p8EXYP4s
         hWTA==
X-Forwarded-Encrypted: i=1; AL+hErHjdpjR+EfPX6LV7nbe1D60tc/iiw+gHodbW4DyV7YRBuc6h3L98Pqp/KEEIqtEpNZiEECtIKE6qGigyA==@lists.linux.dev
X-Gm-Message-State: APuU4Z8PcFbVdxfBeXi0rgz+YZ2NH/1oxrgMCwiAQcJGsxOQVuMj4FpB
	zRLRuxP5RbZOrj4QGAflHnDB3lzUkqbz0nZalZyaQPYiSLCgghnQKpX2SlLENrJAuc8=
X-Gm-Gg: AZFdTZef2JEeKkLPo9zL/1eWv6SfF9x1UifZGWbDfg2iKdjfIa7zq0JpD0X3fReA6cN
	iy0va5GA9NRLrWz14EcdthhPB/UU0xiPf9Irvdmtt9izOAClWDublOPDlq+8I9tyfBo9o6arnTA
	xXuAo4N/fAOoj4J3alN+XiNKGe1/L6ZA5Vu8CpZWN3tqh7ohm6gjoeJcj3kkad5tNjqTt8C03MQ
	KF9o9mMPyjV8qMG6P96ch4BSBkZIOVnRtHAoia9BND0mlGta6ltDWUAIT3FT9DS8Iy1/EHR5bdI
	4XiRoFbYoxxkziC+anocpndIBs016pQhuHjTmnEmXBVZjWpP0vDpObxN5lTt//sUnPfq1c3+KgD
	F7iNakVIehR5LnpsMNWdO3FS3mvsGQbRR3eaK+nBdk2GCgD7pdysCzJFT2hO+B2z3IoB9eT4Qub
	MFF1kS29nat+sBwKwzPtqBlk0L9I1SRqyf4yQ5f6bPCIAn2u4v8Nstvwx9kNccYNNCwMjdoTAqE
	qhU281R79zf1LXKmTA5ixfBcLg0qzYExF4Y1/76MpbLSp+1uBGxRwU/Us/xROzXamrF24YOCpNc
	cqEu757jPUUgh4X3ly1ynbb5Jorawv+s3IA7QgA9KVH4hTXae0A3TBJrjwug8d/8PpVINoEGfFM
	fmyq2xeh+SNylupa0a0xSmdNGGKC9Jb9ZHSNzwqmR9crZ3m0=
X-Received: by 2002:a05:600c:350c:b0:4bb:6a5a:7839 with SMTP id 5b1f17b1804b1-4bc368cb0f6mr127122115e9.34.1797268501456;
        Mon, 14 Dec 2026 09:15:01 -0800 (PST)
Received: from mbl-desktop5.home ([193.9.15.111])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd87fca15csm19546785e9.4.2026.12.14.09.14.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:15:00 -0800 (PST)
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
Subject: [PATCH 0/3] 9p: fix i_size corruption with cached mounts
Date: Mon, 14 Dec 2026 17:14:23 +0000
Message-ID: <20261214171426.1490134-1-mike@method-b.uk>
X-Mailer: git-send-email 2.53.0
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

These are the patches Dominique requested [1], for the cache=mmap data
corruption Pierre reported [2]: a stat racing with appends can leave
NUL bytes in the file on the server.

Patch 1 is Pierre's v2 patch.
Patch 2 is David's sketch rebased.
Patch 3 is my fix for a NULL deref that patch 2 introduces.

Patch 1 on its own fixes the corruption reproducer I posted in November
[3] and my hang reproducer [4] runs to completion on it in 31s where
unpatched v7.4-rc6 gets stuck.  The hang is a separate facet of the bug,
bisected to 9546ac78b232.

With patch 2 applied the corruption is still fixed, but the hang is
reintroduced. Patch 3 is required for the changes in patch 2 to be usable.

Tested on v7.4-rc6 and v7.3.8 in a VM against diod over TCP.

[1] https://lore.kernel.org/v9fs/axhzQFYqapjVVEUZ@codewreck.org/
[2] https://lore.kernel.org/v9fs/aea6cd1d-ff2b-4288-8196-edfdfd1539f6@app.fastmail.com/
[3] https://lore.kernel.org/v9fs/e2c960ca-7b29-45e1-b650-849fc357f8b0@method-b.uk/
[4] https://lore.kernel.org/v9fs/9adf8bde-1dfd-4b5a-9120-2c1efc5ac3ff@method-b.uk/


David Howells (1):
  9p: fix data corruption with writeback caching during concurrent stat

Michael Mulqueen (1):
  9p: fix NULL deref in v9fs_vfs_getattr_dotl()

Pierre Barre (1):
  9p: fix i_size update race in getattr with writeback caching

 fs/9p/v9fs.h           |   5 +-
 fs/9p/v9fs_vfs.h       |   3 +-
 fs/9p/vfs_addr.c       |   1 +
 fs/9p/vfs_dentry.c     |   4 +-
 fs/9p/vfs_inode.c      |  87 +++++++++++++++++++++++----------
 fs/9p/vfs_inode_dotl.c | 106 ++++++++++++++++++++++++++++++-----------
 6 files changed, 146 insertions(+), 60 deletions(-)


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.53.0

