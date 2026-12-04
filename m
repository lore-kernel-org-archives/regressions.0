Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394450;
	b=KyKMkJs/Pr5eSSod6MeLEFZRPJmKdqVX50AhZhVTMiFWrwgiobOxHMDGLULzxEujzKkw
	 W7a3HTBIdpCNqispZ3QBAImKIeRwCMuqNTZP4/5ebRsoEqSxHDu6HD579S9wA0YVcVE6q
	 j7bJm76bNLklWpW5RgPKbMY1aDUdZVGvqq2hCxi/t38D8hhPq58BIdIzuNudWaasrznMJ
	 DokJmYbmOEjupP1VQFeosioWS/5XDkKVUTYAtGpJyRW+3hEnrLJtcI8qAD+2No/uZjlzh
	 UVGNb/pBEZLbqgwT7/BMD9+G6/NFhDlxM52YYn9xo0R978J6dcQthD3MLUNpvybbW2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394450;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=UoQva/0Tr8QsBQZSg5ot415ylklP8OjyBtdrCsqpGZ8=;
	b=3tYVFPqIURlflieuxv+Bagaqi+PY5aZ8/XlXnnL+/CmaCktmjmV2YXAJ0equ6Y/KmeLv
	 e4NCNJEBquiJoJBkVTluf1+0M0FVrrrYccs10jyn7POvNAiVUu+23IlecIPGTME4M/+uZ
	 YKZFwRrT9duiTfySX7TqMWVG9HHdRnK4mSNgJbHnaCpBlbKMNKjESioqJiZNceBGycBi6
	 LkmJncvXHlBDB8UQJYioaI1Vi8dyK10KF5+msshcyVzGHxeVhHDVIYmjqDHNy8mruvCH6
	 EYjqgEYci6GROeC92umwNnG2DTf0M58DQWbdUPAqUQ0CccZDr2XlnDL0SzkieNmYVPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=debian.org;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VOyb6zfw;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38EA8606A336
	for <regressions@lists.linux.dev>; Fri,  4 Dec 2026 14:27:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38EA8606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VOyb6zfw
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so9810035e9.2
        for <regressions@lists.linux.dev>; Fri, 04 Dec 2026 06:27:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796394449; x=1796999249; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UoQva/0Tr8QsBQZSg5ot415ylklP8OjyBtdrCsqpGZ8=;
        b=VOyb6zfwC4yHUypbYd1Yh+7xRABSaL7DCr+6SfMN2p+QBOewakyfhZdmPCexkgl3JY
         kA/HcJ1Lk9qFwosvqL2lbtA09yFhQgGQDIDeWE6cNF4YvPlmGbV/wvMwRKv6qYtCjjli
         PSFNe0nwqbuoURBQUVvREM63p78PInkHL38xNma6bNke3xgBAnuBXEWSOnjFLP5TXLTT
         gR/BJmYfJxF62HshKD4/OsxDhqOVhKuDarumUShOiyi9ALYcYgsVwkgcXSf+Aw2iMTft
         IURAoq+vtri//nfgHZSxm9cu8SsJl4ruqSN2PZDmRoU/cATnNeCtNsxkkHzkfXRZmyl6
         udXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796394449; x=1796999249;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UoQva/0Tr8QsBQZSg5ot415ylklP8OjyBtdrCsqpGZ8=;
        b=u6Lneg9MYrV1+WZYs7wL2ggL4fNtHG6ZSRcitzMQ9A1BNHtNcW5Nv9v/sUApT1T+YJ
         OC0ChlGM84EQ45oukvE2RUqzp+n9tC93MMIoKNZN09dSJ18aUvAGOc8xcaxfYMwo91pU
         hPP+ofeeOrpM6cBFDNau5FSj+MVG4RqElj0RcGu3nhGmLq8eQAiuUV0089vhu+VHkVPp
         9Gz8GfQdVwVKzsruoRWCu1k1q+oJnUIM+xVZ10UxfBxR1gbAeeejyrpf0a/1j0ty2R3j
         kM9BbQH8kNkevAnn0wMHhjh4xxE1qJlwQI3Oc7I67yT2pegEdSBAzvcPPmJcV2A09zzM
         +sWQ==
X-Forwarded-Encrypted: i=1; AL+hErExpFJMYaSwCHy5zrxY4CwRhrPBp7UnfBiuoqh5X3Z/Mn2cUWmVHHZRjoWDW1eXLi9pCPakyMfg/cJlgg==@lists.linux.dev
X-Gm-Message-State: APuU4Z++e6OstFvamS/2PJ/cIpcgP8cBQ+uCjyjWZ7+RyR0Cd/WkpcPE
	lVIpMNIK8R3wysRip/EsHm2SScUUbkoaAPwbpaSfEf7xhyoob7KO3GnYlJcTzqGa
X-Gm-Gg: AZFdTZd0CPkI1Ca0InD9g0iLGHLBJ0cQ97rsIpoPN3oCeFLLKiyUj/QPxlpPgpHJkF4
	7hZFqcYbKGPDLyd4FvmbbKvH8xaGgheFPsYTAnVU7cImPbcJXHT9FuH6U29Cju0z5zVs/RjSiMz
	z6WxRMHn+RZSuHkmEVQMtKIKoA5vozD0jasaK5kTc5XZ/Y/scKwxIlzMmuj+X7ohxTc80OO6i8Y
	2OfB0aeGoDYkcvNyrlYFrNEmdpCkOg6yvq5/bLK0WW+TyrWcm76/L5/PCK5lS+Wh/FI0TWlz9ay
	A1QteVoOTRkTGlRmYtU7G7dYRlxJLAlghwDH4YDBONocqcSPYwueRgturTj0eCG3Gof1MUqtevN
	wDswlByZUclUO9wzxLEDkRLGwmxdn9hItLBlsdT4/Z/Km9UviLl5/SVVTa52zg1QKdCJs5g+b9n
	BsYOB29WmyTsNJGYJOn3Kj7kq3cKULuO8fVNomo3ivvQ9Dd94d+apTwThoNFyfzRLKtiiRU9VM6
	eAnz7+jswb+AczEGkIdOYvk2TQ7GKdniNbQwDwe9LsUTJpFHe5Ta/jrFFxPE5HroTmVVpQrYN6o
	UaGJB2gTyy0VEAmnNS9oo5aHd/VRs/aldvTu+wiNwEHiHT6pkALTSh3FOFNGh5tzdyXHev9TDMf
	OXRtDOZreOA==
X-Received: by 2002:a05:600c:1d1f:b0:4bb:68b9:f610 with SMTP id 5b1f17b1804b1-4bbeb850fb4mr41051145e9.9.1796394448574;
        Fri, 04 Dec 2026 06:27:28 -0800 (PST)
Received: from eldamar.lan (c-82-192-247-196.customer.ggaweb.ch. [82.192.247.196])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbeeef5176sm25426475e9.0.2026.12.04.06.27.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:27:28 -0800 (PST)
Sender: Salvatore Bonaccorso <salvatore.bonaccorso@gmail.com>
Received: by eldamar.lan (Postfix, from userid 1000)
	id 61DC0DC04A2; Fri, 04 Dec 2026 15:27:27 +0100 (CET)
From: Salvatore Bonaccorso <carnil@debian.org>
To: Julien Leclerc <julien.leclerc@saatchi.fr>,
	Jeff Layton <jlayton@kernel.org>
Cc: linux-nfs@vger.kernel.org,
	1153524@bugs.debian.org,
	Chuck Lever <chuck.lever@oracle.com>,
	regressions@lists.linux.dev,
	stable@vger.kernel.org,
	Chuck Lever <cel@kernel.org>,
	Salvatore Bonaccorso <carnil@debian.org>
Subject: [PATCH 4/4] nfsd: fix FL_SLEEP being set unconditionally for all LOCK types
Date: Fri,  4 Dec 2026 15:20:32 +0100
Message-ID: <20261204142703.1100372-5-carnil@debian.org>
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

From: Jeff Layton <jlayton@kernel.org>

commit 246a90a5109bb2857db41f491277882ee2743b26 upstream.

The FL_SLEEP guard uses lk_type & (NFS4_READW_LT | NFS4_WRITEW_LT) which
computes lk_type & 7, non-zero for all valid lock types including
non-blocking ones. This was introduced by commit 7e64c5bc497c
("NLM/NFSD: Fix lock notifications for async-capable filesystems") when
refactoring from per-case switch arms.

Replace the bitmask test with explicit equality checks.

Fixes: 7e64c5bc497c ("NLM/NFSD: Fix lock notifications for async-capable filesystems")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-4-8
Signed-off-by: Jeff Layton <jlayton@kernel.org>
Link: https://patch.msgid.link/20260611-nfsd-testing-v2-10-5b90e276f2d9@kernel.org
Signed-off-by: Chuck Lever <cel@kernel.org>
Signed-off-by: Salvatore Bonaccorso <carnil@debian.org>
---
 fs/nfsd/nfs4state.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index 6487d9706de0..b911c08546dc 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -8398,10 +8398,11 @@ nfsd4_lock(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 		goto out;
 	}
 
-	if (lock->lk_type & (NFS4_READW_LT | NFS4_WRITEW_LT) &&
-		nfsd4_has_session(cstate) &&
-		locks_can_async_lock(nf->nf_file->f_op))
-			flags |= FL_SLEEP;
+	if ((lock->lk_type == NFS4_READW_LT ||
+	     lock->lk_type == NFS4_WRITEW_LT) &&
+	    nfsd4_has_session(cstate) &&
+	    locks_can_async_lock(nf->nf_file->f_op))
+		flags |= FL_SLEEP;
 
 	nbl = find_or_allocate_block(lock_sop, &fp->fi_fhandle, nn);
 	if (!nbl) {
-- 
2.55.0

