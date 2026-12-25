Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798201653;
	b=1YdsGveMTIlklXanTNCQNvvLTzA9EnN2iD21rsfBXRj4YStS4wIbh2F3BR5iaCoiwlZq
	 3ownkKcKjSelZBt1qLZVJSjZUOskrnH0TmvY2YYndSQ4QOygasx3h86ZgpECi4XU33Qcr
	 MnIQExZi2nT7WGXdpHwyUeO0KJIFHNTZqeOZJy4Tnc+le4HBLAa1ZonzyTky91LsIbMAN
	 BQPEVaNlAKBDdZ66yvBGvWyhktTHWyf0F1wOT3I6+zSINDwyNCrk2/8dIufXBUTrFWgIi
	 sNIX0jdF6eNoP6OCSjMrR2Dn70lGQJ8E9Fe6Mgb9VCMwM+4F3wvbQR8GwJ/QJgHfyvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798201653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yu3nJxn0WCd1ee25BdH8VDN6569X/UxUKMwFjxzvnWc=;
	b=1mbcSPuiMjDpBTglHWcovcsvRBFrdDc7gdDbbmj299LB3v1IglneZqLx3YQLfsawR+qe
	 jeaHJAu8gtH4jG+FgAEebHbwqAtM+J2lk+5K98VdQAyDSkRQBD+j8GEnI0kJXLlyq59g3
	 naSRgWBetRuln3mZXIGmHLaZI/Tk5tG5MulXW5VpCVAVOG3NtgvYpTXoreKxTgeEM7acj
	 eaNmIETZVtehjTnetjaPH4FI4+CA7MrHHA9SbOdCCj2qc8oylOqk45SgcL5Le9NLx8k5r
	 G/wvfaBre6CQjbbz2cDr7BSs+KanOT2CqIOQQLjAHH2ZKOI0p/WyBZNTNxOaFJ7YG1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=thinkoid.org;
	spf=none smtp.mailfrom=thinkoid.org;
	dkim=pass header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=XLAmxn+Z;
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF59F606A31F
	for <regressions@lists.linux.dev>; Fri, 25 Dec 2026 12:27:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF59F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=XLAmxn+Z
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-55eba406428so40043241cf.0
        for <regressions@lists.linux.dev>; Fri, 25 Dec 2026 04:27:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thinkoid-org.20260707.gappssmtp.com; s=20260707; t=1798201652; x=1798806452; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yu3nJxn0WCd1ee25BdH8VDN6569X/UxUKMwFjxzvnWc=;
        b=XLAmxn+Z7xPctd4V1k/hgNH7urfoKpW1OOEQndbRe/D7s2Yt2MGNoaPGWrWUWSGZwF
         3gUcKEfeF5tKjDMR0LvNS89l/n5G9UbmSwBmjhFr2qBDwQHtP1Y9WmYdWkeV24pSztyC
         iVJTrnXwZNiaXSaYoKPRucTwd3WlZ7gnhPIMFp1tamEhRE3GKf3P+6CghZokDCRBW9eh
         PquQCgzzOyBWfWMrYs+OI5oCCP8DkZwY/5VvVQH/v0G8Zl2h0WSZ/yiCWRBGyJ/f02+V
         5wzRwsBkyYAWtpa00mKPyzQpwxjmD3QY4CqDzZgvVd4z5JnHtynn8oAOMjCrmSVlXrC8
         cH1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798201652; x=1798806452;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yu3nJxn0WCd1ee25BdH8VDN6569X/UxUKMwFjxzvnWc=;
        b=ha1HHXc3x30fgx8CtqNHPvhb7LpJSNYFBcios61FNdw6iERmOOukeafVxAgREoZP5q
         YD/MlGYaph9xMOf/lAf5jp+w6gOaRMM/JrcMmev4dxY+3BigQUaqoD7p3hitnQ09kV4B
         S56F40XgdDgfrjT5fHlAe9xHEYz4e5yq262vwaOX1V8Y1y4ctF5o5td7D54VqndqLJEt
         D3/y+aIjGM+4h6EgzsoX5HSSSnCSMIDdZEWn93qErBxEIVK7hAi+H+mkQ2r9yfYnlyti
         G4bQyyYtGxbFJXxHw9xdUK8i2Oy+V1aHYlsnmfWhkaggdy/+Ei3TMrOoboGjXQBhA7VS
         Vsww==
X-Forwarded-Encrypted: i=1; AL+hErFx5Nnrkj4FiV2Oo90at14QOGpqMgo3+mD1X8SgQozJ06aQ3f+SNbQsZ1cvDmZmHyYXmGF2YcUfptYFWQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGlODOJC2s6zOy1ynH99dJI148hWFuIzn6IBk5WxoROcQrr9Wr0
	Yp0s66i/SDp6LXraa+Kh53PaTVPQqw8dMPiqyNIv5lT2yzOk8UIfXWyYZk8vhHZq2wY=
X-Gm-Gg: AZFdTZe2DJJcd2HLc5wFMQZKr/5AEeeXMN46cMppyZue25C7QS2s9Kfa2oJVOc2F75n
	5iD0zWklUSdGQArQH1G4uMVSdgwtS/rU+DC2hmalOX7u9Y3ZUmrEGqsOwLRaIpQpewiY2k4Ui5z
	5zm11goW6OsRCjPjmEdmuz4M0YEb1aURjFLZHXkvYSTprpWLUWBCDTQqPkqePhSuPbJCEzPS9mQ
	SP7NEGY77Q1L6WYXodKDvu856VWB2W1aBnHrRtmehFmcnn0PY5gNhPJ4bMNB0pBl0LwR3LMcwph
	eeUDymCVyrjH+5vf9WCtIXx9vrV8DOg3KoXBSW5XbBSJRNHtxrj9gm8P1V3PhqjUSZO42skHYaH
	9a0kdUV1oaPJ+x3XselDqWtX8YJuGvFFailIfxs7CWcU7/xbELHQ43uleLSmDP+TBzcXVY4y6f1
	zTGf1SQ77Yzb7u2R4yRJjCHm83QkAX6XAK0FlhQqkWVFDwsfzLFtEUUe69yyQsTNsJl+WAwT06q
	Dr2F+kfO/BdmTKYmxzho4f63Jn8xWxm757YZKGTGWp4zlFw+WPeWPJqqyHCZ7fH4PTckGsmvxWF
	YhoRZwUWYqzFUV3/RSpai6rbNF0=
X-Received: by 2002:ac8:5a47:0:b0:560:45f5:ff39 with SMTP id d75a77b69052e-5608f0b2bd2mr187382681cf.0.1798201651786;
        Fri, 25 Dec 2026 04:27:31 -0800 (PST)
Received: from armok ([2605:a601:9b7d:cc00::9])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246edc5bc8sm157588336d6.6.2026.12.25.04.27.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 04:27:31 -0800 (PST)
From: Liviu Nicoara <lnicoara@thinkoid.org>
To: Thorsten Leemhuis <regressions@leemhuis.info>,
	Burke Cates <burke.cates@gmail.com>,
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
Date: Fri, 25 Dec 2026 07:27:24 -0500
Message-ID: <20261225122724.9187-1-lnicoara@thinkoid.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <bbf88436-5996-483c-a2fe-4a8d94a962bb@leemhuis.info>
References: <bbf88436-5996-483c-a2fe-4a8d94a962bb@leemhuis.info>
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

On Fri, 25 Dec 2026, Thorsten Leemhuis wrote:
> Sadly this missed 7.4 final. Wondering how many people will be affected
> by this -- and if the answer is "likely quite a few or many" I wonder if
> we should we ask the stable team to pick this up rather sooner that later.
>
> Burke, Liviu, what do you think?

Yes, please -- it is well worth getting into 7.4.y stable sooner rather
than later.

Without it, an otherwise recoverable DisplayPort hotplug hiccup turns
into an immediate EL1 synchronous external abort and often leads to an
unlogged hard reset. That is supremely annoying when it happens in the
middle of work, and on X1E laptops running stock 7.4 external monitor
hotplug triggers it easily.

The fix is small, low-risk, and has been tested day in and day out on my
daily driver across normal use and 12+ organic -16 hits.

Best,
Liviu
