Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798512276;
	b=ucdcjH6oSICp9Svmo0H7Q204ShKVLUa6eLenqyO0OAJNdYa0Rna01TjVN5zj5ZJvozOw
	 8grtaQnqMVn8i9OaLoJ6Z59VA8YKJCyeJOwjA5WekuuqUFprFLsn3uvImuJ8Yu8MJVa0b
	 Q4GDwWmvTwhAIltVMm6gMRtz/zQ6PcF58RqzoqrCUP0YK+RykF33vosQKfxfsE43MS6iw
	 WdcJqvvLVAyF42fCjLC3Ye6mIfa10ISl+/iU+NVYiaBirPJz7GyoMxtka3VeO0RHJ7lhY
	 K8fiCu+QtZTD7iZaiLd6R55kpEQOOPth+MLgnSfFSiNE92KZ+aQPNjv0Tb4JGpPYd6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798512276;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4S43SXFRPe0BAK7+pHMLuCVMcGoDb8gt43u9EP2U4rQ=;
	b=gp0aAe3iz1pFzPnUPSUwkYub79/y1tuuWs78snhSOM8ANYwdtRZeunPucZW//vIpxJ2A
	 Ye5EYLcc+mLGpBDhPlBl1ymMh2h3qBeSGdOIIoaDaOz4cT462CJ196acdME9Iq+rFD8o9
	 O5cNNpx4RHjBSKAYktqI/66SFMPRziUyqU3HTnVtGPVmvYegArUn+bQcl5ajVJLogQ3Hb
	 4/m5Zqrzh5MNibaw2eMeV3Sls9FyZQuzsZ3KP8/5Yv8y1KOnefGmoMXcEzHOQR4DCIS5U
	 WjsnNJ1ZdWH6tfQP1nbmbvlOGp3CNvLuCQlRWXTdhrLDJJB5WLvXbPdoA0N2kIWqOhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y4rkNE0P;
	arc=none smtp.remote-ip=209.85.217.52
Received: from mail-vs1-f52.google.com (mail-vs1-f52.google.com [209.85.217.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB1EE606A335
	for <regressions@lists.linux.dev>; Tue, 29 Dec 2026 02:44:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB1EE606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y4rkNE0P
Received: by mail-vs1-f52.google.com with SMTP id ada2fe7eead31-7dd924f6485so1545058137.1
        for <regressions@lists.linux.dev>; Mon, 28 Dec 2026 18:44:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798512274; x=1799117074; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4S43SXFRPe0BAK7+pHMLuCVMcGoDb8gt43u9EP2U4rQ=;
        b=Y4rkNE0PPvznDWajlgSS+n3OwhoK3n56Nv0x09eMBe1X8ALhODrNWIBy/rVvCqtKOE
         TuwNnUITBxEf7UgO1JJR+0l73IAC+9aYofNoIyM3GSQQJ4WcfOpmNWzbu6B8aWMNw6Z1
         nk1RKyBRRE3WZ8kGA99VyawcsdHolhc4d+rOTMONQTWmCcNcn+yu6iCUJXTz2TETjFHa
         +2VKreMWP4C4W4qGh73B9/fwpVt9w096glL/mMLz06+VTIV3DGAh4hV7H3GVGkpflFtQ
         9aPrG0N0dGd2sf1ceLHhlHK6zu02kPUc7W61JcvvUGQfmkDxiINQbZNN2auHXdbSCUJm
         U6BA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798512274; x=1799117074;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4S43SXFRPe0BAK7+pHMLuCVMcGoDb8gt43u9EP2U4rQ=;
        b=ZAVOrEHq6f+ER/er5H+vlD0lSb3acyzNq5nyZV5E6AGrN6N77Aol/Ay49UpKKj0ftO
         /IxeFYUafXMBK+rGzDcdkzh5gI5hvtnnsnw95AqyptMTYe3muLpcwilh5cnY+eaEhAxR
         HLkAlhFqVw0uI3UaXebCIUFMr+MBCeCqju8SFO7HbE2xAbg4CmW3bq6diy99eOtPfz6i
         7rc61Vzx4nM5p2VH4EdYX7r60lizyNAo6Qc9epH8F28BjrZmMI13CNwUIq+xqpMic55D
         Ry5eCQkygKsrtOCgt9SFFJMd7USMxhuX/wjhe/vEevm9cFERC8Rr5Dk4FpPPQsD29H0z
         0uSA==
X-Forwarded-Encrypted: i=1; AL+hErH3Lp3R2tvHqap9KWEVTxDFLqiWa3S1BPAH/BFZcf3BuOnhxr03y9kh7cDJ4Di5MGz4tWn/j+8k/OtkJA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGcWiveJ5ru1G27MXNoi6NjDD877cRjygija892wnL4IQELJ9jX
	gwOTWK2KjZyaalezgbQHD3jlzoQl+fvSsiYUta+Er9LTCNj5sYbv3qck
X-Gm-Gg: AZFdTZdcmlhud7tveflkF6MzrKA7aQY/SLXmXvQSULZZY9ubP+C62cbp5XAZMWkUDaq
	qNvXniPvx2W36AfSnpmzRZXzm04kw4qb0hgKt+VoGgyv6wVqIe3Zkl7NPbgo9zLzty9XLCYz/lo
	GTAlDrMKcp+uMbjaiDee4CrmJQhmU75IJbwSs6ywiI2pdzsdf5/aw/IZ8dn+x/Jmzca32X2h5LL
	rHekKYIUqhoAUK/eoPbQPo8lmtCKxN1ZzPgKClb5tJCBR79qQiF8zudshOI+o6vogx9UzKUUXCO
	bdbbvifGRBzD9lqt0viUC4m0YCF2MwKFqEokRu0MWVYYP2u0mcv9s8hs4s2rmnUtRnIQtJ49B2E
	KgabW9e8fssaPrwXC7/FxDkXUYjjhoU3/iDaIT5laIBsF+RFhwi3ODownAPJn7rqA3w67ysftH3
	Uy7oqW4yXtG34L36k0PLimM+IThmF1yPANvY+9ev8O3gwKPMxoBFAgyIxdB6/gUKIIFG7Ow093J
	ZnuUokTrSO4ec3uHJGHMypRM2Z0KxBnw5nlQ4+Ou8XNpzsvO48MIwqTN25u9rSs8/d6UX4FrGZC
	hv1ZuqCOsVbhX/zPWuCU/61Nvq2XyrmhX7vvZ4Pbh/c05uslwy8BR1PiDON0kp8CyvyLO19G4+v
	gb+TAbTN4
X-Received: by 2002:a05:6102:5088:b0:7db:1890:ba6b with SMTP id ada2fe7eead31-7ddbffe5467mr5400158137.13.1798512273733;
        Mon, 28 Dec 2026 18:44:33 -0800 (PST)
Received: from localhost.localdomain ([188.241.177.232])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a3b0b43c8bsm3647486241.1.2026.12.28.18.44.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 18:44:33 -0800 (PST)
From: Augusto Cesar Perin <augustocesarperin@gmail.com>
To: stable@vger.kernel.org
Cc: sashal@kernel.org,
	gregkh@linuxfoundation.org,
	johannes@sipsolutions.net,
	linux-wireless@vger.kernel.org,
	regressions@lists.linux.dev,
	walt@mckelvie.org,
	Augusto Cesar Perin <augustocesarperin@gmail.com>
Subject: [PATCH 6.6.y] Revert "wifi: mac80211: chan: chandef is non-NULL for reserved"
Date: Mon, 28 Dec 2026 23:44:24 -0300
Message-ID: <20261229024424.981-1-augustocesarperin@gmail.com>
X-Mailer: git-send-email 2.48.1.windows.1
In-Reply-To: <b9a73b8f-d8bb-4967-a2ed-b81f41c68f18@app.fastmail.com>
References: <b9a73b8f-d8bb-4967-a2ed-b81f41c68f18@app.fastmail.com>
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

This reverts commit 32d0b58079eda1019c0c6d012d8a13f74852b532.

The reverted commit relies on commit 0a44dfc07074 ("wifi: mac80211:
simplify non-chanctx drivers"), which removed the last caller passing
NULL. That one isn't in 6.6.y, where ieee80211_chsw_switch_hwconf()
still passes NULL and has been failing with -EINVAL since 6.6.97.

Drivers without channel context support (most of them in 6.6, e.g. rtw88
and mt7915) now warn and disconnect when the AP moves to another channel.

The reverted commit was only picked as a dependency of commit
d87c3ca0f8f1 ("wifi: mac80211: finish link init before RCU publish"),
which doesn't need it.

Newer trees have the missing commit and 6.1.y never got the reverted
one, so only 6.6.y is affected.

Tested on 6.6.166 with hostap's hwsim tests. 9 of the 11 ap_csa_* tests
fail without this revert and all of them pass with it.

Fixes: 32d0b58079ed ("wifi: mac80211: chan: chandef is non-NULL for reserved")
Reported-by: Walter McKelvie <walt@mckelvie.org>
Closes: https://lore.kernel.org/stable/b9a73b8f-d8bb-4967-a2ed-b81f41c68f18@app.fastmail.com/
Suggested-by: Walter McKelvie <walt@mckelvie.org>
Signed-off-by: Augusto Cesar Perin <augustocesarperin@gmail.com>
---
 net/mac80211/chan.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/net/mac80211/chan.c b/net/mac80211/chan.c
index 29a6ad65c9a8..9ae0ca1a528a 100644
--- a/net/mac80211/chan.c
+++ b/net/mac80211/chan.c
@@ -89,11 +89,11 @@ ieee80211_chanctx_reserved_chandef(struct ieee80211_local *local,
 
 	lockdep_assert_held(&local->chanctx_mtx);
 
-	if (WARN_ON(!compat))
-		return NULL;
-
 	list_for_each_entry(link, &ctx->reserved_links,
 			    reserved_chanctx_list) {
+		if (!compat)
+			compat = &link->reserved_chandef;
+
 		compat = cfg80211_chandef_compatible(&link->reserved_chandef,
 						     compat);
 		if (!compat)
-- 
2.98.0

