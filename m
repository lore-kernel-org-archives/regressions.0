Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798387727;
	b=hJgy/iYsf3Yiph/qnonCbAVAbYaliRGhc3MIYWYzqInGVJGBTlTi+gQ+44Js1efhyPbA
	 sQVqdlHZQpIAtrqmsoshoTqsUK0qTZh7UrXhUwZmwuy59jUuYMmkabHwWM8WUw9KX9U0m
	 yMedUVCJFMK00+sZG7IIjdAefFT/xtVF+3xu++6rp+yMpHNoKRvTnjCFkvTIVTMdVEAuH
	 BlSroX1pXbKcN84V1PSads3KXVFWK069OGiLL5GLHQMnB/DUbaKcNTUU3B9oWP/YqEZo+
	 srZSt8mZTPSeLi70WM+Wo1V2ixcLMl/SOkHP8UfOcW2El/8ASg45N2hCxu/VURF8ZBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798387727;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uNuXnCXgYcZB8XMj4rZzbXqbcJnHFdUeD6h5wE67x+E=;
	b=3ziyOaPQOml1VemN69M9J0wjHYHzZHC6i8cSnhv9nWcMrBsmA17La9BFiOBVuZpiynfJ
	 Xl5RXqBwQk9LaeYzyXyl3g/uEtuXEkhc7kFEz1ebMg1ivCOpgDcb1KijI3SDBqiRdKpPM
	 nVcmLBAhpGxxfnaxoqXgIN6031lnqLGKPvj2zAJYop8atyie1bX8fSsOcuA4mKS9cGXjW
	 mCTKEo6ihGS6bB01hGi7tN8voU+tXjok8GZQ/S49HkjLnQ2fgGcqEW5as5zGnBcjxEWSo
	 2RNUtwFls7nKXF69/nuEDSvt1an7hFuCoBMAHGVufFPTRgQI5be58HzjlZrEwNUZ12A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DH3wgM9d;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53837606A31A
	for <regressions@lists.linux.dev>; Sun, 27 Dec 2026 16:08:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53837606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DH3wgM9d
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-5607935b21cso62616931cf.1
        for <regressions@lists.linux.dev>; Sun, 27 Dec 2026 08:08:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798387726; x=1798992526; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uNuXnCXgYcZB8XMj4rZzbXqbcJnHFdUeD6h5wE67x+E=;
        b=DH3wgM9dOfrkpS0GFMoAACotu0Ybv9m5LYB52dtMFo9I4260EtPYiYhAiA7f1gf9Jm
         posGQPoM2hV7ayHnsBfi6jLMyRoM61whqDzfz1b+u5WPHMm6fnNcTkBCdZUTCRu2L1MB
         5uQi20G4TRsq+C2LCPrhXGT6DtFeJeIUN8bMSr2UQzupuSOlfwLwGLDovwzauXgtHvae
         kFmzgW9BOzvgsNP6VwT8HKKz0FElU5P2PPW7SmrKFvRFR74rjebxa7jsipWcZWpMkXVS
         HIi1Gs3LRLsyZOcvdiuBXLedKgEsZmTgyVoC45+lHREPofUK5Gf5UXXfD0mj+foC0CE7
         Z0Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798387726; x=1798992526;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uNuXnCXgYcZB8XMj4rZzbXqbcJnHFdUeD6h5wE67x+E=;
        b=dyBe13wYxdPNeaUn1yyCX9k1hw+4pp/AS027I1C768wyatUIiIISWjkLECZ7dHW/9m
         jE9PdWV0d25Dnwsf4W3f0GAobOFggd40fknR9XD6CW3ecKHzZJyYC0oP0/5gOn8zCjB8
         OA82A7oLnmN7G8DH7rKFs6GwsNWrxWe5soolOX+lITpOw9WAuNqSBt6edA+SBB+Zcamy
         NlLzHc5OnYWv83fsbvIiDMkFFOusbFjX+bLSgt+tetT2ghek4aRpRzCMeMkFUzaA07lX
         hZrOmos6S4913P+iB52qKHbQjR/ylO0pZ5f6q5S7oh8SeApR2fy1GKWG2wrcU2XzXr6u
         capg==
X-Forwarded-Encrypted: i=1; AL+hErG5h02A0JY2w6Xr3j9xHrROF6BUUFH+FD1NYfQkcjLefuFTp8HheILE9EdQJ6sR34R2AJRDIZZkyUrSrw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHOyJDB+czUzz0jrBsv4FIWBYD9e2NXRf7j/88yNqb+xSjNMeiF
	6+5BwAgk9px/hxzHe1UQjv+r4lgTIh7aVyOXZ9CCV/Rw4AAZnBCY/Js=
X-Gm-Gg: AZFdTZdJupDnuH3KJvBwxW0n/XsAcLP1xOOX0rLd5hhxPwYAdtcGtxFG8v4ZIAXB/mf
	ggD9gF9VygLbRsQKbi3sW139jGhosMofpD6wOVK90CPmc1HTGk1L6P8M/aLjvzswNIAH9MyPJtD
	Vtkr/uZ/jE/f2M3aiMMR1/7+6BWIKyq5nOfYRcPxR8Wk0B8NvcG4Gx+4U0V5qwY+uejKfnrm3Qx
	VBKrHYRod0ix7JncMHCYir5/VJEPSxWtcOuw/Xgh7/u7xLGXxWEWc/PBvaGhSbIIagHOxqY23Vz
	JsR5jK4V2aPTs0SRpuTAFVGtMLqfpxrGryLcR1l8yNpb4tRelBP2vWerx6+tvYeA+2P956aU4CJ
	7xaM1xCawL48+Ei0swKi3MkB7bK/8S1RL/v3gubA8D6ESpuHiUuKxJ5R3l30K+P9QsJ5F20s7DB
	LI/AIhsPVR3muyx32UjtJYlxrPb+GNDrQq61Rs+xiJfp4o6iSLO9URwOaivxwv9nEALZtwpEsKc
	i/W+BnEYJ1woiG882VBXtG4yrsOo1ONbkZ8yGmbhTvA56xt8e2ru4f7VqdYKz8RtNboRQbfFOlq
	vne2VOEATxtBn6DcQWstjV+Mq2Mb/YMIvWn3Wwezt5zXB/It2WTbAouomFdrerAqdbaJ/ai0e7r
	tyQs=
X-Received: by 2002:a05:622a:2b4b:b0:560:86b6:9794 with SMTP id d75a77b69052e-5608f4a1b1dmr291568851cf.62.1798387726118;
        Sun, 27 Dec 2026 08:08:46 -0800 (PST)
Received: from earl.lan ([2601:46:900:b332:36fd:66bd:67fb:f1d3])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5621f45ad18sm69138041cf.1.2026.12.27.08.08.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 08:08:45 -0800 (PST)
From: Burke Cates <burke.cates@gmail.com>
To: regressions@leemhuis.info
Cc: Liviu Nicoara <lnicoara@thinkoid.org>,
	Simona Vetter <simona@ffwll.ch>,
	David Airlie <airlied@gmail.com>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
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
Date: Sun, 27 Dec 2026 11:08:40 -0500
Message-ID: <20261227160840.260172-1-burke.cates@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <bbf88436-5996-483c-a2fe-4a8d94a962bb@leemhuis.info>
References: <564c699b-394e-4111-b603-004be2e415e9@gmail.com> <20261224232857.5670-1-lnicoara@thinkoid.org> <bbf88436-5996-483c-a2fe-4a8d94a962bb@leemhuis.info>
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

On 12/25/26 10:19, Thorsten Leemhuis wrote:
> Sadly this missed 7.4 final. Wondering how many people will be affected
> by this -- and if the answer is "likely quite a few or many" I wonder if
> we should we ask the stable team to pick this up rather sooner that later.
> 
> Burke, Liviu, what do you think?

Yes, please. It's in mainline as 190629f1cdcd and fixes 1bda647ce61b,
which first shipped in v7.4, so only 7.4.y needs it. It cherry-picks
cleanly onto v7.4.

It hits any msm DP/eDP output on 7.4 where link training fails. I hit
it first on a Glymur laptop's built-in panel, and Liviu hit it on an
X1E with ordinary USB-C monitor hotplug. The result is an abort or a
silent SoC reset instead of a recoverable error.

AI coding assistants helped check the trees and draft this reply.

Thanks,
Burke
