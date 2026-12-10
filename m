Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895700;
	b=wTQkZqjuyrYOMgU3nSK2RivP97ra7uBjjKsV18rg4aciLvVzbr48j5ISN0FcEwH0KBPb
	 2dCW0vfUNvznBpX4qFUTk6ggDNuNCzCVj+cPwYuBAvO0Va7tzyG/AOf+3oFd4jOX6VUR5
	 MNjQ0A50htI6WEB1rZhmAqMDa5VhvgqQo3CxO0zmHgulR17ULllWFP/3kuSv7MFo7mbRj
	 l88k5UWmV8+dZqjIQ0uFw8NvRt10CCuCmqGbuhR4rvcaC5PcuFsiKzpFFlaDdsoEETGxY
	 LXE8SaVIcUfCjned2ob8k+NKcKl9PEY7WNK6B4ousJRZYSOY1n4y7KKeCRKww/UHCvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895700;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=E4XloFoZQ2Gfs1j5eJPxI1dWWs0hdXxfb9cSkObTqOY=;
	b=Aj5X6ZuopDKCGNQuliS5ur770KTlFJrW5bf5Djnw0C5kgkwKDyxkYA8BBgrNO0s+BM2p
	 h4+RklllCOzEKs+U6gEestDpYqhvq7qPzBlAwW2zDCMagWI/qvsmbQXu4R+4a8dw1f2nz
	 a8Mj3gBJhQ1grUSzhEGu8oRvJlJFk7ZfhzjIaQk0xVuDz43PN3IhiLw2SwlzthrVOurv2
	 q4dk+WSaHvmte6wo/iHOjqmELhvqCdvn+gDGsc4Z1uJzU2WcmBDVN8YWpU0Iy5JSncQ2L
	 fXoMR7smZrHTL/xppDxkktCPItN+hdiX/j82DjGmpMd7tkkKUTM7f60rvNER3+yGy1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ibVmlSOp;
	arc=none smtp.remote-ip=74.125.227.139
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6F87606A323
	for <regressions@lists.linux.dev>; Thu, 10 Dec 2026 09:41:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6F87606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ibVmlSOp
Received: by mail-pj2-f11.google.com with SMTP id d9443c01a7336-2f19728fa01so11055535ad.0
        for <regressions@lists.linux.dev>; Thu, 10 Dec 2026 01:41:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796895699; x=1797500499; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=E4XloFoZQ2Gfs1j5eJPxI1dWWs0hdXxfb9cSkObTqOY=;
        b=ibVmlSOpHvdypflHHP0G8/Dc69UPfzO7e332OipjGbXAgjxVzvsxXRQhrW+1GJacMl
         eGvK9kBFW5rfcgPuWkU1YKtgJv+QJLearqyaDeX6hZAjNQ58kEqRZi1+ampYndZJyPmM
         oZ/YA1d4QFZOenzkYI4LJxuMbm5onoJuaccePe7LV+XtHAT/CXD8PQii0rZqbPuuo7nj
         8SqC2vbuJGoeejzfGz64biv08SzIez0TUbbib4Cm+bVVDT3HkrUKo3BWfn9d4suDtxMX
         FVMClhPxra5nnyTVntyQYRrECqb0JildEtMU71DH+oiubOVzo1qRxGEQlU1wAfaUy0Wi
         9bXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796895699; x=1797500499;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E4XloFoZQ2Gfs1j5eJPxI1dWWs0hdXxfb9cSkObTqOY=;
        b=RfszEiAFt173WDaSttaXJbT6oJ+xMj2JrtIbPT2vSn0Flk4CFJyxXSma8USUi6yhZO
         cRi0TkeB8/+5J8Mt54nQy1muUPSseMn5rYHOtq822iFIrfVCWqYHbGQ+H45qcz92qvhr
         hGvLLBRvQ7MsT0ujY+DTtppBypidiEwcH4rmLbFW0TqmZpxXFQUMzS8ixcoX9CRetz4c
         3tYr1hjzlDz7gy5QcxmFI0yhHDeukQ+JCyS/nQIiOKx+bBAw975ZXijsWrLKf208yaRd
         Ad/jEE5PAx4Rqe5J7tPlJqHdNeFvZqkaTkey04AOP7AYlO9rxKzQwSVRm79vucyGkF+h
         KTJQ==
X-Forwarded-Encrypted: i=1; AL+hErGEnnbuORgxNx2GLsd6F60DVetG24TIAoVx3QNNVp0cHQjFU0M7FdynnktKmNlxk/hYCA4fKscN6BhLcQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGw9Wce7/rLaVJBpURDcgI7I+DkQ5pDh64mSJjz/QWmZJVe56g+
	iiQ/dzA571nJ7K9hxmU6TFwEO+PRhkrDx/JK1DY6ucBNIU+yvq6uVYu16rAUNM8z9A==
X-Gm-Gg: AZFdTZe3gA3NsZv8wiLW2KuosAbhXxoZvFfpFElYDu6UilEpvuU1xHj8ZNv7HvdqHiU
	XD7aHJkV6LmZKYtpaOaijBbDVGR9DyG8VEH9wU4hMVkI+XkVXu1Yx4kbtB7ChaBMsqHDM4/byEK
	NJ7+PL4/JGzp4KAZeW7q72K1XMKwHu5gKqdvLAEGWPR6jYsHGWDoZ4pu7Ysc6C7ka4mxp+3jirB
	dxnGT1m/DAPq3LkYJKP0dYqyeeCsfYNu1RRUW0uUoFao0Pls6Hq214/7j053CBbWMuHdqkOT776
	diTx5v1mqd4pLOZbgtP438jYrex4VZE1DGXh4VIsJD5ZVtcNWApi8oaF7vS/KmoAj8p8aL/0B2b
	6WVKGPVWtpLvLJNFTJg+NFoSscyEZmZsQcgDdhOOfdFTAG2ZdPzdiCrl9ArnOo+Cqtkn67yGZsp
	ECjXMy9G9BiLo1yAagdYR8kXSulfIfMeleiu5C4r0GT3jRy4gWnEVxeLjJtuaBMoJCGEU624hNO
	1ZiOWP5ypP+GvIqb6JU6/bgskcaoWw19xAT8gNkylhEvGkufahBzAjoaRulIU80vwetRiGRqvcK
	DnzexjNhX8WxYNAXdCtBlUgRTcqt8K7fiNE03jjPcTojwtUoAwVJNG/usJ6sBQLGg0nzpYeLPDN
	4N8BeQvLP/VVzRx6Eh/Q=
X-Received: by 2002:a17:903:32c1:b0:2eb:3599:aa2a with SMTP id d9443c01a7336-2f42c53be18mr63404105ad.56.1796895699038;
        Thu, 10 Dec 2026 01:41:39 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c331931sm35593065ad.11.2026.12.10.01.41.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:41:38 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Chen-Yu Tsai <wens@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Will Deacon <will@kernel.org>,
	Thorsten Leemhuis <regressions@leemhuis.info>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Linus Walleij <linusw@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Matthias Kaehlcke <mka@chromium.org>,
	Robert Nelson <robertcnelson@gmail.com>,
	soc@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [PATCH] Revert "arm64: enable HAVE_SHARED_GPIOS for all ARM64 platforms"
Date: Thu, 10 Dec 2026 16:41:32 +0700
Message-ID: <20261210094132.870763-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAGb2v67yz2bZE_fL4zDSgig0mDjmz2bqXROiTvw6MCorwK--0Q@mail.gmail.com>
References: <20261202103853.3885406-1-jjc@jclark.com> <rn5onpjymzbdzemuxa6qd7jbm4kpm5stpqv6z3mtozizavmmqu@nibvjcnwtu7h> <axFXhmo9SIPVT_F0@arm.com> <20261209080241.628879-1-jjc@jclark.com> <axlxU3dL_SMTyOGo@arm.com> <CAGb2v67yz2bZE_fL4zDSgig0mDjmz2bqXROiTvw6MCorwK--0Q@mail.gmail.com>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Thu, Dec 10, 2026 at 17:35:54 +0800, Chen-Yu Tsai wrote:
> The problem with CONFIG_GPIO_SHARED_PROXY=m is that USB when builtin
> scans and enumerates everything, and if say a USB hub has a shared reset
> GPIO, then the onboard device driver is going to request that and get
> deferred probe. The USB core then fails the whole USB port / parent hub
> probe, and retries again (almost instantly). This gives you an USB message
> storm and probably never gets to mounting the rootfs to get the shared
> proxy driver.

Hi ChenYu,

That loop is what happens on the BeagleY-AI, and it is what my
onboard_usb_dev series [1] fixes. Maybe you could test it on your
board?

[1] https://lore.kernel.org/all/cover.1794018128.git.jjc@jclark.com/

James
