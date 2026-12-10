Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895707;
	b=0pSjA3D43kNWZmE4YDiIVBTw538C4MPn8kQHhyvqR1vkh1GDYUTwkDKIinOxWvdmqoaW
	 vkeUPGRcRzobj7Vqi0NOZJIrQu7xf8uOX65p4zoFsGBVlM9UG4ZExIc4A2QCnqGVMaj0X
	 AXPwxz44nygw968Uv1StcU/tS182vbymrkGC6KdiFHRbeba30yXQCVfzlMwHv501NQCgy
	 pCNbs8GJfiRMWDE1vE5ynSrTp6kFw6Pkf+Kc5Yv7rMGqNRl1RhhwmuwHSuab0tiTMSw+Q
	 qeH1flLNmbhsYPy7qeQrTF+LkrpMgRmYICbOWi+52BOCldS+v32Jt4+VHd01vsJ4VbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895707;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=5iy2Aj8aSVpQ+mUZfRy6CyXYvgmGdZoSVFXcEDSqrIs=;
	b=0ocKovmdPxQmJ9ScfcsSATcKmvtKmrITMowotIe6+eqTN3AsXj/GHVhWVi2hRssvRqLM
	 FNc6p+dPv0VQEexhjrMKfLaDeahv/ueqOkbjzl6vFqN6bY91VzfnoHKodNzJjPVc2JOJC
	 qSQY37QlddmsKn+vDkyHqwWpkLqCTNogol4kkHhMhuJ2t7svjsTUwSh5ftk7X15V0twi+
	 dA5j/v/h/D7jFNWkxUk9DW3djl8cNbBtgymrEc2Amdwj9jQHg6MbDWQZUeiSmAL1gtMlZ
	 hQOHYv0QB4do99PXWG2hnRj+svhQxbYYGqe/C+fjGHDbPOOnhO8VZTSoWrwSGH+PuMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fHHeDC9P;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 424CB606A327
	for <regressions@lists.linux.dev>; Thu, 10 Dec 2026 09:41:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 424CB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fHHeDC9P
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f066274caeso12193115ad.2
        for <regressions@lists.linux.dev>; Thu, 10 Dec 2026 01:41:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796895706; x=1797500506; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5iy2Aj8aSVpQ+mUZfRy6CyXYvgmGdZoSVFXcEDSqrIs=;
        b=fHHeDC9PLdkQN4quj6Uxkk3sPrcQBBfm0nkjo/mYBx7M4kUN8vkR4inykf1v1xq6mj
         bS+uUxRGGr2Z3ZMYRUT45DvmITH7gekFkqE0C+hLEzLpss7A+kJqe/CydgRlVtseSmeA
         xAziNfs0/pmZcafZGS4J2hgi/bYa+Lgov5EYcc9PcokQVkAwCWrAtZNhnDPuHIlllBUT
         nk3BaM0wjCVtVQzb8ByfkTVbTwnWQPJ7yOlR6pAt8uQRI8qayTkIxgVhNH+9sN55MkoS
         XurVih0oVj2k3tS+csIX1L4gD9BtvZB7GYsJO4L+yx2Ppi1jDr6AKyf9UjjXulatMDHg
         8N0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796895706; x=1797500506;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5iy2Aj8aSVpQ+mUZfRy6CyXYvgmGdZoSVFXcEDSqrIs=;
        b=Wh2DuTDAn/r4TJyEqiHTJxdOcC9GaQfAb6EnqRdGscZ9kfeEsRrfDOfOz2QIPwEiGc
         5sR0s4PGEf/C4XKjuUWOPEUEI9JvOZXwaqdBBDcSz+JrhVU5PGlOeaxc3L0LnlqazdP+
         8fy4HJzbXxkhFj6tFubLIYzvFOLC7kkN7Y+FklsvK7P1OR+R+yFH/iG3xyBpUbn1Degt
         Us3TI+wgfrgcEPRNXYKBRUpiPevopDo/J4FiZ1ZFujOMwOId1sF8DLWHgkDgaRqr2a9d
         tiaNEUJdZmA5v1tgzxi8rT1SoJsYHPybERytCI6lc1keRBOXw0/6MIBnhB6INyQbDFyB
         Z7iA==
X-Forwarded-Encrypted: i=1; AL+hErGTpPXItNQJaBbhIn8nBkbbz+Va0mlWo2YREjiT54rXKvvkh8g0JjBQBBmglRkgcmaN5Uhovu6ONBrW1w==@lists.linux.dev
X-Gm-Message-State: AB4q+uE+taQKFDlffHroEXPdkR8OlRcMMrRXu5oEvFHVenGfKLr/yrnr
	5vhLXeqsFFM/4ae2vMh9b8p8bTNBwi8BidQPUfTSe9nFXhRgWXXkARtK+j2/dqha56R5U8uXhXL
	ANsQLxu+6nes=
X-Gm-Gg: AZFdTZdhLl/fNWQJYJ2ypawIvR/0oWIN8anSMFpT0D2b5VtkR4nMA/ikn/qx3VA5xqx
	l7oF8lbSqst5+rxX34rz9//CzRXK94giExv6r6TpML+72mmmgNTI7GS1HFgkQsv2mYzgztSfr/x
	n9TfY4s0wpg3qC+ibx4KCCv8crmgnXeKhzPwxQc+0EIUNjeTTBSRPXOWxcmmqPsR+eSkOj2LE7e
	1r4xZwoPbHooiAR7MFwM/U5Ww9hZbFN5D3XR7g2F05geJcgWqz7og8Feb77PRmDQavdG9Nygx06
	3s9uUrsLTBRlsbq/dAh1vEi6B5QYW5l5+c+qD3S5R99u64BWfjMEFoStW0vmxOrbQKnVfF8Qhi/
	5r/o6yYiGz3LQxGabvHo646W4WKQ4zORNZbTCymLSQN7U7KOnPOE9qdF/DY7dSlDyl40tvSR4G1
	MOWJuS2vCTCMIfkz/TXKWlbdq4gNmpoUvn6vCbouYdKWFU4uMOFTKDmbdvdKE01GtYz+oaYhHsS
	VQs4wfq/ITWHBYd9brMQA5Y+0E77yhr6K5fQr+9Ef31CrEfHLt0cfgd/VKhUQx6HTMJc0YhwxQS
	HhCcdr1Hji0MTKnKIJUEbwL/eoroA01MfCWU3WI0ftTalj8bMTiYRK+AaAA3fbwhC3KlkCfRXqo
	opK3BF6fyplikEU4o1afH3Q9UDEFsOMJGEmac0TK/
X-Received: by 2002:a17:902:e788:b0:2f0:25ea:8fa8 with SMTP id d9443c01a7336-2f42c55e88fmr54329695ad.19.1796895706593;
        Thu, 10 Dec 2026 01:41:46 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c331b65sm36450655ad.8.2026.12.10.01.41.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:41:45 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Thorsten Leemhuis <regressions@leemhuis.info>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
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
Date: Thu, 10 Dec 2026 16:41:39 +0700
Message-ID: <20261210094139.870791-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <c6316630-b3be-462e-9ac0-293b0be99dcd@leemhuis.info>
References: <20261202103853.3885406-1-jjc@jclark.com> <rn5onpjymzbdzemuxa6qd7jbm4kpm5stpqv6z3mtozizavmmqu@nibvjcnwtu7h> <axFXhmo9SIPVT_F0@arm.com> <20261209080241.628879-1-jjc@jclark.com> <2d4fdbbe-39dd-4a4d-b19a-08b6d8ece81a@leemhuis.info> <pfnvfic3dxtcldlfmlmiatnutnmwcx2ghydbyxsdrfuiwqokb6@dmcssndl4qau> <c6316630-b3be-462e-9ac0-293b0be99dcd@leemhuis.info>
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

On Thu, Dec 10, 2026 at 10:24:57 +0100, Thorsten Leemhuis wrote:
> > If a revert is what happens: can I ask whomever will take care of
> > getting the actual fix upstream to Cc me on any discussions and
> > preferably include a patch re-reverting the defconfig change in their
> > series?
>
> Sure. Can you maybe quickly mention which "defconfig change" you mean
> exactly, I looked and was not totally sure which one your meant. Or
> James: do you known which one Bart meant exactly? Then it would likely
> be good if you could submit a v2 that with a second patch that reverts
> said defconfig change for now.

Hi Thorsten,

Arnd has already applied the revert to soc arm/fixes (2b7dcba3ac9b).

I think Bart was wanting me to include a revert of this revert in a v2
of my onboard_usb_dev patches, but I don't think that works: the
onboard_usb_dev fix goes through the USB tree and is a candidate for
stable, whereas the re-revert belongs in the soc tree and should not
go to stable.

I'm happy to send the re-revert to the soc tree myself, once the
onboard_usb_dev fix is in mainline.

James
