Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797894653;
	b=KrNvgNOB1g51Nw8V+TtZOQ4Y7vXb0rcyKUL4PjpVpTiDx2wE+TDkgbDFeKdZES2CYRye
	 p92rvRwSZ4YOSjVCbTBMT44T71lvT5/30C8SDWrKSnAoMjTaQOUX9HBgW5IpqcSYiFIVu
	 CsiAIGOVo683S7rdaQoV2OZgML7DabmukilFI+zzr9I1Ak7yahYOd0TED21oVgpArOMon
	 C9FfDWlkLkoT+Xr3VgjwaIkb00KvXB/+gOLYqCt49KwTdamo8GFo8x1gcBm2Oc+ZkjkQZ
	 QmOs/AZkEtSPLI/bZZphoCj0GwSlj2jGDHE65Zi+EZaUnfywSHER7JIvb2mzwP+Vwrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797894653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Cc:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Q6x8Gm1x8HEzYHPUyPAmhzN8hA8xMiywK6ZimX4paP4=;
	b=n/PYQNvh/btEsWhxXRtYpDiA6rVVFx281TVPlDUEXu3kbzXtGd/ibpZJf7R8MBgKAwID
	 W7NHtoRUorc5SJKo2iW4GhN/KVmsIGW3Kw4f08RZbu2TpRsIaDg9CNnCqs/Qp2a02cwV5
	 REcVhJTtOatCklo0QNIYCUeAEL9WLoL4TMSgJ91lUNsHOM9+GuZsE99xagZJRwTTgQEhC
	 daRBlZJBHQN0HYtuqLQPI+1doUCPIqm/SRAEaz/hubI1ama2lH8/Pxcg4Za4jAQVQ4N/r
	 rqquq3+FFqY35Byahbp2qp7AOIGOPWuRYfGvGVY9U6MrlCfYWjR2dPycxfOLiJk9aug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T7waRo3E;
	arc=none smtp.remote-ip=209.85.208.177
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E42A606A336
	for <regressions@lists.linux.dev>; Mon, 21 Dec 2026 23:10:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E42A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T7waRo3E
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3bec6810a57so2634161fa.0
        for <regressions@lists.linux.dev>; Mon, 21 Dec 2026 15:10:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797894651; x=1798499451; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :cc:subject:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q6x8Gm1x8HEzYHPUyPAmhzN8hA8xMiywK6ZimX4paP4=;
        b=T7waRo3EYudM24NsbEh1EPsp0Y9om3/jxP8sPM0LHgOd2XddSHP8/Esf52VHJO61eY
         okSSrra7WIcMy18SqphjSGkoalHpf8pab7MYpLxuh/9F2I43I2uI1dkdhQSE1BL8DDCn
         8E8BueBFc8Uu1Xzq7PD7+cKSrWdCM2asJ/J4h3S0ukTYnFMPw9EdO8QFuAcIFHPTVHaS
         bPEulsA3ZQKG50HlXkneCbApdLkzH7DkYIZvbYq0ysk4Kt2GpF2ghplU0OaMD3GPdR0J
         cT+vSz4ZjgDZfAIDh/3U3yUU/24qX+Yyf2OO3yJ3N2mT+hOSoX9FSV7krmaHqSOTA1Nb
         Q8Wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797894651; x=1798499451;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :cc:subject:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Q6x8Gm1x8HEzYHPUyPAmhzN8hA8xMiywK6ZimX4paP4=;
        b=ocL0KWUhiUM2otP4wkCKLY96ocBlI0lgMY6lFFR20QoG8RP8RQfohGp3PFsEVs551Z
         kJaMmGzE/m3LmPlzbAvBYVcRbzpfVIuma1T5O5d4UxCpvjcP1F8aDHWqstjSfqG3Xbgn
         mcIqgTdPC/VyWxvDir4+KUfHzVTRo+X2G7QRgCu4JSkcfe/oRx432YD26BmkSMK/hiwG
         g2t5aZqLDrOq/jKLOuOi70WWFhvSgPfEr+kavuytvlvByBRoCs0H1oH6W0+7aJXFwHnf
         RZm6xefLOnMVSb6myeYIfyB466vduAR6q6Pd+DpFcebp19RrIzTI7Mi7ztpTJ2cJHkaA
         ukSA==
X-Forwarded-Encrypted: i=1; AL+hErFa+kX4htL9x++DIJak7BQ5GAtBHGIalLwF3fvlzc3q+diziuALEDG4o1zPKysfYIbCw6hDLXstH3zHKg==@lists.linux.dev
X-Gm-Message-State: AB4q+uFIqzWCDKpR7or6D1NorQL9whCYcJAfPVlJkETQSmHtSR065JIU
	gOQZWhEsXGU8sm81FMm8UwlH92hPPiHycgOYIkkeOBSs26qHiZr5JQli
X-Gm-Gg: AZFdTZcsQpvlyM19NcfTnPQXiba3ikgQkWMMEXdZdcJKA/5xZTZ/xwfBTdf8uw2JDIz
	kJ4ynKwjnGXrtxoq0tPAc5TXuENZ6vWFIeyLuo0q6hWZ/Mf6IHMLff5BxwJuyi7nZ1oTXBGuAbW
	sJ1HTLp/2RBjpvw1FsnnmrrQ2HNGXu+5QohotgZLjng6F5gaC2ZH17gFZpSo9CMhRxxz+j8tYuy
	fmX1uDH6LUPHxbqV75A/KjAmuB39lt/fHt+HO/uhxiELkudqTZjSQi+m9LjBAY6CNqGqYTVBgyw
	N29XJSF7HJ+YL+VWyahl0CxtSmo4KBZNsEzm3ifMYF5fF8Y5hHdPm7eeo7rBXam8KaG2YIc6Xot
	VxdJ63dEMLv4trBEnyolSfdrgzQJz/cG/mb5J+gX4LuUTM42P6cKy/D2oEuiOEgJJeYJZVaIS8/
	cXw8Yn+pREufI4T99C4gYxBsZ2wzvSfEOm2uE7bQttfEK/LTTodR5dQFq4JomwWDErCHEOxE2db
	v09/qKrslE7gqPcAqauoYzB1HejhwiSm9dALcbIhCLaVxD3/vMUsvdLJlOLOdrkLq3+M4okXaaL
	l/HqmaNwYa0DPQf2//HmBYDsl8nckSj6Yb2O3dbdlVB4jQLuMK6zqn2pZsngl4JfUTZeaOddanF
	ogR5dkQ==
X-Received: by 2002:a05:651c:a110:20b0:3a9:db75:823b with SMTP id 38308e7fff4ca-3c253f37c68mr348901fa.17.1797894650935;
        Mon, 21 Dec 2026 15:10:50 -0800 (PST)
Received: from [127.0.1.1] (177-35-53-37.pool.ukrtel.net. [37.53.35.177])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be48b258bcsm20547371fa.2.2026.12.21.15.10.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 15:10:50 -0800 (PST)
From: Oleksii Voronov <alex0plays007@gmail.com>
To: rafael@kernel.org
Subject: [PATCH] PM: sleep: Fix deadlock on devices added after dpm_prepare()
Cc: lenb@kernel.org, pavel@kernel.org, gregkh@linuxfoundation.org, dakr@kernel.org, johan@kernel.org, xujiakai24@mails.ucas.ac.cn, sashal@kernel.org, mdawid@gmail.com, flo@geekplace.eu, matthew.leach@collabora.com, linux-pm@vger.kernel.org, driver-core@lists.linux.dev, regressions@lists.linux.dev, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Date: Tue, 22 Dec 2026 01:10:22 +0200
Message-ID: <179789462207.15228.13611865095687990943@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Hibernation hangs hard if a USB device is connected while the image
memory is being preallocated. The last messages on the console are:

  PM: hibernation: Preallocating image memory
  usb 1-2: new full-speed USB device number 5 using xhci_hcd
  usb 1-2: PM: parent usb1 should not be sleeping
  PM: hibernation: Allocated 4799091 pages for snapshot
  Freezing remaining freezable tasks completed (elapsed 0.001 seconds)
  printk: Suspending console(s) (use no_console_suspend to debug)

Nothing is reported afterwards, because the hung task detector is
disabled during hibernation.

Commit 3855941f1e40 ("PM: sleep: Use complete() in
device_pm_sleep_init()") made the initial state of power.completion
satisfy only one waiter, on the grounds that dpm_clear_async_state()
reinitializes it before every transition. This is not the case for
devices added after dpm_prepare(). They are put on dpm_list, while the
suspend phases only walk the lists of devices that have been prepared, so
their completion is neither reinitialized nor completed. The parent waits
for all of its children in each phase: it consumes the only token in
dpm_suspend() and then blocks forever in dpm_suspend_late().

This used to be hard to hit, but since commit 783c81098445 ("PM:
hibernate: call preallocate_image() after freeze prepare") and commit
41112a787f91 ("PM: hibernate: Freeze kernel threads after image
preallocation") the image memory is preallocated after dpm_prepare() and
with kernel threads still running. That takes about 3 seconds on the
affected machine, during which the USB hub workqueue can add devices.

Call complete_all() from device_pm_add(), so that nobody blocks on a
device which is not handled by the transition in progress. The next
transition reinitializes the completion as usual. Unlike
device_pm_sleep_init(), device_pm_add() acquires a mutex, so it is never
called from atomic context, and the issue addressed by commit
3855941f1e40 does not come back.

The root cause analysis, the fix and this changelog were produced with
the help of an AI assistant (Claude Code). The reproduction and the
testing were done by hand on real hardware.

Fixes: 3855941f1e40 ("PM: sleep: Use complete() in device_pm_sleep_init()")
Link: https://lore.kernel.org/all/20260829094750.574649-1-mdawid@gmail.com/
Cc: stable@vger.kernel.org # 6.18+
Signed-off-by: Oleksii Voronov <alex0plays007@gmail.com>
---
How to reproduce: write "test_resume" to /sys/power/disk, start hibernation
and replug any USB device while "Preallocating image memory" is the last
message (visible with netconsole). Test results, counting only the attempts
in which the device was disconnected and connected again in that window:

  v7.4                                                  1 of 1 hung
  v7.3.9 (1 vanilla, 4 with the CachyOS patches)        5 of 5 hung
  v7.4 + this patch                                     0 of 6 hung
  v7.3.9 (distribution build), /sys/power/pm_async = 0  0 of 3 hung
  v7.3.9, 41112a787f91 and 783c81098445 reverted        0 of 9 hung
  v6.18.68 (distribution build)                         0 of 6 hung

Two of the v7.3.9 hangs were not provoked: a USB UPS (0665:5161) dropped off
the bus and came back by itself while the machine was hibernating.

I could not get a stack trace of the blocked task, so the place where it
blocks is derived from the code and from the effect of the patch.

The link above is a report of the same commit breaking s2idle on 6.12.y. It
was reverted from 6.12.y and older, but 6.18 and newer still have it.

 drivers/base/power/main.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/base/power/main.c b/drivers/base/power/main.c
index 88a31e09e..5d6ce0d0f 100644
--- a/drivers/base/power/main.c
+++ b/drivers/base/power/main.c
@@ -153,6 +153,11 @@ void device_pm_add(struct device *dev)
 	pr_debug("Adding info for %s:%s\n",
 		 dev->bus ? dev->bus->name : "No Bus", dev_name(dev));
 	device_pm_check_callbacks(dev);
+	/*
+	 * A device added after dpm_prepare() is not handled by the transition
+	 * in progress, but its parent may still wait for it in every phase.
+	 */
+	complete_all(&dev->power.completion);
 	mutex_lock(&dpm_list_mtx);
 	if (dev->parent && dev->parent->power.is_prepared)
 		dev_warn(dev, "parent %s should not be sleeping\n",

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.56.1

