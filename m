Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797778098;
	b=D1aNWICip4zUSDkTxSLIEWsuUN1abUsZG++2XQQZraLW/qW+ZtK/s2OyQyFi43Go04XB
	 S6kUs+M2IKMy+YBhoQfUn6k7++1skbv0Yp9DeIGiaYNS17kMRHHGrNsjIc1FdsvVHbPeC
	 Qh6xAt12JTj66DQwWiwJPNFEqhDHz4u2vWUiTfBYb8NRAqh9QhJLrGM1I9bm3rofcsCpF
	 mSCSbmZM4IzapsfCS+x6+r/7I8QR6G/7u1I8KRtlJ3s0OoRlKyS6HmPfPynMxhokvaSuF
	 cP4eMp8j64HaipQwa3FJBh81k04scTkw4gEyQaZnxldoGVsN+iTGewqQtU3ZvUyVDrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778098;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qkuwP5AVcjmL+yszgMTHIuT0uXZtwMGygHHecmngVyc=;
	b=zMmLZ1XzV6SLtfDBEBrS6jnoPA8z0zcpqAzcqZLnRCuLqlbuSWj1Ea0hfemYLhemTg8p
	 1bXOhyzgHQMrIhod3iqCMxLfDnEgm07js8M6/2ij5JVzVNRPJ036YwQmIN9a0717k9mdv
	 mQajojH3vs1ryqa9iRHtiDgkr5o0OS395EdsfcVY/eZaNilcwtMwHvb0UK8QHEWCTpPdo
	 t77VlmHQT/N0B6FR7LIWY1o6NFwY+aporlS9u4piBNcuY5iGwjeYmRX+iA/cy2yr0ZpAq
	 jmVDz1uRIV3BCTPTnVokJqSUTdTlhN5d/Zrp9dhNz3ZpVjpFivt7ax45ZHAim09LCJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="GCEL4/gk";
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84461606A334
	for <regressions@lists.linux.dev>; Sun, 20 Dec 2026 14:48:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84461606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GCEL4/gk
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-95157d59e0cso201961485a.2
        for <regressions@lists.linux.dev>; Sun, 20 Dec 2026 06:48:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797778097; x=1798382897; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qkuwP5AVcjmL+yszgMTHIuT0uXZtwMGygHHecmngVyc=;
        b=GCEL4/gkux8DiZiAZsvvQGFdvxe/vt6nnVV2/8ZzHu6r65+V5VculmV6Rf7dQtn/KI
         tUA/LwuGa3PziJuXY5M1H5GkFwvakYSGy8Q4gPL/sMlPDaOiX+X3cPozqFsxyDvmGv2s
         diUl9iEVRkIaNClfpQGKra6vWTazkYxiPyFRU7Bn5tcB2l/R5o4XX9XE4dhdNvkl/7so
         B81/4jNk+udDaa9VfVvL63QcaH7MlBN2vu+dXq+r3QX5ELmnuPwi3kiGbEOWr5c+BFDQ
         OYcfK2xyoms1oTx2loUosY7GJmDlfH4RCYQ3ZMdoaL80mS+2NlI9phtt61IjEfl+QMmf
         yzmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797778097; x=1798382897;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qkuwP5AVcjmL+yszgMTHIuT0uXZtwMGygHHecmngVyc=;
        b=1sIfCeliwat2+8Y7C6AeD4596fleEnL/EPSBPVXCCnX52U6M9KFKaqdCBD4yEWS7mh
         etD2H3DNN2OKFr6NR7/rZtgZ/XrCHwGKdwtDRkcHKE3mCofDuVnSIN1LcS7jmIZqbwD1
         LgASxujI43y8SbXqTZDIaJhkcw3DeQ5Va1t7FXND3MMysD0SKR5KG0ySdQ0iNb/B+P5P
         2ApHFfoRS6drifmUWp4F8sBTtzEFj24+ugAFPEcUxgsrAGNla38ILPY402M5WW2q9ICr
         8pyrj+EDQLzzTEeN9z/hegUM4JJbkmu1XmNs+aFiY/KC/+AVhwyp+XkVafqKjefhhO5B
         sEAA==
X-Forwarded-Encrypted: i=1; AL+hErEFJyufqcDV8+Ul7On5Ek4OfxoD+ZJe4wfYSE6OQg1jbzoz07EAwnYqYoxLvKLjF3gQripfDaPmb/mcsg==@lists.linux.dev
X-Gm-Message-State: AB4q+uE6Rava9jPXKyVKpj/SLKXdaggVc0QFrBFbbN82K6ExMEnwE7r2
	gH5J2GgDn7FX8EEPcT2gGSBdJC5OIFRaDqjUwaC37JmOMHHkuPDBgcPp
X-Gm-Gg: AZFdTZeODeYjW6Dy6XFvB8KviDtenJlfAruVNI2k95mc/AWI59UgmwIdCDHJfe9u1VF
	JvkUYpELsXZX2jTmfQUt919l92ROwSWZoZktaGG2nSp+81dX78BNllYLBJDD8Hs0XdippK3a3VE
	c9TGvjuJrwKRlXv+m6J6NXmWk9gBruEDu7yAcP2wqW1C/A+8rhzJOLlUQdYLIp2Vq3xQy9+tREa
	45p6GPVYvaPwAzpPuMcLR9yMphxLjBz4ZLM+YmhjnXcfI8idtFST0V7OpiGV9uwu+0JZ92dfE7B
	4b5h42S9Og89wVpdICEu77Ti3GDFFQyHFBpORASHIS/rOtCp3YI25lbYxBCSM+oMfYSQvBl9AgW
	3+QzdJjijExGabqlxOvRx8QFtZD3wtIN/3b3Gii7/A1RAXZ/Vi8o/L9MEnbfxojIAv/SG49ri8v
	618yIUvfVQZvNCf1Owlj2fKlU4DT1/s2rNQr9jXA0jXMO5KcfT1esJK+v1vqu5JDLD/gTk2pRFW
	ZGAkC8VBeGioB9z+4yOBZyRjaT6u7UaokVYypLdrDnlMhve3IYCqKOO6c9UB8qhoDLmuThldgC7
	j8cl1L5OET5jfdAC426c8vQW6Bf7gV1EGy82QGqv6LUNUZpJgaMlbqiuDW1GnU8m1k44P3Q5fTo
	l5g8mB+nc24jhp+wmAQI2kuaWtA==
X-Received: by 2002:a05:620a:ac07:b0:952:e017:380c with SMTP id af79cd13be357-952e01752edmr330161885a.17.1797778097395;
        Sun, 20 Dec 2026 06:48:17 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dc34bdb9sm352842485a.6.2026.12.20.06.48.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 06:48:17 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: stable@vger.kernel.org
Cc: netdev@vger.kernel.org,
	regressions@lists.linux.dev,
	Daniel Suchy <danny@danysek.cz>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] net: always set reason in sk_filter_trim_cap()
Date: Sun, 20 Dec 2026 17:48:14 +0300
Message-ID: <20261220144814.1154-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <a8c58e67-97be-4a33-b145-cf3925eebe10@danysek.cz>
References: <a8c58e67-97be-4a33-b145-cf3925eebe10@danysek.cz>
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

From: Eric Dumazet <edumazet@google.com>

[ Upstream commit 734ea7e324ad1cee2a21f909f756b5e2d903a224 ]

sk_filter_trim_cap() will soon return the drop reason by value.

Make sure *reason is cleared when no error is returned,
to ease this conversion.

$ scripts/bloat-o-meter -t vmlinux.old vmlinux.new
add/remove: 0/0 grow/shrink: 0/1 up/down: 0/-7 (-7)
Function                                     old     new   delta
sk_filter_trim_cap                           889     882      -7
Total: Before=29722668, After=29722661, chg -0.00%

Signed-off-by: Eric Dumazet <edumazet@google.com>
Link: https://patch.msgid.link/20260409145625.2306224-3-edumazet@google.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Reported-by: Daniel Suchy <danny@danysek.cz>
Closes: https://lore.kernel.org/regressions/a8c58e67-97be-4a33-b145-cf3925eebe10@danysek.cz/
[ 6.18.69 backported c78bcbd51976 as aef506d0978d ("net: change
  sk_filter_reason() to return the reason by value") without this
  prerequisite.  sk_filter_reason() then returns an uninitialized
  drop_reason on success; sock_queue_rcv_skb_reason() can drop accepted
  packets, breaking RAW ICMP/ICMPv6 receive.  Reproduced on 6.18.69 with
  CONFIG_INIT_STACK_NONE=y: a RAW IPv4 ICMP loopback echo receives no
  reply before this patch and succeeds after it. ]
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
Daniel already identified and tested the missing prerequisite in the
original report.  I independently confirmed the regression and verified
the backport on 6.18.69.  Sending the patch for convenience.

 net/core/filter.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/net/core/filter.c b/net/core/filter.c
index b21b3cd2e448..29c94ef10c06 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -122,7 +122,7 @@ EXPORT_SYMBOL_GPL(copy_bpf_fprog_from_user);
  *	@sk: sock associated with &sk_buff
  *	@skb: buffer to filter
  *	@cap: limit on how short the eBPF program may trim the packet
- *	@reason: record drop reason on errors (negative return value)
+ *	@reason: record drop reason
  *
  * Run the eBPF program and then cut skb->data to correct size returned by
  * the program. If pkt_len is 0 we toss packet. If skb->len is smaller
@@ -169,11 +169,10 @@ int sk_filter_trim_cap(struct sock *sk, struct sk_buff *skb,
 		pkt_len = bpf_prog_run_save_cb(filter->prog, skb);
 		skb->sk = save_sk;
 		err = pkt_len ? pskb_trim(skb, max(cap, pkt_len)) : -EPERM;
-		if (err)
-			*reason = SKB_DROP_REASON_SOCKET_FILTER;
 	}
 	rcu_read_unlock();
 
+	*reason = err ? SKB_DROP_REASON_SOCKET_FILTER : 0;
 	return err;
 }
 EXPORT_SYMBOL(sk_filter_trim_cap);
-- 
2.43.0

