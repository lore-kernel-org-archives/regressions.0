Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798154946;
	b=vV1TFUOsbO1iktvPujIdT4p2I/2nht7Qg+7KLKrQQBkyG9QZ7EC0o4/xht9ePiiMVp0+
	 iXSSKwwldtgsgOqIn2WNILDLO2/jKc/OZMXLFqCVcSU3Mrz1ixlJFEV6EVAwNLMoeApzZ
	 FzmGtDOnBeCmodOIEaE0EaondyVJTLRZyEXPQpEWbZoH09zdJW9+doDMQAV5CLAt5mTqU
	 SOP+25qcZ5qv9RZuW+k8T26giBdgbGm+841rKCKbzxBOKtcU2Fjz/x6+TrXrgBTdFg/oY
	 e+oJ15K01AQM1faJo0IhX6DSCY0+taCQtgV5vI+w2satUMPT1ApoPPv3eUmu0a3ITWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798154946;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8Nu2zw222nlsJRHrgI+EZ94+fFzFmjERV7ObLbICEbc=;
	b=Kw7FHamndKmyp3YfhqPc98NB2+UEgP57ZOlZzI28LAXuJzcj0+oh3syeNKVyarPdZa7b
	 E8nAD4nF4kXa9pZgv9rA7sPrvkxrbJxu7GhgTB2aE0XD0Clh2dO/2vFCWgng2dwutLKiR
	 vfUm09gKtNzA/I013LNHdnT7ji5l0p7hZ3496J0uI8Q2aW2Vk9KemWM1te8kDh1CA+Rfc
	 1BDFLmA+aGKij9R7tRHb64AZKrGtuXlyvnj3XTO5H5RP7qYGAIo6jNHPldl/KoHDsYXqm
	 WwbJ6CbCMj7OKrQtwB1cIUfClDHJntTA5lq69gwAZrsiRphoYBtGD4t7kC32HlNvPGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=thinkoid.org;
	spf=none smtp.mailfrom=thinkoid.org;
	dkim=pass header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=OzKImvkR;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA578606A321
	for <regressions@lists.linux.dev>; Thu, 24 Dec 2026 23:29:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA578606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=OzKImvkR
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-94c71ef500aso249660885a.2
        for <regressions@lists.linux.dev>; Thu, 24 Dec 2026 15:29:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thinkoid-org.20260707.gappssmtp.com; s=20260707; t=1798154944; x=1798759744; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8Nu2zw222nlsJRHrgI+EZ94+fFzFmjERV7ObLbICEbc=;
        b=OzKImvkRMgi7zjKLdhaWvuqguXPgZsHskqoF8d4AV+G93LqzxcL09dBub7LuAraj8w
         wojyvO772I0nj2/rWPcAWLfpSA18/QtNEx5QR2Tm1ut064NOTBf2MbVKwWxwqB/3vDRH
         aWQGlM5ULw3ILWwgsHTQlou86fdJBrd38+f0RjZDP20zhtt4I8FSn17nlm1meWvjMsKr
         B/kdAwzXHKtLKm4XLK4X41sgACkq8hwO/JtFIIDZGUuTP+zbTvCv8O+jv/TW2Ugr5MYJ
         TdTuHU+ihm80omGQOi71F0UVJvXfl2DD7Kl5dRQtPOiJ/ZgSudPQwYtJWR1L+uzOat6T
         dKgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798154944; x=1798759744;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8Nu2zw222nlsJRHrgI+EZ94+fFzFmjERV7ObLbICEbc=;
        b=XOFLFJF81OhoY1K26TDc2RD+WoBEP/CiHXBiSIxcs2tDichudzB82sC863rsQDIfW/
         /m5NqHyVuXnyhvv8UrLRqV+ZquMh97emsi9XAljSsgFhjJe+igb8kCWDzt+paSJWQtqW
         KJpIP3KdZru8an/JMSzkPf0Bw+UvF7zzDhRkMr8iYOSttM09NgH8ElRKBcQWGPtx7i/W
         X0SALXh+WRoYurLbO+ZYOx0DR0+Ma+nuBev0hyX5y5ToivT0vbyPEUo41+wvzQs821xG
         iT1JMQA+7MjPwEH3Qs7ytlrJ32+xtyXUvlda5ZCPK1PeybV1WzmePhbfiWu8rVWlNjf6
         qwbw==
X-Forwarded-Encrypted: i=1; AL+hErFjyN4Hg0d5RipCRLupG4O1uWXc9gFtwpBt3QyafKd3fcYv9S6Yz2grQSg1SFfVyXxLd/jJqWSrxHHfmw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFDW6S2ozXjP6wydu/oj5d5zA6BiPDUEnuKEREvGfphYkiWuyEI
	N4tapKGtayPTBeSDFBvvHDh6R1aX6bG7rfKXwYmjelwgV2y2buSWN2qLzXsw0W+2Krw=
X-Gm-Gg: AZFdTZc4X+jTG4z620jE05TLJ9mtx2Hyb7Fab2Xz8od5i46AvnbOXjSvWmR6Z0s3L/i
	oc68hhnE+ovxzDQQRh7P1iHlwgscH/TVDJzCGmAzoMRSa/L0rICshAq09+qIEVkiDuZnZK1vDrl
	/sowMmGTI/VLPb3JSwTzxxhDfLBscu5AksN+pfviq/pfvQCRbY0ZJwXzNaH0PmSmi/GHjnjeyNC
	+3QcpVl6VxSUweALyxIhZNemUiCkTaDfKmdI1OlKcTbgWVeCSlI62B0P2X9mpIqkWMFfJ6D6W7W
	dE219+/ISMXiz+Ndy7UW2thTiTZn75DH82APc7fxvXgWzzc8SvYk94O9S2qgDw8lzIprQc5Rmwa
	5/vomm89cj5vC9wqmmZTM1iVTpMwDgYWy0+hf2nyntV3qlxEGCz6XbpC7h+tAXhYPdTX5J2KG2r
	pXLnaOo/zYv8Tb+ZPyONX5GrizV6POZGQ5EEuOMzbM0vaO/pM/kOTR0Yk00PUIpKwjBc9un26NM
	tVzidQeOKXj/cXK3OmWaffJ3erKzsl58AZZZdJ5JWzxWDtn8hAzSfytfTx5HPKFf+kOWTSbh3je
	jTav+JQb73zBQELCbf3WzwYXLlU=
X-Received: by 2002:a05:620a:44cd:b0:94e:c429:1f15 with SMTP id af79cd13be357-95629a30f96mr1834215485a.2.1798154944550;
        Thu, 24 Dec 2026 15:29:04 -0800 (PST)
Received: from armok ([2605:a601:9b7d:cc00::9])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dfafaadbsm1417784585a.30.2026.12.24.15.29.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 15:29:04 -0800 (PST)
From: Liviu Nicoara <lnicoara@thinkoid.org>
To: Burke Cates <burke.cates@gmail.com>,
	Thorsten Leemhuis <regressions@leemhuis.info>,
	Simona Vetter <simona@ffwll.ch>,
	David Airlie <airlied@gmail.com>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	robin.clark@oss.qualcomm.com,
	Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Xilin Wu <sophon@radxa.com>,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [PATCH] drm/msm/dp: skip the link teardown after a failed enable
Date: Thu, 24 Dec 2026 18:28:57 -0500
Message-ID: <20261224232857.5670-1-lnicoara@thinkoid.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <564c699b-394e-4111-b603-004be2e415e9@gmail.com>
References: <564c699b-394e-4111-b603-004be2e415e9@gmail.com>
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

On Fri, 4 Dec 2026 00:58:15 -0800, Burke Cates wrote:
> A Tested-by would help if you find the time.

Following up on my earlier status note: the organic
disp_cc_mdss_dptx1_link_clk -16 failure has now hit repeatedly on this
patched v7.4-rc5 kernel on Dell XPS 13 9345 (X1E80100) during external
DisplayPort hotplug stress testing (12+ occurrences across two builds:
7 times on 2026-12-24 during one hot-replug storm, and 5+ more times on
a later build). Every instance logged:

  disp_cc_mdss_dptx1_link_clk status stuck at 'off'
  Failed to enable clk 'ctrl_link': -16
  Unable to start link clocks. ret=-16
  Failed link training (rc=-16)
  DP display prepare failed, rc=-16

and survived post_disable cleanly with zero EL1 synchronous external
abort and zero reset.

Tested-by: Liviu Nicoara <lnicoara@thinkoid.org>

Best,
Liviu
