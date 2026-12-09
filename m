Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803369;
	b=cJq0A4A8st3PdDSoffJfAGIs5w8jqNFryXoEwWwjDdkYWe0FzAK9ukS3soWQ1IJHscKs
	 +lDVpgCcr+pjTfxC9bB28KU2AyOhvRi6PUT02ToPEntu9YALeIq+cvB+tPOPDbooh0vR0
	 ZWT/tGqg9LEX/lrclckutchjSdsB/Pw5V9OHwg4Gk/DBRIdjSViSbZ9Fjj72RSU/Bj5R7
	 5lOCSfyQgjma5llsY8qOMqIMrEYO5lrF3suuuCz8QryiRrBiTLoEuYS97q7ERvVLvLI24
	 WXEqEJu1WkXmND4XiGwb1j9xXMGSZSQb1PPRgwWAUfz3fZr08S9lQJZ7H4EKJYXWjrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=eBejn6+4vXvdh6py0IeEy+DGqRFrVG0aStNUCNaZl+I=;
	b=xMkGkhzZ7seTsylJHWo2q/PLkCwKDkRUbeiznVgNUJm0GdHVnTmizYKwbd0XmCa8wE0X
	 SvfJ3t2j+h2Zth8O8Z35U1QcsBSi2+j+dOB3igw+7DDoEcOXoak2JXdTSzj4kkbpOabyT
	 LUEaKucTw9mkoAO6uaSxrg430syiCmsRBRndNVE7x8833CWzvQa4p/9U9YPfYb1rfxtkt
	 1HNISncYNXZKY0bwwRU+d/K3jsUUUOfgW4IhBqTW+t1ZK0fEhJaAYEZI8DgToF7+sXHy4
	 p0bkIa9IFV/uDz2spcwzPqW3K7O0O5yInIwrWJl6Uv6NOCznLUGqXCpv417I2sUvOVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sCRVPVZz;
	arc=none smtp.remote-ip=74.125.227.137
Received: from mail-pj2-f9.google.com (mail-pj2-f9.google.com [74.125.227.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEE09606A32F
	for <regressions@lists.linux.dev>; Wed,  9 Dec 2026 08:02:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEE09606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sCRVPVZz
Received: by mail-pj2-f9.google.com with SMTP id 98e67ed59e1d1-3b3bbd46625so183906a91.1
        for <regressions@lists.linux.dev>; Wed, 09 Dec 2026 00:02:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796803368; x=1797408168; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eBejn6+4vXvdh6py0IeEy+DGqRFrVG0aStNUCNaZl+I=;
        b=sCRVPVZzzeozmbTO905aDPyg++5CRhKuM9LKCXC+WsV01serc+qdftQfecU5iyenvd
         20r9HFylnzr8O6U5wqVdsp4dkpNGhw3bnNMNu7gY8PDID4qed+u9UzyfzaflAbA1+Q6v
         +afBtoptgSVuop5gy++4v85d3jEI+h1z16NtzaaSxja+UDYDqXhhH/BbOBbavbISwidZ
         AktYbxXn5RNGTus/d/LfbKS8ka/pYrjn/oXA4ynRUAEGswKEgDXfdw8W0LQWPThKKKos
         XsK4Cw0V35sBQXFoJuAMMXW105X9o7QsAhb7vq/q+k6TJLH2vHwuG5II5vT5+Ch5GQYF
         NqzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796803368; x=1797408168;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eBejn6+4vXvdh6py0IeEy+DGqRFrVG0aStNUCNaZl+I=;
        b=QwLok0lhDCoUiXYREU8US+3yv9l2uJeSb09/NFQBsmLxAl/dLU/xUNldDW8IEGR9Fa
         tzYDiE3UIMVBSN0awxJtALt4x6mDif/itPTxchojYRMDK7fPblnoecz1g3FL29/oSxPN
         9HYg1t1BsVGxN3iMfx5szQdGd2fgaqhy3sVXqZXJOmUFRZPzzhbiNVQJL+Oep9fpNvEh
         iZO+iOpBZAgKBj4RVMmoqAfTMAKeEId+7+Wjg/5cjjKhiIGg9MHteTPrAAnPMutP88YF
         vG6jMAWhVQqo9hPtmczJunjlrXNX+frhs91jsT+UWoLC6j50hRqI2CwsgJpNmPZFfL2r
         hIag==
X-Forwarded-Encrypted: i=1; AL+hErFmP4iLXrwo4kVuQ4I6FcOEnJ1oeYtneZCR0wSMh9KHQvf2XWmCtLawHo6m6mgvZmJYy/KLA5QYZq9sVw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHQg5WzWeXFVdruLzTrmZUalD+TS028Fy9+GjKAXaS6a1RKvIG9
	1+q4FpOvtdWBt8GsE/FaP67sFVgT+5xmJ8teUUeYv0eKTYlhXHQsLtvEtSJFmLrJ+A==
X-Gm-Gg: AZFdTZftjiuOqsaSGuj9QkeH3bZcxePiPgYEqHEvrk2E5fJMctr4YrHNL51gnvX9xYu
	g4WYQJyPT5fNvNmbgXPabukfuW2Nvm7ZbAcw5cmi6fKLU536pht1soS2O+NV2kRFLSQCpe2xVdl
	K/HT9U4Ug8KienXvF65JR7Joe0gWgllAkPobG14SAvYDd02lDcUwum6dh6h9V7aVfwMvryoheKj
	2Tlgy15ogF+ytkucQerlFed9smw+VeDWZTa0370JztF2chTdlGaH/z6sYLrQLc+8zWuxj1/uu5c
	PFf29npQjaU2ZqnBdG7ClSH/nxSdYyul2Jk8KFZS18K9hD5ZJMiSg93V024htEWZnt9gWBVFFJn
	JI+eWRGs4iysaCiXA50axRgSSoWvMVihc4ysVd6gQ2pkvtACuOEJIcHOs0gXyJBMve2OsjLQhSX
	k43q8wGOrH7+uw8uM/fQ/7axtTwph5PSIdKaxJ86xQsK9s8baUTIYHu5AOiAjZfwpoedPK501Qu
	NKIj1mwDc63T31dAUkOYMUEO9zrvC+s23GxL6vPOulzEAk5cYY6g4fUrCoMDzdyuGFh1XQzWxGg
	rAIjJT7LuKZvMraNWSod0ZPxLlgkNxAhGjEM0MDJDXLUzpfHdoVKxf+9mWJ8nOOG5assvyGp1mE
	7a2h5N9ZjOmMynU2BKJtpKOoNAUqUeiAVczOfryyQ
X-Received: by 2002:a17:90b:1c02:b0:3b4:d4a3:3639 with SMTP id 98e67ed59e1d1-3b86f857ca4mr2337923a91.62.1796803368094;
        Wed, 09 Dec 2026 00:02:48 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8733fc8b9sm1225639a91.2.2026.12.09.00.02.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:02:47 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Catalin Marinas <catalin.marinas@arm.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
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
Date: Wed,  9 Dec 2026 15:02:41 +0700
Message-ID: <20261209080241.628879-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <axFXhmo9SIPVT_F0@arm.com>
References: <20261202103853.3885406-1-jjc@jclark.com> <rn5onpjymzbdzemuxa6qd7jbm4kpm5stpqv6z3mtozizavmmqu@nibvjcnwtu7h> <axFXhmo9SIPVT_F0@arm.com>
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

On Thu, Dec 03, 2026 at 11:50:30AM +0000, Catalin Marinas wrote:
> I agree. Before this commit, HAVE_SHARED_GPIOS was already selected by
> ARCH_QCOM and ARCH_APPLE, both enabled in the arm64 defconfig (and
> likely in most distro kernels). So I'd expect the BeagleY-AI to hit the
> same problem with a 7.3 defconfig kernel.

That is true of defconfig, but not of kernels built without ARCH_QCOM
and ARCH_APPLE: a 7.3 kernel built without them boots fine on the
BeagleY-AI, and a 7.4 one does not. For those kernels this is a
regression in 7.4.

Where the onboard_usb_dev fix [1] stands: Alan acked 1/2 and was OK
with the basic approach; 2/2 does what Johan suggested, dropping
generic_subclass so that the driver's probe can defer before the
device is configured; Sashiko found no issues; I have been running it
for several weeks; and it is in BeagleBoard's 7.4 kernels. But 2/2 has
not been reviewed by a USB developer, and USB is not my area of
expertise.

Bartosz and Catalin would rather not revert, Arnd has not commented,
and Greg offered, as a fallback, to take the onboard_usb_dev fix for
-final. But nothing is queued yet, neither the revert nor the fix.
Thorsten, could you help get a decision?

[1] https://lore.kernel.org/all/cover.1794018128.git.jjc@jclark.com/

James
