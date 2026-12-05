Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796503152;
	b=E1xQGacWgx/JylWaprMZs0MxzgbtxHh3e7cP6xbSUNbqbrfgb6VI37gYq8jK8XkSyvY3
	 8VCwC8C0BE51jAiHD4qXSyza/9XJTRiEm6JNa4nI9yvmXPJdD238a0E/m42S2aYw2WR/9
	 rHLCo7GkUhI6rv8HFiOCuBEB9CDTmqASf9cszFxU+wwof+KMrOWNmQeiYSOjRxwKRH/gP
	 1t/Fsov6VjWPWElrMyW0AENbXpmbqeGSA1Nt4Zgtw9T3ewbQKzW+PI7prfKVPGdVW9bCt
	 tuub7ODhnUEhaoVJcPenu+7d3FkODg0d3t7wh2EFHzpKKe0jMd8c7vJNAgOq4CHF+rA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796503152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=CCtlNdWWKmngOpvmokpCx9Y7THyIemiJu30xTLn7sSg=;
	b=R46mWADkty1t79fDWe6Q9hrZGczO3aQD40q7+DIXoaEwA8NM/bjxMzy87TpGQum+zqlF
	 8OV6LLhp/m++cUrY+SmLYvPm4QG0ZtPpbBQPkc8r/3QnVfMfPclvHWEQ+1j/Jp9FIKvuh
	 owZHa9inA7uGHegtLMJGqenEyh/0F4mxkUaNwdBuULFgSDU7SfYxS9aic3HTanur/uozR
	 dr+5JrJ10Ic2PlCz0lwfAAK1AiENSuBgqmHlUJ4OzBCVr8hq1Hx6NpB+vgZZAK963CzMP
	 UTIdUp5x+/NRT26PsV+/LBVcRSHCDEoM3yLsS8TtnJMkhpO7jsUnBFMlUfWiQO32AhQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ep7dtvk2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86BD6606A31F
	for <regressions@lists.linux.dev>; Sat,  5 Dec 2026 20:39:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86BD6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ep7dtvk2
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b3402105b9so13833127b3.0
        for <regressions@lists.linux.dev>; Sat, 05 Dec 2026 12:39:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796503151; cv=none;
        d=google.com; s=arc-20260327;
        b=mQoqw2qZoyRftC/5kSqockAszUDXhTibjIQTEbZRdKovf3m5CYo7RuGZr4DQzuZChN
         YFeyro9Sl7apISQxBDgWggEKt6OThWi0OaR8DQ9cOctsvqFeMiZmi33NNQsHZcpjP+DZ
         QkB7lJRis20EoKGgtPEAx9ghCRjPNBn40Sy1MTa77mShC63EMz70RExlnm/nOXVa8OgD
         k7F3eniFWc7cFHJl6qRNrNjopzSvE8sX6oQfyh3x3wZEVliGw1WDtPTR1/uZZ2ccdz02
         5Xa1XBFhLr6ZqaSo0gMkwSi46fYeJ7fpX3Xegbq1C0SgF5XY+WhyoFNqs/+mI3KVVKiD
         hQvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=CCtlNdWWKmngOpvmokpCx9Y7THyIemiJu30xTLn7sSg=;
        fh=SVV6axya9YIaiFS6jdTrUR0lIHQSrgQvidfJ5bIOhSc=;
        b=NvcjQ1RchGZQRJU8Wjh7PHpVv20bu+U4x9y6FGgvPIIhlIPNAPHC5jJ7YlX/lTd6Ey
         10N62KlVEq9ypTU0j+g33RFMKncv2EfR+mpJyb74P2RDuxzcj7onH5UPQ+oCalXoCUqO
         TPzaibQN2jd11iO7KmoLhmQJqfdPCDOzCxpLXVm779Ikq6NRDGKJQEmA14tO+RNbGYXD
         6Ce9Axg+iOUPnSfla5gGIIKM2hIYtG3ohO1bC7mjdXtHp7VKFMk6dQlxnRUgxDVdpUBF
         /HnVu9CRZ38bZ/vbyO+DlChIiStjGaGAif9BIFtlw/UKR7VcQmWBWyap/6z9QdCEi9u5
         FR5Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796503151; x=1797107951; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CCtlNdWWKmngOpvmokpCx9Y7THyIemiJu30xTLn7sSg=;
        b=ep7dtvk2byZedm8Mc2Fh1PeukNfgKnd4nB9zBxGaqh23Rm3B/uuWKpx7QiBgwF5mKg
         SqMYfXTjrbAKU3TdQslTFeW4GFVkIEiHFaRA0Rk37bMj4h4SEaigvEeR5D2iJZf8nt1Q
         ln1SSdeohm79KpzdU6sUZ3RHCPK/e5ir2M+XY3IEh+/qvGeukhXIpiivO6EKIAjaxcQu
         dB0WeTFXVAV74ncHLgA/FU4oswXOXMf8gSVRnc5JEiVuoomsEbxdw95Rde9PG9C8dLka
         i5wlcX/IM6/LD3B4y1+4GtJV2Fm2OU4Yl/lPDmNan1uNK7rVVryV3NghlEQJoCgWftDE
         QjVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796503151; x=1797107951;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CCtlNdWWKmngOpvmokpCx9Y7THyIemiJu30xTLn7sSg=;
        b=hlMY5rdTSfjQIGHxq0tYWx0YvRMR6mp+mUfvrmLhPVqy/pZu8bMr2KZuiZK5m+eAIt
         ZZ+gPa81lSt3tfkRvni7fTaoOZxZod7llNwlatQ+vCp9PW91yweHiBjBxol0hK80khP4
         2zZAP4n2/6hGVm48e/zPG09+OpgSgkxDBKclbqSOcZ+yR9/TpKPQoYDZGGuUO5UfmIhn
         yeRmV3jV4ucZ8CowBkt5F2kcdjkcCLF1rAzAI+fLAgABo3hDvkmmltAMkSQLEExc1+y7
         U8ykVYAeX0Y3T+5hR1ClQn+Ju1LxdPJinySeevNDcVGKS6ia+Shbklz6JLXKwPWH5XTR
         w68A==
X-Forwarded-Encrypted: i=1; AL+hErHJqMs0QrM+c5G10eimDGzCt7AbOguD5NmFz7KP+Vu0/WgOv8NW/SgTeW5skQper373MNXzq7bEmw/vFQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uEywG/kG5XzZR9Dm5wucniSsa3TKbJOFPHf/Rd+5cVnXxdUcQHb
	JTAXzwCadRr7vBVOx5/Fw5vu0u2dMT/PD6Yh8WqxPJECy3y2Z18WACaLfbkzjRqwca4uJqPHeoE
	IszC+WHQ+fBcb4hPP1nzKrCpp2kGq7Wk=
X-Gm-Gg: AZFdTZcBLzo/MB/wYyf1JZgliaNzlQ2gv4Hd0I5qdrLp0nxSbZaytPVkmS7kPxQAsdU
	IhVx2owLbOxdDrUqGXDDHM54bSmV9zqDXOR10Ux/I5IGj6wS2pJpEaHq39xDoBIHTAfAoc6L74E
	L1HQq7oiVoFCASFXs944uVIeXaLgzzS2yBTO13ze+T1FP+lkXDB7EzopxhZGw6/w26nWGZv0Unt
	Rpt9HHl4cPtui0ttYRLosXP3YHOfMrZbSEu5HYTikoz0ca+LB0t2fXcm7UPQoCQLunk9CgSiK+K
	nEOTpVwv2o5f8xWSZ9NPv7EpxuFrdtKYxQ9ZO/8YiZWi0M9VdXWv4ek8wbAZe7vugI+YF+txv9x
	sK+xjztI0FsB6uXhTzA1gAckSTPuFTxYlLNQ=
X-Received: by 2002:a05:690c:60c1:b0:8b4:d516:f855 with SMTP id
 00721157ae682-8b66064f1camr24718607b3.26.1796503151571; Sat, 05 Dec 2026
 12:39:11 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Roman Rus <rus.roman@gmail.com>
Date: Sat, 5 Dec 2026 15:39:00 -0500
X-Gm-Features: Aa3M54o3qELVCzGVJbVFwiBDAevXyHHujgwBXSDtA2R_-kSQtKJjOzD7mT30Kgw
Message-ID: <CABJonzZYerAPD02qvdDUh+RJBYeL7ps9M6p+cBRcC_F671auYw@mail.gmail.com>
Subject: [REGRESSION] CIFS buffered write returns EFAULT under memcg pressure:
 6.9 works, 6.10 fails
To: linux-cifs@vger.kernel.org
Cc: netfs@lists.linux.dev, regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hello,

CIFS buffered writes return EFAULT under memory-cgroup pressure. An
isolated two-VM reproducer passes on 6.9 and fails on 6.10. It also fails
on 7.4-rc5, the latest published mainline as of 2026-12-05. Is this known,
or would a bisect or further tracing be most useful?

Client results (Ubuntu mainline packaged builds):

  6.9.0-060900-generic:    PASS, 10 GiB, fsync and SHA-256 verified
  6.10.0-061000-generic:   EFAULT after 4,505,731,072 bytes; repeated
  7.4.0-070400rc5-generic: EFAULT after 4,598,005,760 bytes

The separate Samba server stays on 6.1.0-54-cloud-amd64; its boot ID,
Samba PID and configuration stayed unchanged during each comparison.
Failing clients had kernel taint zero and no OOM events/kills. A return
probe captured this on both 6.10 and 7.4-rc5:

  netfs_buffered_write_iter_locked <- netfs_perform_write: ret=-14

Reproducer:

* Debian 12 client VM: 16 GiB RAM, 4 GiB swap; copying service has
  MemoryMax=4G, MemorySwapMax=4G. Dirty ratios: 80/10.
* Separate Debian 12 server VM: 4 GiB RAM, Samba 4.17.12, XFS target
  throttled to 40 MB/s; dirty_bytes=134217728,
  dirty_background_bytes=33554432. No Samba memory cap.
* SMB mount: vers=3.0,cache=strict,rsize=4194304,wsize=4194304.
  Samba: aio read size=0, aio write size=0, smb2 max credits=256.
* Copy an actual 10 GiB ext4 source file using Python 3.11 and a 1 MiB
  anonymous mmap buffer. Source reads use O_DIRECT; destination writes
  are buffered. Handle short writes, then fsync and verify SHA-256.

  systemd-run --unit=cifs-repro --wait --pipe --collect \
    -p MemoryMax=4G -p MemorySwapMax=4G \
    python3 -u /root/cifs-repro/copy-repro-validate.py direct

After failure and close/drain, the still-mapped user buffer was readable
and matched its source chunk. This does not establish its residency at
the failing write. The 7.4-rc5 run took 110.2 seconds including drain and
validation, used about 5 MiB of swap, and left the server healthy.

Originally observed in LXC copying to a slow SMB disk: 6.8.12-43-pve
passed; 6.14.11-9-pve and 7.0.14-24/-25-pve failed. The isolated test
requires neither LXC nor that disk. cache=none and locking the application
buffer allowed full copies in the original setup.

The version boundary aligns with 3ee1a1fc3981 ("cifs: Cut over to using
netfslib"), but this is not a same-config source bisect and the commit
is not a confirmed culprit. Relevant CIFS/netfs, swap, memcg and LRU
config options match between the 6.9 and 6.10 builds.

Reproducer/setup scripts, full kernel configs, result logs and traces are
available on request. The reproducer reports failure in its RESULT JSON;
its process exits zero even when the copy fails.

Please feel free to contact me for any additional test data or details on how
to reproduce it.


Regards,
Roman
