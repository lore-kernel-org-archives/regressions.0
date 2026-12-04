Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374698;
	b=sdSj1RKBjPneT3Ijz7RC2ZKLARR1NpXD1LLFXwvFxQpNSeAQknUex05U7uOi9zxpfapN
	 OUDMnl+4vAQAkkTgAZ9RmLimY/DNwcNNZZWMwQ2lrC5LziZIFV0DIUQjS8czc5BXCcohJ
	 JVT9rbHYhN1ayvX7XpDOJDSqmbRZ0un3/fRB52bfy1LNY8wjuEwM/MKpk+csG0FZ9GU1f
	 tnJNaOrVc/mVumCTjMxNUc6UvSnsqGkH9RLU1dw3ylE8w/6E5kV6sSarcipCjwLNPPLho
	 DQhp826wc63sSX40y20tO3lrGERnM0MKAncysoaME/Ajid2qvkWm3SfA04lpc+A8tvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374698;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=LCe1L1faUZxFKtpK0iTqnW1/UEOLppZNMA7j0aWiyzQ=;
	b=DlBJWBnISi6Y+hS9Rq91UzJczUIzP1jTtiBUfqdvcpNzov+Mx1/IsfS40GlgWDS0nm/0
	 30s7EgDufzF9sqRL3vjkccPciCHFg9kPnXz33UqWFv60qsRPsCE1UCRxI/C8FVI7BQZs7
	 8viPfcXJby54sJ1JxVG04kUrLevONBFpsq0+unpPLy+VX1atLnrg/nvqDFFujhItWO+ZY
	 e712X2X4wl6a4sR/mrUYkwZ+ovOKJfCGEAfqqgEVk6IKaYo5Y9AwIEUj/4hB3sUoFABdU
	 CxThKBvxOPCWbpQopCR/zPZMqY6aKEwtbBKl7MpEWZc8QhAOYlRV2WOl9hhFzY+q63A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RPXd9jP7;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87A43606A32D
	for <regressions@lists.linux.dev>; Fri,  4 Dec 2026 08:58:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87A43606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RPXd9jP7
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f048476ab9so6209365ad.0
        for <regressions@lists.linux.dev>; Fri, 04 Dec 2026 00:58:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796374698; x=1796979498; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LCe1L1faUZxFKtpK0iTqnW1/UEOLppZNMA7j0aWiyzQ=;
        b=RPXd9jP7Ck813XdTns0G5rV/H4Pd74kCYdjaxX0laxgGUsMdt7drHBogZsMJWb5rtg
         3r9YU3fVAG9bzjfrgtVGELzWBobYULh6jRFN59msz7PQtp4uu/iWclW3JH8uN1lKXroX
         FPh1UHplVFz+sGihL3ddYFTKjQ8Ir18uWQ7jb23B5NQsWEt5N/QyooVMAxpkJLMJqWqS
         1hbFOYU9ctyNzdBIzq64zsHBTXAlLFOAdBGjiJ6OdfrTxg1vW8mmS9+23xMr6k+DwcMX
         A5rwwRJ/NjnArNihMB8ERa6YDjRn6Y4ZoiaS/A2RBEuoFTtimMs+zeHih9o7G4VkIOuD
         IKfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374698; x=1796979498;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LCe1L1faUZxFKtpK0iTqnW1/UEOLppZNMA7j0aWiyzQ=;
        b=XsWoYzLBmmSUaEfuVxsrbm0W3hiu6uBXvofZSOYbDzANhYiJ0RpEk6lp9QiaXPwgsn
         GP8wLlLZ3SoUomm1y3EGFme9RRsQ2gy19KC0tM6uMEDxLMVb6pD3MqH4CsKPiLVvYcn1
         o9IKlSzF+WBscUrmjhql3wc2YVA6x8NJERVMcXfNn1FGWQo7CkheYFAhC3+gTJyKUG2W
         PwhGsobkJpte2cuny5q/tw/4mUxThOsb4KbaUFQMFNoCy9LuQu9k0bGwvpJoiB+ZKd/q
         6akTgbm7pcMWaFOFfwFfniXR/56Oya8zvmYJ91+IIFk3ZNuYstdpMj+Cas2vtDp/lAMW
         fsgQ==
X-Forwarded-Encrypted: i=1; AL+hErGZAuYJePxycQudz+JAQ+r9dL5XzzM9HCh88rG/P0fakOUhnH5LXWfruuemGf7nuDd4iXfne1wBfEqNoQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z9Wbrgu+nKfhIQGn0KkgUwBX5h6tfCHopsimD0KiMyg6z4TwmaP
	9Ub2KZQ5w4/SeC/0VYO1P4g12GChtadsnyBqHveS7wIj3w6y1f2tdNY=
X-Gm-Gg: AZFdTZdBnMl95GUsALuN5qbKR56jEj4Kizq9GwIfehLtuQGnqjA8HT0FVX8IiQdepKN
	hzDmEMInWp4IZ5KmNQinT5ngzyekVG+52IXF/7IRl19DQM0xHQxQIZZIpZ6/obYoj4jVM24/Eci
	B80UclSnTaUJ5QdkoBEGPj+hIkk/PeGhTkDjek1/3xdu7yJcchgn83LDu7EMLCghRZRtQb32230
	GVr02rTIBUbd6AcF8oP5b8cUJhAG5VFzLEVL7VLpv4rCI8Ny2L/98RWy94G3vOmzbEuYOLENGy7
	O9t9Mic8sC1qmUqARGv+n4ryQE/A2TJlzuIl9E5fnXSCOybSRctBaE11RM4G9wjawevy8HiHZhL
	VcJe6a1McYcV69rb3tEGUViqhGlmvTmXnvSweyb9CCJeGs51l4E7KKUb9MuwI5z8kv+HDM0Wn/C
	TXik3bZpzes0UBwFMbYViKKN7xE4y3tioFtVFKytXwTgV0LrOsM1r5JvCCYPDLqbOoK2/gwFzix
	cocyKROEgUkKh8LzghL8eGVs+vvKhlPfDiUV447I0LN4Ug5kfIVxW3MJ1K5ALzXyR3xksbJ6UEk
	/d21QsQJyA+e548IFmz2dlr56L7pqaFAhxANY1HRmnvaLes1c9QvUGszayjU5w==
X-Received: by 2002:a17:90b:4c4d:b0:3a8:59d3:5317 with SMTP id 98e67ed59e1d1-3b5e067af58mr1074367a91.32.1796374697712;
        Fri, 04 Dec 2026 00:58:17 -0800 (PST)
Received: from [10.1.1.198] ([71.212.222.246])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10d11sm8426300a91.6.2026.12.04.00.58.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 00:58:16 -0800 (PST)
Message-ID: <564c699b-394e-4111-b603-004be2e415e9@gmail.com>
Date: Fri, 4 Dec 2026 00:58:15 -0800
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/msm/dp: skip the link teardown after a failed enable
To: Liviu Nicoara <lnicoara@thinkoid.org>,
 Thorsten Leemhuis <regressions@leemhuis.info>,
 Simona Vetter <simona@ffwll.ch>, David Airlie <airlied@gmail.com>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 robin.clark@oss.qualcomm.com, Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 Dmitry Baryshkov <lumag@kernel.org>, Xilin Wu <sophon@radxa.com>,
 Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 regressions@lists.linux.dev
References: <dadc3866-dbad-4990-accf-c662a5bcf529@leemhuis.info>
 <20261202131230.26167-1-lnicoara@thinkoid.org>
Content-Language: en-US
From: Burke Cates <burke.cates@gmail.com>
In-Reply-To: <20261202131230.26167-1-lnicoara@thinkoid.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On Wed, 2 Dec 2026 08:12:30 -0500, Liviu Nicoara wrote:
> When the external DP attach fails to enable ctrl_link (-16) during
> .atomic_enable() and the connector is then turned off, the unguarded
> msm_dp_ctrl_off_link() in msm_dp_display_unprepare() takes an EL1
> synchronous external abort and the machine resets seconds later:

Thanks for the report. That failure is in msm_dp_ctrl_on_link(), so
.atomic_enable() returns before power_on is set, and with the patch
msm_dp_display_unprepare() skips msm_dp_ctrl_off_link() in that case.
I expect it to cover your crash.

> From the disassembly of msm_dp_ctrl_off_link+0x4c, the faulting
> instruction (b9400020: ldr w0, [x1]) is the first REG_DP_MAINLINK_CTRL
> read inside msm_dp_ctrl_mainlink_disable(), before DP_SW_RESET is
> reached.

That answers the question my notes left open: the A16 resets without
a log, so I could not tell which access faults. The commit message
only mentions the write to REG_DP_MAINLINK_CTRL; if a v2 is wanted,
I will say there that the read already faults.

> I have not rebuilt with Burke's patch yet, so no Tested-by, just
> confirming the regression is live on mainline X1E80100.

A Tested-by would help if you find the time.

One update to my earlier reply: Gianfranco Mariotti's v3, posted on
2026-12-02, now covers this path too. Its 08/11 adds dp->prepared and
returns early from msm_dp_display_unprepare() when the link was never
prepared:
https://lore.kernel.org/all/20261202234640.9379-9-gianfranco.mariotti94@gmail.com/

That patch is part of an 11-patch series based on msm-next, and
sashiko-bot raised an open eDP PHY question on it, so for -rc I
think the small fix is the safer choice; 08/11 would then need a
trivial rebase. The patch still applies to current mainline and
drm-fixes.

An AI coding assistant helped check the trees and draft this reply.

Thanks,
Burke
