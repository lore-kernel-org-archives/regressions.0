Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798103497;
	b=nceDj3Wq66UA/AEU7Yem58VLqUcoSM+thPNWeKQHnmgqRHub0oh+z8HT9JLfKGvi47sg
	 4D5EQ1npsOTUQwxZavlpYVrcvsIDYvmL/mQA7M/VBnnMFc8k/dTruj87A8KuQk7vyhYwL
	 Nf/uCODqlDT63BS+Vj4j/g+323n2fZASAo1Q6HE0OydwhhnKlq9dNA8dnjHz/AVZXZwPD
	 aLSv8C7fJBkRfEYPArV19Xh5OduhvAPBgJ933ubq09xzLpFPsfnTcPwulTrqiIqymtnNu
	 SWBGesPAuvKgWRtm7qzJ6LMLe6DlR4Y0B+n4rMWN5ST9//KlBbY4D4f1NnNMpQKZzqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798103497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=G1P/Q6S+ZYbrUlJcegZ7osTPKX4G5TDTsZTqwz3hOQA=;
	b=b/FAErHZK7jSIF4PLCmF/o3IgvWwKwzoDAS+CnYX+ipmWoWwD0PlUCFZP4PII1v2N76m
	 Czdmou65VTekgp3l1bJs98ZcqX96GUylXzyOe62gHBhLhFcFhQ+VSJBb54fQJ6FUZvWp/
	 004ovclr5S9sQ/Ko7hY47GIeKugQC24N/4iF4Qbmc6rpHpwH4/T+c6wZgYuW2FMczFgek
	 lVm3z6MNW+IPmR7CMSVVUsFxqQ1dvvcbj2RKLzhZ2+WjsQbGQUqyL4+sgoY93jRnQkjPp
	 Zre5fD2K47FJVxwHRDFjELApuUIVyWUXyS33uFf7UXc76ayowPW9OqMTgjUqaPx2GSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="W7c+l/aA";
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A4EF606A31F
	for <regressions@lists.linux.dev>; Thu, 24 Dec 2026 09:11:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A4EF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W7c+l/aA
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b40f4d4b5dso1147375a91.1
        for <regressions@lists.linux.dev>; Thu, 24 Dec 2026 01:11:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798103496; x=1798708296; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=G1P/Q6S+ZYbrUlJcegZ7osTPKX4G5TDTsZTqwz3hOQA=;
        b=W7c+l/aAha/sWzJU5LV3UhE7Yyyo0X1DgeXy7uWuOooizie2bia5/ebE3faQgYrdy9
         4l+UMeFJIs/mIqtRvsipSOyImt5HI7zvrh56R+AtScj/dHoRe63MUku1jDFq7ylJ/F4u
         xiV6RoUOTPfBGTU1cfFZTt5L7SKePUWrKp0OWZZWe3wAQ0ZVaJPKyLklONfqlv7QX+bM
         aVik0N6OLJ3nTZBtOZdn4ACXL2Kfby9+8wceFMrX/DQsCcpKh6kthDAvlxj99SNAkDMK
         Td6uFxPf5VzfboQi2tV19avBx9qWdpupPptNzw2w4aNYlQ2RZhe+Ee375V4oVkkQbZdP
         7Nbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798103496; x=1798708296;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G1P/Q6S+ZYbrUlJcegZ7osTPKX4G5TDTsZTqwz3hOQA=;
        b=JxywLBTTuEu+nF93WrQIsCJFtOGSG9AAu89VYwAYpKpp8dNSmwq2xEO9urcp1WP3at
         61O776N0W8GbBbPeiRwBgl/EWKxKljg5WoSj2czr0asmUAtE3Jrwcj2zlYHzjxFRP0J3
         v+j+2/502Zr33pcaBi7FxRQI5gAEapj16g9MuYRbBCQgvuIUePvBwCGAKDUoULl91aL5
         gmTbU8b0dTfO0YCCDQJB9Bd6zbuBr9hbz/XUl9FU/zvxa8Bp0TZgsojOzySmrQQv6oCD
         vTgqs5h90W2crW0MpuPmWWCJQgLTuAfNIxRH3B78EItkd4K20EzV9ym44X0VEj0battP
         I01w==
X-Forwarded-Encrypted: i=1; AL+hErHKvHb779G5Xk9A4whBdZHPwd/f1FWUaJKIh7IiXGJ8z1dEaDsieYi3IpAr29gcH9BHmFQXm9x6D/nLcQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGnRe8FYQU3V3dJxXbK23CW0+wVMyRZ1OfLAkhjgikRsFBpApLS
	XDg6KC28TBC+n1Aa0e2uAixdbd4jvyGBo66Gwb9oCz1Hk7aKN4xM/gaT
X-Gm-Gg: AZFdTZdO/aKFcQcmH/WA3fZZuGKzvZcMkmDz62ol2/6QfLp5OtFT7VoWKcWuJDEQNLA
	bzXlp/S/9JGEjt7m+BC7TaFthbFR98VDuT6a/RDwGbpYCz0xRFCWtLxgG3wGuSdtnhy3KcbzXsk
	LvbYp80t3TybA/+o+u3buH0iIoLKFS2Ah4pPKyKa5tua/lLONvVkclmw+h8qtjZTQ1mp/7k+BYx
	ykYcD4JZlMaUbW1ghr0LBoumjqEOFwBG7jeZVGI8r33umjo5K4q3YiNyTXUQHuzPRUYJM1UM6Cl
	wic4AWOsEc2pC3sW4V9Wr1zJFV+qGaIydLgxxP8tAYDljPkpokIYjN22UIdOokiygNrWg1X90BA
	EbKsv6iit07moBxKfww8vwnJnGPUeKVJLAsQZLTyVuAUGjlDiJ1opifu+H09XVCykGN5C90ctng
	UgZs07KwekWzK7XsjhVszDp0uWfnte0tmiEIV6oiJYFVzhEM8TEwxWvAc546eHoCvmYgNq6GV6R
	gM+uddtGONJw/p+J7NWl2sy0zVg9PzG/SnY28QdQein7xKteyIeCYPY2cC1N7S0JzDFY96xUeaF
	W9FeUCNe4i2nn/qhf3qlO0UDniOKjgXU7y+xe+roQkLPFY4GizGLBCr/dohpDmBFF9Vw2ZlZY9O
	4Cq41pD/e3eCv
X-Received: by 2002:a17:90b:4b03:b0:3b9:ba40:2815 with SMTP id 98e67ed59e1d1-3bbbb7c6cfemr7264917a91.53.1798103496277;
        Thu, 24 Dec 2026 01:11:36 -0800 (PST)
Received: from archlinux ([2402:e280:3d52:6ed:433e:591b:123:597e])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b5c49esm27520912a91.16.2026.12.24.01.11.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 01:11:35 -0800 (PST)
From: Danish Khateeb <danishkhateeb03@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Pauli Virtanen <pav@iki.fi>,
	jabla3000@duck.com,
	linux-bluetooth@vger.kernel.org,
	regressions@lists.linux.dev,
	Danish Khateeb <danishkhateeb03@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] Bluetooth: hci_sync: Fix LE link drop when remote features are slow
Date: Thu, 24 Dec 2026 14:41:29 +0530
Message-ID: <20261224091129.416082-1-danishkhateeb03@gmail.com>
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

Since v6.19 the host waits for the answer to LE Read Remote Features and
drops auto-connected and incoming links if it takes more than 2 seconds.
Older kernels had no such limit.

Devices with a high peripheral latency can take longer, for example a
mouse while a second LE link is up. They end up in a loop of connecting
and being disconnected.

On timeout, treat the link as connected instead, as is already done when
encryption finishes first. The features are still stored when they
arrive.

Fixes: a106e50be74b ("Bluetooth: HCI: Add support for LL Extended Feature Set")
Reported-by: jabla3000@duck.com
Closes: https://lore.kernel.org/linux-bluetooth/C3390118-87EF-411C-9D13-C56A46A07815.1@smtp-inbound1.duck.com/
Link: https://github.com/bluez/bluez/issues/3068
Cc: stable@vger.kernel.org
Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
---

Notes:
    Tested in a VM with KASAN and lockdep, using BlueZ's emulated controller
    changed to answer late:
    - Auto-connect with ATT on top, answer after 2.5 s or never: the link was
      dropped after 2 s every time, now it stays up and ATT works. Same with
      LE Read All Remote Features.
    - a106e50be74b drops the link too, its parent doesn't.
    - "L2CAP LE Server - Success" in l2cap-tester with a 2.5 s answer failed
      8 out of 8 times, now it always passes.
    - mgmt-, l2cap-, smp- and 6lowpan-tester give the same results as before.
      Some iso-tester broadcast receiver tests time out now and then, with and
      without this patch.
    
    Not tested on real hardware. jabla, could you try it with your mouse?
    
    Not fixed here: after such a timeout the old request stays in
    hdev->req_skb until another command completes. A Disconnect sent before
    that still ends the link at once, but the host waits up to 2 s for it.
    
    An LLM was used to help with this patch.

 net/bluetooth/hci_sync.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index 1213df28abd8..f73631f705c3 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -8675,6 +8675,16 @@ static void le_read_features_complete(struct hci_dev *hdev, void *data, int err)
 
 	bt_dev_dbg(hdev, "err %d", err);
 
+	/* The link is up, only the answer is late */
+	if (err == -ETIMEDOUT) {
+		hci_dev_lock(hdev);
+		if (hci_conn_valid(hdev, conn) && conn->state == BT_CONFIG) {
+			conn->state = BT_CONNECTED;
+			hci_connect_cfm(conn, 0x00);
+		}
+		hci_dev_unlock(hdev);
+	}
+
 	hci_conn_drop(conn);
 	hci_conn_put(conn);
 }

base-commit: 19ccdec18fd37b0d8444f1eccf231f2e344450a2
-- 
2.98.0

