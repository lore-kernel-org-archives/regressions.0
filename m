Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796397873;
	b=WXCpftPfQzFei/Hr+0U58Nc4YzB0tClCQqRGSctPR4ieam95h/gNKzVR6GdFAMV8cX7J
	 QDujMi+q1gXZWd6QNR/X0YL9jPeZfp87/h4a8lTE0xW8JOgsVWwE9MS47kwYZn3Kdgfjc
	 xKRnBCxhBorDsiN3z5MU5wDqQGvlIht6iJ1HcTZHrErn7RFP7QKo0ew6tttexczLP8ARK
	 wixaPa3HTE1V3iSIJn1mN8em51q6kA7AmvycdtvQldyWCxn6NMF0cGo2YGvSPCgiMD281
	 ay0bnMMv9wJEOiGQniOxVOofPc3O0HiG72fpCLKJDqv029DrUGR1uqHL3T8kt1HgmQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397873;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=/MNFF7r0wvlC+wgJuqGkscnxqLcShKVuAEfP+5RNxJI=;
	b=opsIgu5QRK493Kc6AUlPqpwmlS51tanLhRGkQPqyX0Q5FfAWEm/5YFfpBOyBYURN/F/z
	 ymnd34zZwUBS1ZU0vf6SosFGkqwz3XKVB16MZOQ9ry+oytttG4VyaMI3XUFOFQDh9LYvT
	 r8ru5mZlN+aDsMBQ186cRm5wnOfaHvfwsb4DmxdyfCM6XCelUSq/QdRazspTAef1GvX42
	 vUB/CeCyO1twinASLOoJ1R9Tu39hD2cENtU8IpRNyviurfmhhqQ638M51LTq8ygLFU8hE
	 TGnb5r7Jw3MNYwNmHCj33QgsXc7A4PuyiHhiWMx0XrRtb4bl1B9AfwIF9rNXRzQZL8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dmdWF3Ia;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31A75606A322
	for <regressions@lists.linux.dev>; Fri,  4 Dec 2026 15:24:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31A75606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dmdWF3Ia
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo790150f8f.0
        for <regressions@lists.linux.dev>; Fri, 04 Dec 2026 07:24:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796397871; x=1797002671; darn=lists.linux.dev;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/MNFF7r0wvlC+wgJuqGkscnxqLcShKVuAEfP+5RNxJI=;
        b=dmdWF3IaIexrVaj5iWItFc54zBh6bV1eog9QnU3ng6n9zoSVE8HmFWieG3JW1F6NeL
         SweD1k1EV5bo6qkxvFcQxv7+6KNnYKUqVC68DY113qxzSGkrRauo8XhfckUQSfoMHnMW
         aAMZDVw4jPn9fVOkYOV103qiD4Cd3yQXFLN/keRe3Y7vh5akYmQaOJikxsAF55mFfNjk
         2bKufkloXN0jPisLkQgfr2bIQWF/jWri4oxLens9ctd2zRP2eNYtEJjYAROcK4JcWtTO
         5qoG/POtDMxtstO17wo9DdN1/sOUuIWyulVcgXLrdI3Z3k06pYDhwLHjZRediL8a/VfO
         aX6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796397871; x=1797002671;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=/MNFF7r0wvlC+wgJuqGkscnxqLcShKVuAEfP+5RNxJI=;
        b=raEzZ8MFMhyTw29Iy4QeNqo8suSR8dU7ihT9d9Rv0VJ8ydfKR5d3N7mDy+1RfOGEPG
         hElfhycklcopOlTbdo5JpxIvgThH1dhCRc72WbmXq4pMGcRImz4Tkm5lUIHB6NSZwwBG
         7rjKvBjDXw007KviubTNEpIqgnszDr0mtN1EEO2yG5wOVAMEN1S84R7VVSsQry20WKkr
         eIrZ0S/kR0JZqvnyDAsOahIRUk6r/dgVVQ/PlM1mSuGc6VQypYZK9rs2nOsBNfAFmf+h
         2r1AFYfRQkj6WrHW0H756losRLjKifsn65IemfVz1pObZMZJZVvA9ruOkYFswDIF5mg0
         wieg==
X-Forwarded-Encrypted: i=1; AL+hErEIEEC8+4amzVvCKxRsr+N46YtHpwn8i4jjn2tF0wZimTHxKHkKrQTAcrhUNZ39+3wWkTN5ACLWbT5mzA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGe3Hhs+tvV5I7x2AxxrZ4VZxZW8kY/GSlky/fhcu2Ipm46of/8
	IwFt8uDZRAvBtqVy2KnGz3+d2NoScLBYzotsqXd5laWbv7tflC4Zqke7
X-Gm-Gg: AZFdTZevSVqEId6i5Nem2jWeXhw4Knjr7j36HbZfXHwaUc04G/EGMsup0gY0tGDAbuz
	2XU1vtc8/EMKAqRtv4eBtCber7kQvQeknrYRLR8q2P52Bj8Jq1aRwORUFtykB3CpUfPjGUImVmL
	amqnsDconMJsjytanJe3npx8HaSiCDfdg6ixqMJxs7JKosiYg0q2ocY6Do8gZOIbN6Z6zEd7xro
	+eHV7NuWceaMEi38Fks/ZC1AYYxx5Glxu09A82V1IyFL9pe/uCqsSfYWAeFLbBz077kJEbHQauP
	SxHZtF3lMwnqoxu2jvfj5bL5gPubIuknr/j5qo/mLCKC1fvC1c3uG2q6w5lAiYo5eC0BEDckQOl
	i8BtSaqsfZf0IitIaUU55ntcYo/ud0Pag5yGQiMF5ImfKP5L/PM/2QmyTz94fut76VUpS421LtS
	5THU9NQjDlE4S60qaU4OgBLHhUACKJ9OtSe6hl3jJy0S7529nJ0ZLaZ64SUTRH2Xn27A41HQKAj
	hAlsmTi0RRzvKfj5wrzznlg8F3jG8gFD7ikyyFjdI4YuKxQFq4we9ajg1gQMFk2aFkbHYeXcrDe
	ALdNVqDrMNpCQRgSxfEtXscIWqEjTomHbiiQUfYbEVvJ25XT/f5rmlbOeiEOpcljkTC1UeYh1r1
	7uAjuqz9rHMUFG1LdLKl1UqNDLJlS
X-Received: by 2002:a05:6000:4510:b0:4a9:6c58:1799 with SMTP id ffacd0b85a97d-4cf498ba905mr8454578f8f.13.1796397870445;
        Fri, 04 Dec 2026 07:24:30 -0800 (PST)
Received: from ernest.hoecke-nb (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch. [83.173.201.248])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172e41d76sm5808420f8f.23.2026.12.04.07.24.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:24:29 -0800 (PST)
From: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
Date: Fri, 04 Dec 2026 16:24:19 +0100
Subject: [PATCH] Revert "drm: bridge: ti-sn65dsi83: Remove NO_HFP and
 NO_HBP mode flags for LVDS stability"
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-sn65dsi83-revert-v1-1-8c20f86fa254@toradex.com>
X-B4-Tracking: v=1; b=H4sIACLbEmsC/yWMSwqAMAwFryJZW2grfq8iLvykGhdVGhVBvLtRN
 w8G3swFjIGQoYouCHgQ0+IFTBxBP7V+REWDMFhtMyOj2GfpwFQkSu4YNqU73eYmtYUrHYi2BnR
 0fsm6+Zn3bsZ+eztw3w+tkD0pdAAAAA==
X-Change-ID: 20261202-sn65dsi83-revert-0b0a71528f9f
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Sudarshan Shetty <tessolveupstream@gmail.com>, 
 Andrej Picej <andrej.picej@norik.com>
Cc: Francesco Dolcini <francesco@dolcini.it>, 
 Marek Vasut <marex@nabladev.com>, 
 Alexander Stein <alexander.stein@ew.tq-group.com>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 regressions@lists.linux.dev, 
 Ernest Van Hoecke <ernest.vanhoecke@toradex.com>, stable@vger.kernel.org
X-Mailer: b4 0.16.0

From: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>

This reverts commit 4af021a97773 ("drm: bridge: ti-sn65dsi83: Remove
NO_HFP and NO_HBP mode flags for LVDS stability").

Since that commit, the DSI host sends HFP and HBP blanking packets (mode
flags 0x2e3 become 0x283). On a Toradex Verdin iMX8M Plus (LCDIF ->
samsung-dsim, 4 lanes, burst -> SN65DSI83 -> Riverdi RVT101HVLNWC00
1280x800 LVDS panel) this makes the image unstable. Andrej Picej sees
the same on a PHYTEC phyBOARD-Polis i.MX8MM with another panel [1].

Results on drm-misc-fixes (4d6d0a4639a3 ("gpio: tc358762: fix reset gpio
handling")):

  pixel clock  hfp/hsync/hbp  vfp/vsync/vbp  before  reverted
  71.1 MHz     36/24/64       8/8/24         broken  OK
  69.3 MHz     72/32/64       15/8/15        broken  OK

Pixel and DSI clocks are exact, with DSI at 6 x the pixel clock, as read
from the registers. For 71.1 MHz, the video PLL is preset to 1066.5 MHz.
Without that, clk-pll14xx picks a 4.55 GHz VCO, which adds occasional
glitches of its own. The SN65DSI83 reports no errors (0xe5 stays 0). A
longer HSYNC hides the problem. Dropping NO_HSA or zeroing HFP in
samsung-dsim does not fix it, and dropping BURST does not fix Andrej's
board [1].

The root cause is unknown. Andrej found that a faster DSI link works
with the commit applied [1]. Luca noted that the commit did not fix his
or the author's panel either [2]. Restore the previous mode flags until
then.

Fixes: 4af021a97773 ("drm: bridge: ti-sn65dsi83: Remove NO_HFP and NO_HBP mode flags for LVDS stability")
Closes: https://lore.kernel.org/all/3hfae2i2i2toxbo7hg2if6pztaswgnfj65xfm2c4ofljc6jhua@slaqoewn4mxq/
Reported-by: Andrej Picej <andrej.picej@norik.com>
Closes: https://lore.kernel.org/all/20261127124012.3664549-1-andrej.picej@norik.com/ [1]
Link: https://lore.kernel.org/all/DINH3J2SM26P.3KE6GE9VPB1OC@bootlin.com/ [2]
Cc: stable@vger.kernel.org # v7.3+
Signed-off-by: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
---
Luca asked for a revert with these details in the regression thread:
https://lore.kernel.org/all/DMTXMG427D7Z.MVUAQQE9B08W@bootlin.com/
---
 drivers/gpu/drm/bridge/ti-sn65dsi83.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/bridge/ti-sn65dsi83.c b/drivers/gpu/drm/bridge/ti-sn65dsi83.c
index eb5b249cc43c..e802d48c622a 100644
--- a/drivers/gpu/drm/bridge/ti-sn65dsi83.c
+++ b/drivers/gpu/drm/bridge/ti-sn65dsi83.c
@@ -974,6 +974,7 @@ static int sn65dsi83_host_attach(struct sn65dsi83 *ctx)
 	dsi->lanes = dsi_lanes;
 	dsi->format = MIPI_DSI_FMT_RGB888;
 	dsi->mode_flags = MIPI_DSI_MODE_VIDEO | MIPI_DSI_MODE_VIDEO_BURST |
+			  MIPI_DSI_MODE_VIDEO_NO_HFP | MIPI_DSI_MODE_VIDEO_NO_HBP |
 			  MIPI_DSI_MODE_VIDEO_NO_HSA | MIPI_DSI_MODE_NO_EOT_PACKET;
 
 	ret = devm_mipi_dsi_attach(dev, dsi);

---
base-commit: 4d6d0a4639a335df10598e6a4373299bc3f167c0
change-id: 20261202-sn65dsi83-revert-0b0a71528f9f

Best regards,
--  
Ernest Van Hoecke <ernest.vanhoecke@toradex.com>

