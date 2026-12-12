Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069849;
	b=S4Mvssc2HgY3aRRXlGI7OFElPRwsGiLxanF0LGwdi3e767CcOqdAgptFRx1RfX0cwnFZ
	 Xklw7TdN7HkjhJ6LDKmv19chYlxqD653ESgkkT8HKCMxhREssGj0TIvIy/yyqBy0+vpqG
	 nMXEDaAtcOORHkZXy/sAyZV/YuPIFOdA6NLWU5FTetoMv1MSdHJO+kPTX+arxIPfA5/qF
	 ShTN9xl+mXkLn+fQEEmkC5u8xLkNg1fPYSni0jdOX/upPp8o4kHlNglAxJw3usaBlIQvp
	 UuBwI4aWmrF4pxOr5Myqilep+4xwrbz/qtkiNvbbDwJOCmTievbhBVLiz3wxqdwPc/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069849;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZQjZlZMHkJ/iFeewCtUvr5pRJfb5ILPjN3RPqskAbp0=;
	b=YvZD6oDJRNbaQDjnUPXZJMCHSeiAcK50f0P9bEfkk/mreIa2jL8Uq3khmQGk7HTlgyN8
	 XNIzF8C0NBpFeDYwClu1RwFQ7NB0UaY3P8LISVnEZJG762U4f9QPGRBlskBB7nkgJTYTz
	 tSzDYVDKyjjZK5x3Bg+cZ1nM0h14fyiIT8L/UgBXczV5wHr7/pSaqxZbOlHBKpPTdVmWd
	 rTNgW8iAJxWWxTO3+itE9UPPyr8DiKqD593rAFLsA5ypbJRhZYce1GHyZgKd0WlIgdfh3
	 f83HL3mE7pkOC9gCZJvbzGNUOs4kjBc/8g0esB4Z7bNk1PeOvOfCsNBltooShHChlVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ai1XRCyh;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDF1A606A32F
	for <regressions@lists.linux.dev>; Sat, 12 Dec 2026 10:04:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDF1A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ai1XRCyh
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8e32ddf6faaso837787b3a.1
        for <regressions@lists.linux.dev>; Sat, 12 Dec 2026 02:04:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069848; x=1797674648; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZQjZlZMHkJ/iFeewCtUvr5pRJfb5ILPjN3RPqskAbp0=;
        b=Ai1XRCyh0Pp+/Y7h0nw0Lhn63QqsYp/IwP5rDzhQIaX+v0tj6E5sVAQbWTyXRL9scx
         RMt1bxSx/LQb1laXkI21LUOWktXLiH1eK8OxGYwt/LU8n/ymONdujy2avdHZdQIi7YoT
         b8S8fgt+8UfzVOlMYfjlCSmooKPp/03gpwekXaQ7WezZrMOy9qzwmNuBybE3XpYUe7D4
         gjyy0aUA0xtN1wBU9Wesa70Ei0ZHo+J2klumHtr2iO6dn2ryHY5hmIGD6lwALCQJq1Jj
         BEKtdnQPgnvtqs0BaHjJu3X9f7hhTIMk64C88gSabUGGusVxTQU9k7DutULgXF5qF/0c
         6sOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069848; x=1797674648;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZQjZlZMHkJ/iFeewCtUvr5pRJfb5ILPjN3RPqskAbp0=;
        b=E0FsssZ3a/XpS84RdpJJ1/le9AySVDZDoaMc+cx/x+O6eNleJNERTAzDouyUP9BCMk
         OipNLZ0PR6i/PXMT1j8fiiDYUsUWfxxSxKIhE/i3lLQOHsJhQf0qcXx5hnKO9OHY2/Ex
         M3QIJ0/25aAe8BExVJSGd3onkm7OXe33brLpoHNNCJNGwvOuU3ycD6dIGK/5U+zaSgRx
         QZNiLYn1PlVej1g4cYPJ0NS+pwoOlPeF+vpreRcw6rZJvw2B90Iwx8p7scdsQSSmSZLL
         oWvVAq3Zg/MEyhYw2wbQoanhKCQ2fqYiRWcB94R1OK3YaMLuIrJiurIY64IhwpItNwkv
         V6Ww==
X-Forwarded-Encrypted: i=1; AL+hErF9q/Rr5+Wlt1GR7XxnMAzeDcdI45ltTVHijxJ713uLR67swJ+c6cQabfG2qVbwRPABNlQNmh+FEpwEpw==@lists.linux.dev
X-Gm-Message-State: AB4q+uE7fJbMy3tRBwDo3i0Gbttz5RChJ3WjTnYRDrHeZmaDtGVGIeK4
	a9MxxskAzr49lkFviwnbU71BZFGfp6i5Kswk49XSUypiFIPh7vDDIHA=
X-Gm-Gg: AZFdTZf2F1JzunMwOel8fDyAx5kDfHUgZX9ROMq7z4nI7nnBAIEwk7bkg5oJfVDAMS7
	/oYjj2M3KfV4n3m2sa3aak4FLhyX4O5+5t3+mSNfQZ4Oh4MAteuVgzEVOmGbAd/L6k9jxcNtvmI
	QgjItCLZs/aNe1XoboPOXSki+0mgDwyj3QTR72soR5ims9fFanL9nvSjxE1Vwd926X1YAfqYWLe
	cKpWmkL+wnT+TdI5ZiTerY3yaW1bvnIF95PoxIRw7MpGDUEFK1MIFp8hvbKveS83XfU1ahx0eHX
	nTFdmic3gw+6oG9O1nVpwufc1Y0R1nItPydtoXxpNFNocFIUQzUEd1a+l4xNiKYwkUKvhV+C5Rk
	/lyjHsNvmEd7RIcS0UYCSr1W1ts+AwbghGAnWmlTCXLyxokKGHPTOnEFVignQc1ki+LH10UvGdH
	7xaSrJQx8bOC4C5q9ycimcYzjEsL3YUQAAmpV6zOC1GDP3z2U0ficruclALWU2CCmzgONnZXphi
	MscICYQsCNdpLUU3RGQ7ZVIO7uQ65BDWOFSN9MiYhnOTS9nq9aX1GHdUR2SgLsHJ3VKsLUFvGVB
	YLV5Ar2SrdZG8ZniUzODk2aFmAdvWlXqSowgbONsLyGcDs+N+axqa6UJmgv7Juo=
X-Received: by 2002:a05:6a00:1d0f:b0:89f:3447:2ddd with SMTP id d2e1a72fcca58-8e93e02af69mr1279032b3a.30.1797069848154;
        Sat, 12 Dec 2026 02:04:08 -0800 (PST)
Received: from [10.1.1.198] ([71.212.222.246])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea06664e78sm357366b3a.5.2026.12.12.02.04.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 02:04:07 -0800 (PST)
Message-ID: <170f5197-775b-421c-99ec-a14a483c56de@gmail.com>
Date: Sat, 12 Dec 2026 02:04:06 -0800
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
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: robin.clark@oss.qualcomm.com, Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Xilin Wu <sophon@radxa.com>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, regressions@lists.linux.dev,
 Thorsten Leemhuis <regressions@leemhuis.info>
References: <20261104072048.3486286-1-burke.cates@gmail.com>
 <5q53k4tfz6c3mk5sn3yx4euv6eprp42olmv4cnwgw3n4v2dnke@toqmayttlpke>
Content-Language: en-US
From: Burke Cates <burke.cates@gmail.com>
In-Reply-To: <5q53k4tfz6c3mk5sn3yx4euv6eprp42olmv4cnwgw3n4v2dnke@toqmayttlpke>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 06/12/2026 03:20, Dmitry Baryshkov wrote:
> Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Hi Dmitry,

Thanks for the review. I see it landed in msm-next. Any chance it could go into msm-fixes for 7.4 as well, since it fixes a regression from 7.4-rc1?

Thanks,
Burke
