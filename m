Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798326387;
	b=s0eyPRGleArYXrhRHMxZdtNZhSFK1mfCPEU5aM8DXsMgBVnRzjtZPX+ZipmIMVOaar5l
	 RPyLCUQXyudD9vcGv5m5/hVNWV1kdJW15VizsxJ1TODURIUKPjMIO5T/kvZTKF8ORDaU3
	 1NuxqpYRGZfHfeRohzUxRI1Zgs/Wv57yoXIVHq8xGfhJ7uKdZ4Eo4XQA5wykh3QwSN0bp
	 LEDIP9cRabqdEW/1JX6n1AVypCzii4eUNWtu167P9q0H3wxCc6vHqZrIJk2BhgZHMbfn2
	 NmBvpe2RzRduzVsA+uY8DdlG6f9fkFl+pI9IxDnfhFznBd31uX6tEtlRrr8io2xHT7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798326387;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AEF5V3gpbL09rfM/uF494/hckBN0iuQtsstB3MnHTlA=;
	b=rxj+ZLTgyB2g8I9uMaBiHd3260soG6KuQrPEY4KZlWg8egi80zLyH7Y0NK7s7MaHmGbn
	 a/VCsghakdQAJRiyQEnFG9QIDc7LLrX4PzVj0y6Gu0XCyOMISnmzZTRmKveIFImf9b6sn
	 ExjIPlAoAWmQhwY1f/RGMUtBH85+xY3Q9RAQIXe97UnaVYdBVgMn4z5XJipVmdDx/5k+p
	 BrZ+9qc/uqBbBk7NGCY0XijjVWm5aYeewz91eV0HlqhDk+/ERoQ9D7RWgcKyVS/DI6n2J
	 VmXj97DrNPGHiburMUsGagSLG397qBi41hkysI2+vKm04h15g3vgutizxQwsP23rxpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=So0C1ohw;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F23E606A31F
	for <regressions@lists.linux.dev>; Sat, 26 Dec 2026 23:06:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F23E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=So0C1ohw
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5ffcf1681so5619058c88.1
        for <regressions@lists.linux.dev>; Sat, 26 Dec 2026 15:06:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798326386; x=1798931186; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AEF5V3gpbL09rfM/uF494/hckBN0iuQtsstB3MnHTlA=;
        b=So0C1ohwVFqOaiBb+4WeDferjUT7v3S8hbd+M4aSA7GbPrjSUj8xmREpnMD9So7xpU
         8hJbxrCWUU6Lz3yD4i1cj95aBOgyN+X5F/S9kYUtvGVgnW62M9sbfRHlqvKIMoAqr6vh
         7xJ8LcOAhiEs/SqTgxzcKqRV5r5ONaQG3vesVy6iJLo9Ww6CB4I8F1MiGv9DFRwfEKfx
         CBXMGYdRyAgDh067qtBRCz5tZlb6GOOL8Do09NjWX1FnWPW4Zlv0FNvHUSFw9X44ALE3
         FICvSsSYIwunTKCqIb1KdAYUXBXYI1cWRFYzO01tMGSnuGnA4V5ncVFcjLK9gbXFdFhp
         9s7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798326386; x=1798931186;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AEF5V3gpbL09rfM/uF494/hckBN0iuQtsstB3MnHTlA=;
        b=S8fokg1m01e+OhVBPYLvK71kWU45VuLDw3xsr4COv8wA8YLc9P+z4xL9HtrP+5yGjK
         3dDFY1BqY7TBgwMEKnMmnRjrFeBsW95egx9+l343PRcYU8nmOIkh3jQ77FIhXiGZ47y8
         MCPFq8DAmZyu9IZGF8XVD+88lNy8jmWKse/kctXNFfmceMvzT95uZHbJgdqMGw0mc3bh
         9TXIPn3m7eU42M7Kydh0/ScalXWtmjjTZLZNZ0rSmN5FrCDIrQGlR0SzUMWGnWzsefq2
         0h+cS6iU1Vdj/YWV45qirFid8jxUeoM2NlrMzaBKCtdpRu3Eeo20ZTz7YLHyxm6bFoo1
         dzQA==
X-Forwarded-Encrypted: i=1; AL+hErFFJHoHKlG4ACyC+OVTM1hGtQVEpI7By8CZdffx/5q6UBfW6r+eqVS+Bn4c5jQ2RYCojVCQRI9rICUJMQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHl4gqZoXJEm9fifhiIYoma0c+t8H44LZXKSN4x5mVLcKZNPWF8
	Ctzyfp93392yV4cmNZdSCyiY3wRVEe1UgCuq9YWTILiPOJpts/qHC4Dp
X-Gm-Gg: AZFdTZd5dNNKpYdbHVOturZgBlGrz9GO7Vm7pfWCbtElv/M+3443oJ6+iNmRtr6vIu+
	TyujNL8SR8sB5TgAks6oFQ8EDiFbcv3RB5RFUBY/36anSvLvjLfXuiaJlralEe1h9hB+90n0lL1
	RifbDEAnfSq57qXDj55e8ZteVSOJTzTpHUiMYLKW6sOeb0JNjRCovedXew5/yicWCWdxO1mt0mh
	f6upGxOJV4lZOuNdSo9YAi7rmLJeBt+3lEl8sso1Pyp6Nc8XZ+IWCaQssov5f4YEJBIBOARrGnU
	IMTaXPPI6FgVjcCLaSHwzuGztguzEWwzeEYjFffaZI07QQxD7UAks4c7IfTsEzkg96/6pHLDxup
	bzR6egNsWNLIIs+tTIBb8F/DQQVQTFc1AkViMUAcobYVwnZgPqNLNtcfKWCIC1z+gE085wFnFNg
	IIdsPoD98c9/nrFdkMg6TE27+/dEUYUfJ2e0ZcfuLC5EobVkQzaYmACl6sQyoF5gPYu4tDohwSq
	cMEfAaJaL4yctXpvSHLzxdAy8B2KpBTTRMcgyq2XQsXBUkQq8WUhYXo12XzmdSa2tOrgxHu5i3U
	wQ6Wle02NfJ9441Y1SSQiFPJ7aM8fK2/mGVS32LKL/8+KDIWlv2cRMPct3WOKYA44sg1qTO6MAG
	vH8mJPDkJ483PM9/zJhfDibGJASeDHBqQLVYTKQ==
X-Received: by 2002:a05:701a:cbc5:20b0:1b5:1005:682b with SMTP id a92af1059eb24-1c9b8375e1bmr13582788c88.7.1798326386152;
        Sat, 26 Dec 2026 15:06:26 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:9448:3a1:219d:d761])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm69495004c88.14.2026.12.26.15.06.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 15:06:25 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: linux-input@vger.kernel.org
Cc: Naor Livne <naorlivne@gmail.com>,
	lovekeshsolanki00@gmail.com,
	=?UTF-8?q?Istv=C3=A1n=20Bosznai?= <istvan@bosznai.hu>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Andrew Duggan <aduggan@synaptics.com>,
	Vincent Huang <vincent.huang@tw.synaptics.com>,
	regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/4] Input: synaptics-rmi4 - F01 doze and suspend fixes
Date: Sat, 26 Dec 2026 15:06:17 -0800
Message-ID: <20261226230621.1562985-1-dmitry.torokhov@gmail.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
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

This series fixes a missed-tap regression on ThinkPad T490 (LEN205b,
TM3471-010) over RMI4/SMBus where writing 0 back to the F01 doze
holdoff register overwrites firmware-internal holdoff state, along with
related F01 suspend, DT property parsing, and doze configuration issues
spotted while looking into it.

Patch 1 is the minimal fix intended for stable and for-linus. The
follow-up patches are intended for next: keeping cached ctrl0 unchanged
across suspend so SMBus/HID resume does not write sleep mode during
reset, fixing syna,doze-holdoff-ms scaling and u8 clamping in OF probe,
and leaving unmodified F01 doze defaults untouched instead of reading
and rewriting them.

Naor, if you have time, I would appreciate it if you could give the
full series a spin on your T490 as well.

Thanks.

Dmitry Torokhov (4):
  Input: synaptics-rmi4 - do not write zero doze_holdoff in F01 config
  Input: synaptics-rmi4 - keep F01 ctrl0 unchanged across suspend
  Input: synaptics-rmi4 - fix F01 DT doze_holdoff scaling and clamping
  Input: synaptics-rmi4 - only write configured F01 doze parameters

 drivers/input/rmi4/rmi_f01.c | 152 ++++++++++++-------------------------------
 1 file changed, 43 insertions(+), 109 deletions(-)

-- 
2.98.0.rc2.307.g244b56dba8-goog

