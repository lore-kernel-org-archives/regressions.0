Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798326389;
	b=V/t+P8MHXLmM5zvKM4H9EY4t3MImjqe7WgY/sUoJ9psAQ1qoeQyh9DW2cDatnbs7K74Z
	 wahcB14FH+hfVIoaqsQtf6LLblb3meUAThrxlaNPPsuaQK+vsVgYA/rNiwPToHPURgAwA
	 KOJin0D5yfUyhS0UVHUK8c1C7tq+VWC4RH6ln7PIm7/ZLCzmrdXxmipgjyyV8Q59sauGM
	 81UNeJd9n7wgixVglQz7NhNhR3EtpkiLKTyh5Ae7fMtN7+5Aabptyjw8s14jv315yPgjQ
	 wcEzSrGBCLDY2y2SwI9zCzj7KnMDkHGdNjJm9hk3tNoB0tYBdoMWnt2pPkXWAQVbK0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798326389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nEAQAYKE0/P8N/zcOlSCKunFAh5l0BQkLTONotEasgY=;
	b=VNOTQSEdY/iMl43DH8aKw1vxFlgu8EDcKwnJ1KDynlv7n1nsOAGReNyfWTG6QgwtT2PS
	 15J3Kua/ZqaNCd0euZoqV7KchKet6zyIp5EGhoC1YPXdY3BRn5Xg6RwZZIHvYGAY8KP2n
	 goD+4nMQMY+h/to+m/GUaXGL9I89uwf9OrPiHGKovsa6SHkwaQFDtOeasGtS8f6mE826/
	 ISdW7bnuSKUfjIubbqoq0rBqK6sT4OiLZtexCwZxmQW4hHlTtbQvHzgeXq/L7wdo5YSw0
	 ohEu31x40F6TvZB4aIkbaefyMs4az3snmNO3IMRNA9MwixNFIQQRcEVFH1mmUllJWqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="x1W9/cIX";
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A77DC606A32A
	for <regressions@lists.linux.dev>; Sat, 26 Dec 2026 23:06:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A77DC606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x1W9/cIX
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-387486ad5abso7849133eec.0
        for <regressions@lists.linux.dev>; Sat, 26 Dec 2026 15:06:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798326388; x=1798931188; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nEAQAYKE0/P8N/zcOlSCKunFAh5l0BQkLTONotEasgY=;
        b=x1W9/cIXgb1oDabthmzo8IZHr7TA+bUs39aJKk7G7WggmMcpRCacmyO44NhSZCNwGc
         Kuz7wtggeut9NYH2qBmekjevdMLIM3nupvvb8vgQq1K+aoEeo2tbkzlin3I3a4Ub5KAq
         sctwcg6HwfaUNgKe63mnH2TesrTEsDQQI+hySl0Ty+GQq2Wkq8IiEcDlQnwFtNjj03KT
         iuA2agfY0L27AF3Lup1OTTi0N5klWzsKUAu9MY/hqYIvw1jbIN3jOLsDO29aQfXXC31L
         N5PMxStdVFtEazfqm2LH7YZ2p75we/vSMG+iFGF2+ZofkG/bZPJjeDyAlZcg0VVoq/kY
         QkOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798326388; x=1798931188;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nEAQAYKE0/P8N/zcOlSCKunFAh5l0BQkLTONotEasgY=;
        b=a6+CfHIoRLUCQOVNNFOLvEAxs7Pmc6ACUiWOCbpn8NbWmhdTaaltcBU5bzdwhAku3g
         r1a0guGtT8sqwHKZOFHQ9coff9vgtDGODch4yYkypnSJcIANQseOA54LWjVJHWQ86bvd
         n89Cfg8L4qE4H+XVV/Ba7YGs5rcwRbe6sLorVR6q47Ji+T+BdTsF8X2nycDi5Sy/wDt4
         iQLzypwM93Lb9qMP9aRJ+dfhFXiK0na2QeRFHyBYT5NwzozbClF87DjSO62Y5gg1xCqd
         8va2JlR+n6LCXjJqU0D2OBW/+79BuMhSlHunjYDkfUt8Cc2Z0SUlK7GgJObQKCX8UuDS
         1qOg==
X-Forwarded-Encrypted: i=1; AL+hErF23VJxUMbW9RR3P3VU6Ca9cSn5tsLUFmaRVShVFroGfUBE4Onze/hpvYq/xjib/5Qf/IeDwlLz8XwWxQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uF1J+C0avwS2XA0ajsdEAbpAJcxgSw5+s7wQzEQHScCceX7HlhC
	17IOb8EvLRKtBhoudDbmr5mxXmUFdGc1Q9yS2oZ3D5eXcgbOQqJyZnWR
X-Gm-Gg: AZFdTZdgUlnrgQ8vqgNWRUx6+3nKdyhgufK8GXBMcb3GF5WRUr9DdRLrgwas29nwOW6
	dXTcBnI1md5WsXX2aLAo/h+ZIzT8WwPz2Z7pdDEbYVz/N5YiOxHUDv+KY2x1eG2etq6MRrjtyx8
	y0JfPjmEg6ssf8FmdZLNfakHGrS/7YQCE7PkLlwnfU3A/xr0FVo4cRstwJRmYRBxWVOouk5BhKM
	EOCJ4RleuzShlpVN1+Il18hVKECQgxP/kEjkiekivOcHQ5QmeQFF/wmqXlUays562vvgYKSkqvv
	rnnZsLICSCXpU2+JspPXht50CWwLQEtvyfFUOeacxDs1KnfMWrcCNQ3bPYRQUXAWiCV/M4n5qbH
	4mhcPVjFjdAcy0XJkJqoHshQqs7GdCVnIffSNpM6e3Lb0vFaZXf8wA/KZ8Be6h+EjKxC5pQ6x+i
	qNXBUr+tR8sZsnsjcPLUe2h+erFr7phGItZ6QdTmiJqCBD6PGXLZ8c3Qf5jGbEzn0g48qzBUE1c
	VSbK9DYTDu0rAGxOLFyhXONoBd/Npspf9FLNDwRXtbBebu/iS36661Prfk7FT9NpOYxjuNpy4Tv
	PNLlkateFUlvbaBj1idmrYaZOxsz4LD8GU0GesqNHf2QdZ5H2Gq56A1BdIj4vNyPKgG2ScCfKvO
	x+uj6XDtTX1vouPv0klz2gB6KWy92wM8njY4ekQ==
X-Received: by 2002:a05:701a:cc58:10b0:1b5:6e71:3f0b with SMTP id a92af1059eb24-1c9b8f0d488mr14039193c88.18.1798326387659;
        Sat, 26 Dec 2026 15:06:27 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:9448:3a1:219d:d761])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm69495004c88.14.2026.12.26.15.06.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 15:06:26 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: linux-input@vger.kernel.org
Cc: Naor Livne <naorlivne@gmail.com>,
	lovekeshsolanki00@gmail.com,
	=?UTF-8?q?Istv=C3=A1n=20Bosznai?= <istvan@bosznai.hu>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Andrew Duggan <aduggan@synaptics.com>,
	Vincent Huang <vincent.huang@tw.synaptics.com>,
	regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/4] Input: synaptics-rmi4 - do not write zero doze_holdoff in F01 config
Date: Sat, 26 Dec 2026 15:06:18 -0800
Message-ID: <20261226230621.1562985-2-dmitry.torokhov@gmail.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261226230621.1562985-1-dmitry.torokhov@gmail.com>
References: <20261226230621.1562985-1-dmitry.torokhov@gmail.com>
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

On ThinkPad T490 (LEN205b, TM3471-010) over RMI4/SMBus, short taps are
missed because rmi_f01_config() writes 0 to the doze holdoff register.
When platform data does not override doze_holdoff, rmi_f01_probe() reads
the register, which returns 0, and rmi_f01_config() later writes 0 back
to the hardware, overwriting firmware-internal holdoff state.

Skip writing the doze holdoff register in rmi_f01_config() when the
configured value is 0.

Fixes: 2b6a321da9a2 ("Input: synaptics-rmi4 - add support for Synaptics RMI4 devices")
Reported-by: Naor Livne <naorlivne@gmail.com>
Closes: https://lore.kernel.org/r/CA+zHp_bnBpWbnU3nhFQYvubbAG58XDy+sfUP3DLJpJEYGcjxwQ@mail.gmail.com
Tested-by: Naor Livne <naorlivne@gmail.com>
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/input/rmi4/rmi_f01.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/input/rmi4/rmi_f01.c b/drivers/input/rmi4/rmi_f01.c
index 7d7ed463f74e..8871f85437c4 100644
--- a/drivers/input/rmi4/rmi_f01.c
+++ b/drivers/input/rmi4/rmi_f01.c
@@ -615,7 +615,8 @@ static int rmi_f01_config(struct rmi_function *fn)
 		}
 	}
 
-	if (f01->properties.has_adjustable_doze_holdoff) {
+	if (f01->properties.has_adjustable_doze_holdoff &&
+	    f01->device_control.doze_holdoff) {
 		error = rmi_write(fn->rmi_dev, f01->doze_holdoff_addr,
 				  f01->device_control.doze_holdoff);
 		if (error) {
-- 
2.98.0.rc2.307.g244b56dba8-goog

