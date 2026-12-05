Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796481727;
	b=VoPDZmGhpJdpX1poDfrm9rwH4PHVmD3SFJeu48Bp/sIY6Q9rCUFtdLSOZLwVfsf8K2Ft
	 AdjFIcfuf0r16YfGk39wwQcSk5RK0a3yGR/8W4ecZvz4++T2cgphyLbdgGWB8EwH4CINq
	 Iu0MShWiFyHX2SBQFGTQ62JrqF6ytq4RnssVX7BanHF0yzBEGbCDxbXqP5/mU31QPOO6e
	 3hqP0hylPygUB5HWpOS9NM4qDUIWQjXJHO7e9ZrNxV9375zZ2J8NrLdrxRccFQKMnQ251
	 QNDbg3oa5vP0ukvhe9NFMVMr2LtiqkRKNQr2yKaUtOwne49mW6ImUb/oIaHAuHQHYCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796481727;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iWAX0Cw7ULx4ddpW0Wq5ynezdbhVyktgb14R2qSZHPA=;
	b=TOZ4r3YJnQTl+b0+M7Ak4CRzJWOsn4maHVJVV31VOfNNWfZeea4D4qmjZaDNHDyIN6hu
	 xbEbPSOIRghXoIddB5LJE5uba04wZWEOCRC5eS8J8GKv7EukeZasTuvuQg1aRC15nntf8
	 gaehVDTMBmBi78p+A4HfXaNXQHrMegv1pBBMYYYyPL02VGPABEuTYZla3eAxjJoYZBG0U
	 dvoYrxw9JxLGSTXP2BE6fd1LylnX80GLdvuUrqDth9aeHuQCJnvCP4dP0K9RW+kVE6h23
	 XDEa27UN8W8iz5PQSK8KSataPc86CiBX14ElwOZTnOoe9ikc/uIkhOZoROIZ51W0H3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=thinkoid.org;
	spf=none smtp.mailfrom=thinkoid.org;
	dkim=pass header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CABfSKM2;
	arc=none smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8607F606A322
	for <regressions@lists.linux.dev>; Sat,  5 Dec 2026 14:42:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8607F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CABfSKM2
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-9214032a2fdso17176786d6.0
        for <regressions@lists.linux.dev>; Sat, 05 Dec 2026 06:42:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thinkoid-org.20260707.gappssmtp.com; s=20260707; t=1796481725; x=1797086525; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iWAX0Cw7ULx4ddpW0Wq5ynezdbhVyktgb14R2qSZHPA=;
        b=CABfSKM2eFPAOakyAfZoI8SXD7YaSmmplKIQwyTblbdxAvCcEBKZjNUYU486tkgpPI
         tlxSdGZcK8UYJNvKFi6PSjJ6l7gwEBwsQuBcJ1UfD2UIBMGZeTh7ZegTN2qYrclGrYrE
         epNrfXLmvjlyklXbdI2a38LoG+rHhO2uhXMNiXXqEYIU5+q9utGz+OZazViXnrtfDMWg
         f4u1p1iZn4FMLazYLvSWz6EYRwp9rEdYb0HoHlwCIu/ruUOwYaojTRwVZkIcmRoVz6we
         7bt7u6KbxXM3436mWJ+DL2SqvS7ghKkqWh+gIL3s2OyR+4fWPsviXJCPwZ200OzTNty2
         o7DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796481725; x=1797086525;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iWAX0Cw7ULx4ddpW0Wq5ynezdbhVyktgb14R2qSZHPA=;
        b=zBoFWCdPvaDk2KIHHGxLYNO3oqmsOWxsySSkFfOg7MQ/4w/05GMdl0iYsEsByo1yow
         FlKAHmQpGkbbzUGnZA5tcHBTdOPaFSGARuw8ysST+qcoU4Tntn/Fu0HH37bzTIR88G4I
         86RbZXfmfgP6AWKilrHIS0sSsuvX11tOXSl2XmDekxhh4xwR1uVbM/pyPNk3olNUmBMD
         73FMT8CuuXA6sGh6f+gfLss/6CN93mKPiuMonf2HQrA/djPMAIK3/hVJlV0ld2D2hXL/
         TuIl2O//LuiQ8vQvyW3j+SEnVDLi6hQWL2nIfz+l9TnvB1POKOLOFPfQaFytGLoHsLKI
         BFaA==
X-Forwarded-Encrypted: i=1; AL+hErEsv37eZy5Pz5Hy9flOFXX07K+vSiE0pOX99iTEpUithABcy0bZwwe8K+09hY2twG5C1M/IdIj7opwdsg==@lists.linux.dev
X-Gm-Message-State: AB4q+uGwxiglVQfJHr+rdbBXaoiSeF6vwdT7HK4V9UTNvlT82eC8fYya
	vuy+RG2YxWElUakxANrpIFcswqQfR+mpZn1EpIWi2cbF2dm0EWhXxfu6410oOwyRMkU=
X-Gm-Gg: AZFdTZfVFXsqQMxF/cdXzS56/BZTWNgFTbGRQ6ybJ5Qk8TtTWtzZrDoWuBNgEgp9MwI
	ftwN0nIeoXwYaFRUrFPhB5dSlDN8FICZinGqMngicEVEwCGa/eHcBClYMSBEPSmYuTey9MowTYu
	sSVzEnxvKnea+jgG+BMxe64kVLySabS4Xm76ZrLw6QeCxBZ54NxdsLl6MSSrE+VZMD2sTi83FiY
	aMEB3gdRHy1qRRU7NHT4CsEGugFqEr7/rs1I6KgU4k4cbSjBwgVonQEBmXhQhLx2GjuoGCN7fTR
	xKOMV/kOjxKoQiinQ+xZhRb9MKhnO6j09zRyWgPUk88KbGCrYnw9l1TiMcKgGT0TJaUgaRdvlCG
	9pwQHgxOjOBPE3F8MhyOXa5UrqeeXqmjhmmY6JNduRhP1yTdAUiZaxz0TH0oITwdSg1axU92YEL
	xLpjNX6HlcDswnYPYnK2yfTExKg7PieI24tttsZpxPdvhAxBNjs/a+cWAB+o9Kb/JvkKfQtO9AS
	0yPe1YY2AJE5wY4xHTJOnlZ/n4O+5sVd9rJdOY/G6iO1HircqVUDxQ5A1yojlAq2XjWo2v6Ila8
	Apwyeg==
X-Received: by 2002:ad4:5c44:0:b0:921:39bc:92a0 with SMTP id 6a1803df08f44-921e23b9c15mr81552856d6.5.1796481725402;
        Sat, 05 Dec 2026 06:42:05 -0800 (PST)
Received: from armok ([2605:a601:9b7d:cc00::4])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e04e2de8sm47436766d6.3.2026.12.05.06.42.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 06:42:05 -0800 (PST)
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
Date: Sat,  5 Dec 2026 09:41:57 -0500
Message-ID: <20261205144157.25843-1-lnicoara@thinkoid.org>
X-Mailer: git-send-email 2.56.0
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

I am now carrying this 9-line patch on top of v7.4-rc5 on the Dell XPS
13 9345 (X1E80100) as my daily kernel. Normal boots, external DP
modesets, and hot-unplug/replug cycles work without regression, but the
organic disp_cc_mdss_dptx1_link_clk -16 failure is intermittent and has
not reproduced yet on the patched kernel, so the !power_on path has not
been exercised yet.

No Tested-by yet on the failure path, and please do not hold anything
waiting on me; I will follow up with a Tested-by once ctrl_link -16
hits organically and survives post_disable.

Thanks,
Liviu
