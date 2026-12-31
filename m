Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798677776;
	b=GUGK06sYwGm0fVBdJieaNpxOWo34gJ0bcLaoxiTZ45I/kqEEjeq4Md15XSsZ0spOlks3
	 h1CTmDtNR2rFm4rGvBcBsjx7HktKrmJiC1Nxnaw6WOu1d/ACQcU1I9qSipX2Lqzc2+k3N
	 6ilOj6TLuGZRja3hC8aXQy3yvV6iVY68J9H7d4dBZtjlWnC23A/MW5K4ky+7AT/7fX3bI
	 p5yARHezev2tbkI9yU5n7IlWGJv2hfZqdZx0C1lTu4O2oyKU0TWdG7LTTFxmrQYCzgIcH
	 +/ms78JXnXWAVmcxfpnclu1c88Qm4gRjEcniY6sCUAjcNZRfir71TfoKzRYUqNPk8nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798677776;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yMIPPY8T7vWy2r5tJzHNv0v5UPX1Kj1x1uKOC4htxuE=;
	b=cB2tzEmnCMF3BteLOEluHTrghrutcgQo6IYey9yUSeBC3Een17h5xjzK9nPsCtEAIJ9Y
	 JhGCbeyUPfkbG8YwoQyR085GbQka7P1/Hza7M3nC4ZOKmhkmBBYBcKNezCwz5r6F44R6z
	 a19vlBjfyvMNjPlsbcj54LzUQ0kjuSbLpGUI7yqn9hBsl+UU514eMPEfYrL6ogrGDcqh/
	 618C4GUdW4I3aqOQ+nH1jTMcJe/08ZCpsplSK36W05EdiO4MDY0XAUAUy1BoPMmWoHYT8
	 Fs9dVCZhJCqrC8mM4BSa719AD85DJsXLnCASZX54Jyzsotaq6MKLP7b6pZOVPvWqzzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lCqLx4nI;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53079606A683
	for <regressions@lists.linux.dev>; Thu, 31 Dec 2026 00:42:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53079606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lCqLx4nI
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38ab8092b33so11623962eec.1
        for <regressions@lists.linux.dev>; Wed, 30 Dec 2026 16:42:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798677775; x=1799282575; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yMIPPY8T7vWy2r5tJzHNv0v5UPX1Kj1x1uKOC4htxuE=;
        b=lCqLx4nICzIwrI+y+KWCBLlYTauXunekmtjgnty4QLRilLGYpUJ/fxVk+jhAjKfhwY
         wlCJfPtVyDoZIomjhv1dpi3WXJ9THfxV1DAivb+t6pPUznrQqwfzlXWDCCYPzViz5P9a
         jeLfHd16sS6vbQ9f31ct2VvVsVbr3IT5m6dxz5ix/KNlJAXSK1Mf9H8ybtmzNTkj1wli
         D1N0I4SF+NpAetuU/CmBfCsLx+glOwASeJ2ydhdzYWgJy7xAL7OyZ8uBfWHDmBeOtwl3
         GxYD7wThIi3GTqXYv3XL9tT6LdJDb4cr1ZptaOZcMXa6qlzlk1gaip0rNieUUe5kr7cP
         c97g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798677775; x=1799282575;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yMIPPY8T7vWy2r5tJzHNv0v5UPX1Kj1x1uKOC4htxuE=;
        b=XT2RSwdDGQHJnLMVgBMFoe1pnH26qZDnGfiHWPr2dVtoT8cGXMP82gljK/sTA9s5ol
         KyaXe7mj/cRKa+grQwFFVNMjopQalsQkwHugPlpzHxUw6An1uqxEHMtdDdcwuM3AQpyp
         XGtgiER7ZwZzqYiYdhRcFLCB4lMU8Yz2P/a4W9/7RaUMQ7wAoegS5l6OkyBDbfmGGFJ2
         XByxVnh1K4xOhoUlXrDX6Am9GTPPdfoTS8Mutsxj2BoiaiVje2MQ3+7JmKv1NvzVTHgg
         R6pSwoPySWBomPG35hVG06PHtQt6u6Nt01S+lUs25QWpITnF82YEA9kUvzOJy6BTkFm9
         ku2Q==
X-Forwarded-Encrypted: i=1; AL+hErEMUMmMiP3rhOrTA4ZI4wNJyoq1XrS365jkaWlocnYLzYmseVMh7YakG4TrxEq52HycHovLL+4BKvOy8A==@lists.linux.dev
X-Gm-Message-State: AB4q+uH8m4VcvzltHRavVhNovhN4xJNQ3viT43WBPZ2erXEWDfw1gfGQ
	cHg5Qgz47pOWOhZXB5/1UrKKIODkMoyrupy/9bOKlPsBqyiNrs4NTM1x
X-Gm-Gg: AZFdTZerJ103WapoZ8J5jbxZHAk0AMhOgrq3TMF71Rofnp6PvSXYZCybgZZ8DYMYsFX
	gSgKX8AGqRKQOJRduXgGBDc6JNsomvszStbSslot2HOlFusnqcwZRiD/5o4HmyYuTIaW+tlIQvp
	5y0ABh5lhXNn5ydmot3vseeNEHFVq1QyK2hdMSQb6Jol8fhCSUvVC0UrqBYWnfmENrWK6RK1bZB
	Ij2m2xD5eTCkbLwXyKRO6gWazrGiwwcRWMkUsTO6eVLPE+ysk0tQFnQMwVLCFeHgReMF6MyHBNV
	UPQ5mIzkVp//D4+stwxXv9yY7jGCGE2C3XkG3qs3iGAtQ9PGAxk6L+e11FAf61prm8wfodcfjd5
	vOu8pNSsMmhffdZYiD1pdwo+mdc+egChBQ/TQUUuZ/0Lq0/pqzKlxKU+Vy1Ryq79Z85/hZETcUY
	xcgAwA1wTtq77p+R1ewUbL3g3IQfd1pkzlQcFqEU99L0CCMPQuVU5W0nkw4aCigLWd4CbTAxoGd
	b9rRGSKVDZSMul2U9W6ih0rZcdEC+dAvmOwMVZUYo8Aq5AsbNYvP43TZelRIfbROWNpQrJ3ClaR
	1rAu94ymSahupdhnmOTmkvMDLoqxDmcbnw0Cohluyrop1nQb4pnYYimkZ0js10herDcHuvlvBhp
	9bZivCVeyPTREopR5uHE=
X-Received: by 2002:a05:7300:f692:b0:38a:808c:bc57 with SMTP id 5a478bee46e88-38b278e403cmr39059740eec.22.1798677775342;
        Wed, 30 Dec 2026 16:42:55 -0800 (PST)
Received: from mpc.phoenix-boa.ts.net ([105.208.111.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d4f4535c9sm32540939eec.5.2026.12.30.16.42.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:42:54 -0800 (PST)
From: Denver A <denvera@gmail.com>
To: johannes@sipsolutions.net
Cc: linux-wireless@vger.kernel.org,
	regressions@lists.linux.dev,
	Denver A <denvera@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH wireless] wifi: cfg80211: clear wdev->connected when reassociation fails
Date: Thu, 31 Dec 2026 02:42:37 +0200
Message-ID: <20261231004237.1120734-1-denvera@gmail.com>
X-Mailer: git-send-email 2.98.0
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

When a driver that implements .connect reports a failed connection
attempt while the interface was already connected,
__cfg80211_connect_result() drops the old BSS and clears ssid_len, but
leaves wdev->connected set. 

From then on:

 - cfg80211_connect() returns -EALREADY, because wdev->connected is set;
 - cfg80211_disconnect() returns 0 without calling the driver, because
   ssid_len is 0.

wpa_supplicant reacts to -EALREADY by disconnecting and trying again, so
it never gets out of this state:

  wlan0: CTRL-EVENT-ASSOC-REJECT bssid=xx:xx:xx:xx:xx:xx status_code=16
  wlan0: Trying to associate with xx:xx:xx:xx:xx:xx (SSID='xxx' freq=2437 MHz)
  wlan0: Association request to the driver failed

So one failed roam keeps the interface offline until the driver happens to
report a disconnection or is reloaded.

This path used to clear wdev->current_bss, which was also what
cfg80211_connect() checked. The commit below split that into the
per-link BSS pointers and added the connected flag, but did not clear the
flag here. Clear it, as __cfg80211_disconnected() already does.

LLM assistance was used here.

Fixes: 7b0a0e3c3a88 ("wifi: cfg80211: do some rework towards MLO link APIs")
Cc: stable@vger.kernel.org
Signed-off-by: Denver A <denvera@gmail.com>
---
This was discovered on rtl8723bs, where an unrelated driver bug made every roam
fail, and reproduced with brcmfmac and virt_wifi.

Tested with virt_wifi and on a Raspberry Pi 3 (brcmfmac, 6.18): without the
patch, a failed roam leaves it stuck offline. With it, wpa_supplicant
reconnects by itself.

This used to work: 5.19 recovers, 6.0.1 gets stuck (both unpatched,
virt_wifi). I have a reproducer if it's useful.

mac80211 drivers are not affected, as mac80211 reports the disconnection from
the old AP before it tries the new one.

Not tested: ath6kl and wilc1000, which look affected from reading the code.

 net/wireless/sme.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/wireless/sme.c b/net/wireless/sme.c
index 7a6cbc2e0..50bbad20c 100644
--- a/net/wireless/sme.c
+++ b/net/wireless/sme.c
@@ -840,6 +840,8 @@ void __cfg80211_connect_result(struct net_device *dev,
 		wdev->connect_keys = NULL;
 		wdev->u.client.ssid_len = 0;
 		wdev->conn_owner_nlportid = 0;
+		/* a failed reassociation also ends the old connection */
+		wdev->connected = false;
 		cfg80211_connect_result_release_bsses(wdev, cr);
 		cfg80211_sme_free(wdev);
 		return;

base-commit: 82d24687e952478cfa364386f16db49a3e55ade9
