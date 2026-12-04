Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394438;
	b=h//YcxdE+aPfvPp+q7s6oUTR94WdoOXT44zCAzMKwrKL8HCjJbyJk2oyeKdOScNC6FKW
	 MlE6wIAzmYFLNM1qNP9bm7ZWh8w/YPseO4s5eS3u7Ve58Y20exuCLdkL4E6oGXLH4rr/+
	 kluwnBvbu9PbM/pN14FPkmw0UKjZ0LjblQeRep8FgHKPFaUf413hz8IwvjDAjeBJ9thSs
	 e6Pnl1LW6Gs6rnHON9ToU1m6IH7i9pFSGeUjMgVuhFNRdk/PvKMGLFMh7koGQaHCoq1gN
	 D12/BEPbNjG8nYQTchnUKG8j+k/af6sSt1mUBKDvrjJPGUxxcsgA5YaGmVTrVosydRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394438;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kJfYay8pBmPreLzhwLbn4KB4txZmFi27/B2bX0SsZPA=;
	b=dNKdQsXextFW0BOo77G9GvKrMVXeauphafz5QV3rfLu/ExfW9ebby+yleoIU8JHkDlfW
	 gYkvURbD3vebPwOCWlNnTy9zBkABtiEfso1gDR+cpScJ3on3XZk7CA37RaqL/nbskYXRG
	 ffi9DNNQU0ejmXT387mZN/ZrIBKXMCnVSWd7R847uhhghJyQzjjQMR5RPWriSH+jqnBzo
	 s/c6UwLzm05SEmQU/LtLy0eMbfNKm+EklYSHqnQF6IcA/c/f6bMseE+UlcmYrzGbM8kSv
	 q+O6f44bsmMbmkhhAit1VaZxbwXVydutIMsQxY3KFkv/YSmHfdb7glpmq/snHvIGrRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=debian.org;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="joAt/EPx";
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE15F606A322
	for <regressions@lists.linux.dev>; Fri,  4 Dec 2026 14:27:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE15F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=joAt/EPx
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so6726345e9.0
        for <regressions@lists.linux.dev>; Fri, 04 Dec 2026 06:27:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796394436; x=1796999236; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kJfYay8pBmPreLzhwLbn4KB4txZmFi27/B2bX0SsZPA=;
        b=joAt/EPxsDTywWGFgXH1TjSup0sD5bpZEj3Cg359C3Ypm/wNQq+mHal9u6rnmUiu58
         NgToU0FpobRB/PrSWjP1Zh8YEhSrxN4qRqXkhqVoJcuBBlVOF9lwTrBN5cIqUVS6+6lE
         SSSn9mftb+wnJOTe2V0Zcy8wO2vPuu6ez4FXed9DcTo54OfMWAH4YG/8llbAsXaipL2I
         3Vu9r0I8YYsOSclVEGUOhVK9RKsiNVRtDJGbO7XieEZkvRRHM3rq7+kialk2MrEs3F+Q
         BqYkGD2vsiiq1J0xyxe4N4LIvX7ov564HbU9i+oHgcDVxzvFr+dV5UoMWY3fnqhWkASC
         w3fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796394436; x=1796999236;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kJfYay8pBmPreLzhwLbn4KB4txZmFi27/B2bX0SsZPA=;
        b=S25gjyCtL3r3ABk8L/TKd46HdK60vVXCof9weWWRrqn9UyHieUbilA+6RajNr3Sm7V
         cLTMAsApkDAO1q0Kg12ePV6RvifvfjRlbScsec1SR5N3JDneHhclqlxLFMveBIshioJM
         c01cbIRV3B7SebrYENKEHGtqRPH2sDZKOZpMEP1SHeexTrbqOHDt4ICM6vjaAU088NRj
         i5Mu1rbwVQPf4dAp5YNKsuJ7VaHdwL4HUf4dm2ulITQTo8fknlUO996z9yH7+C/wKgBo
         q4vSErhG/1G0cZe0aTRG/1VaYVqBTHq7YgrRIZhWX5u1Hk/DWT+er69bpVStfirnifCz
         V39g==
X-Forwarded-Encrypted: i=1; AL+hErFGrQmQNN0ln71tsd+L/JgN6onCfzMdpvX8eDlvPc/QzTSNzBsgcAk/+o9tXQtEQI/H8IMaWXg0S365xQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z81+tMYN/cUHnlwOFLho3CRsCO9infbQd+vP2441DgUb0GIxJzF
	08O3e0YGoy52bs8AHKQluz2mQTUxjO+jcJK0HLbXJV6EtQYVlo7LTHpT
X-Gm-Gg: AZFdTZdibf2O3Z0G3nUm2D1+TJ2zCOdsuD+MZ789KQDR0VEUAbKfXidMKIIFTL3a3Np
	CLtckvp26Np0bL+b7QOu+d3GIiUgOUQmd1kKidi6TQe4M7PWdI226+ifYeejrzQbfywEK5jnwoN
	Pf/00FSfxM2JRthHXI/rArKRiMe2w7wGUQ3/cV9q3ltMHyiVlhYoyBkMY0RKvrznvFy+v54XGQE
	b1rjlzvgFn4MfepHFUfbXYInpCD3cSnpxlfjl2QNgSCbclmza20b9T7+gRwJbQgyLCH2wR4Tv6U
	cLFZYaGSAVIaXcqAan2VrmDEu/I4dMFni2jfb5fUzOmS0z85P3CZoZcMI1rboVJu+/cmP6Jno81
	Sm0oMujcjTgKa5vZJPvplRulWHAYfHalGYz/tioaMBgNZ4bCipNPmp+k3xnGdZUZIhFFfPd49Hc
	RlijjIelyLmmMCcz7B/8rpsniUt4FikQqmHXgkNmx5YNlAbVJLikmzV3/OkJqw+TjyERpNwrro6
	6eF3eNd9zo0G0P9gfSSnVXGN6ON8OsiW3szlzrrJxpAbJZz4tiIyNvSeMbFo3tkOhxl8+c04qna
	3+hxsrNfLConiofpQ3yLftKGHuvaWPug8Z6I7EuoUKFY6y+R2BOZ8sNO8IlEdfVLFgx5rLcQchD
	HLLsW90XLBQ==
X-Received: by 2002:a05:600c:46c9:b0:4bb:5f07:10d7 with SMTP id 5b1f17b1804b1-4bbeb8eb672mr44706735e9.26.1796394436051;
        Fri, 04 Dec 2026 06:27:16 -0800 (PST)
Received: from eldamar.lan (c-82-192-247-196.customer.ggaweb.ch. [82.192.247.196])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792c9sm166960305e9.3.2026.12.04.06.27.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:27:15 -0800 (PST)
Sender: Salvatore Bonaccorso <salvatore.bonaccorso@gmail.com>
Received: by eldamar.lan (Postfix, from userid 1000)
	id 32170DC04A2; Fri, 04 Dec 2026 15:27:14 +0100 (CET)
From: Salvatore Bonaccorso <carnil@debian.org>
To: Julien Leclerc <julien.leclerc@saatchi.fr>,
	Jeff Layton <jlayton@kernel.org>
Cc: linux-nfs@vger.kernel.org,
	1153524@bugs.debian.org,
	Chuck Lever <chuck.lever@oracle.com>,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH 6.12.y 0/4] Backport for "NLM/NFSD: Fix lock notifications for async-capable" 
Date: Fri,  4 Dec 2026 15:20:28 +0100
Message-ID: <20261204142703.1100372-1-carnil@debian.org>
X-Mailer: git-send-email 2.55.0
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

Hi

In Debian bug https://bugs.debian.org/1153524 reported a regression
after updating from 6.1.y to the 6.12.y series, explained as follows:

> After upgrading an NFS server from the bookworm 6.1 kernel to the
> trixie 6.12 kernel, blocking locks taken on an NFSv4.2 export by two
> different clients are no longer woken up when the holder releases
> them. The waiting client stalls for about 30 seconds (the client-side
> NFS4_LOCK_MAXTIMEOUT back-off) instead of getting the lock as soon as
> it is released. Setup
> 
>   *   Server: Debian 13.7, linux-image-6.12.116+deb13-amd64 6.12.116-
>       1, nfs-kernel-server 1:2.8.3-1. The export is on ext4 (md RAID),
>       options sync,wdelay,hide,no_subtree_check,sec=sys,rw,secure,roo-
>       t_squash,no_all_squash.
>   *   Clients: two Debian 13 hosts running 6.12.116+deb13-amd64,
>       mounted with vers=4.2.
>   *   The clients have run 6.12 since August 2026, and cross-client
>       locking worked while the server ran 6.1.0-54-amd64. The stalls
>       started on 2026-11-05, when the server moved to 6.12.115-1.
>       Nothing changed on the clients that day, so the regression is on
>       the server side.
> 
> Reproducer
> 
> client A:  flock -x /mnt/share/testfile sleep 5
> client B (1.5 s later):  time flock -x -w 60 /mnt/share/testfile true
> 
> Expected: B gets the lock after about 3.5 s. Observed on 2026-11-09
> with 6.12.116-1: 31.61 s. With both processes on client A, the wait is
> 3.51 s. Server-side traces (6.12.115-1, 2026-11-06, kernel tracepoints
> during the same test)
> 
>   *   The blocking LOCK from client B (WRITEW_LT) reaches nfsd, but
>       nfsd sets the lock without FL_SLEEP: posix_lock_inode shows
>       fl_flags=FL_POSIX only. The server therefore treats it as non-
>       blocking: it returns NFS4ERR_DENIED and records no blocked lock.
>   *   When client A releases the lock (OP_LOCKU), no nfsd_cb_queue or
>       nfsd_cb_notify_lock event appears. CB_NOTIFY_LOCK is never sent.
>   *   The client behaves as designed. It waits for the notification up
>       to the 30 s cap, then retries: two LOCK attempts in total, at t0
>       and at t0+31 s.
>   *   I found a recent nfsd series that fixes the FL_SLEEP test in
>       nfsd4_lock (introduced by 7e64c5bc497c), but for the opposite
>       case: FL_SLEEP wrongly set on non-blocking locks. This report
>       may be the mirror case, but I have not confirmed the root cause.
> 
> Impact
> Any application that serialises on files shared across NFS clients
> stalls for 30 s per contended lock. In our case, PHP file sessions on
> a two-node web front caused gateway timeouts. We have worked around it
> (sessions moved to a database, load-balancer session affinity), but
> the bug still affects other shared directories.

It was forwarded to th NFS list:

https://lore.kernel.org/linux-nfs/SADPR02MB574770B2C27CA5277D9878958CE84D2@SADPR02MB574770.namprd02.prod.outlook.com/T/#mf090eb57d7770d471224ec0cb6a564ae2010d75f

Jeff Layton determined:

> Ben Coddington's series fixed the check in v6.13. None of it went to
> 6.12.y:
> 
>   8cf9a01edc21 ("fs: Introduce FOP_ASYNC_LOCK")
>   2253ab99f2e9 ("gfs2/ocfs2: set FOP_ASYNC_LOCK")
>   7e64c5bc497c ("NLM/NFSD: Fix lock notifications for async-capable
> filesystems")
> 
> The recent patch you noticed is 246a90a5109b ("nfsd: fix FL_SLEEP
> being set unconditionally for all LOCK types"). It fixes a bug that
> 7e64c5bc497c introduced, so it needs to be backported along with the
> other three.

The 4 patches following are matching the above.

*Though* I defintively prefer if those will come directly from Jeff or
will get an ack from him here.

In Debian we will be in need to apply those ideally with the next round
of updates we are going to push.

Regards,
Salvatore
