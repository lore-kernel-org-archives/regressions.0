Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126331;
	b=hAnsHfd58SkLwlRfoiQE9F61jKEiLpyBWC+IXaHulQVjTPBnaoN7P3vCdaYiAOcVBvyz
	 R4vBl4+4i6RFmrWjcb7UiGwfkwgXqL/2w/G2V+HmrqA0p4zhqTF3W+UtqBHudebt5aqyu
	 XpskEA9f8zdLEWnjVj1nwtsdADgKU1bBXrd6AWqx3jpAPzI8ETaGNsAPqyVObhKbWKQGW
	 9D3KqK1hkyLUWE3CFARebxY9f5Ip2vT5RhgQ5QhZdgTQ+aVtDIK2xGACpRoIb7ELkOwQL
	 FyEQ7clnynia3rEsQM/NCHibnl4DvUgQEu3eeQCA42jDLGQ9qoTjzKajhRdsGTJ8+7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126331;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tZu77NL0FmkGZmwHAAU8ZH/YCU52Rg70bP69P+/3yfY=;
	b=Jo0o6iHLo9Aki0IhtcyBHnbZJYEwh2L6a7Wf9o+igDZDS2EqYFtEI8b+bIOyhOXxglp0
	 WhwtzLpyfs91W8DNj5Q2jRFP5CC26JQJl4rjVmTYBuzD6FzJZ6cjNJelMquVSrEGDuPIm
	 PQwtzEKfwrDq4gdsaKD7or3HP6y9NatMttERkKfwSrtAPkAO9uEO/z7IpX/EXUI9+wgsd
	 6Yr0EV6zkB91r6KcfoT5Rt0BFjqcy8XLaikWQLp+RbkjY/CvhqsxisCokfnl3rbrqB1Zb
	 nl9rHG5AR+YMM8VE/XHIuUEtqmQ+QsuvO2CuZiNWRKeMHpakITL4HN/6VvNQbG6Rv6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=slmzNUS4;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 801D7606A339
	for <regressions@lists.linux.dev>; Tue,  1 Dec 2026 11:58:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 801D7606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=slmzNUS4
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-170135e43c7so4596218c88.0
        for <regressions@lists.linux.dev>; Tue, 01 Dec 2026 03:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796126329; x=1796731129; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tZu77NL0FmkGZmwHAAU8ZH/YCU52Rg70bP69P+/3yfY=;
        b=slmzNUS463bNDOif4epRsHSfVUMTDw7IGYoi5qtudFG0Vnl738EqDqu8znc8Iqchmp
         +4IGcekTBcZCFRhuOP6TOl7mNDDhfS304FNRawHazAL/wy+dQ5l/+U0YkH7YFis3ZqTm
         Ryp1wR5AG4DeOtpdiiHmyvLo4p2OJa5tXkaE2q8OwQNNjYulIWdyTE+7vLhQXue7B2fR
         m0jBRa69sdqJAugZZrOuOdIbGlh5czbn0rtoLiqmBcPmU1q7vslOI4Px5AtBFS5JJ7hN
         2GecrAM3FTzI3ZctqLnADrHAlVYIdV5R5UvhYUEh2Ad6tZSnF+2O0XF8j4s8IKLuj/vu
         56tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796126329; x=1796731129;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tZu77NL0FmkGZmwHAAU8ZH/YCU52Rg70bP69P+/3yfY=;
        b=zO1lrfR765ywTG3W61nPf8LWbxWdGhtjNpflh+1qzXZCIzuCUilAxRWiLKvVruv8R7
         zeeMi70SyHq2aGrdmZoNM8iY+/5x0QaRvtEQCgG8o54XG2rBDp+pewAJNFnFyK0FRgEN
         JvVPfj6WgMLM9pMxtD4Pv/7LTYLCPpCD5X/grW5N3viViReR3dzK4pZvA0w3LDp4cjYT
         dMj90VwABkF/hw/Nk+zT07EAESm5/K+B6s71X40v0GQvyAhHk427gVTMh9M39yCulRkf
         0WjXxSJuh5INJRJvbzgn4mzedx+3tVNaOKoVn0AOZPzNt8X33u0Cabuko8z/37ZKCjzZ
         i76w==
X-Forwarded-Encrypted: i=1; AL+hErECyPZFPsBDWH1MiNZB/RZJQpEN+jak9crDhfMAsi8oMAhWsZUa4F+5yHItFgQfUJk4gv+j/6g/b48sPg==@lists.linux.dev
X-Gm-Message-State: APuU4Z+vUlEoe3+nHLCLqoKEf5S1mZm2irnWcamH2q+FF/ZCgMQhPX+R
	DUMBQtix1fH+nv4BCB5NGEMzYX9rNaT3S4hTO9mlklBdj4XF78n9lIX999W9xEqUZA==
X-Gm-Gg: AZFdTZcLqZoqaf3//1n/FFMPOqUY44e5K3IQxFmNWE5UydsuXakgGvvTbwl6XyiuFRz
	VyJDHEDcQmhsAcUxVffhG4dV6v1OJYGySORnFY8uYh2muIT1z73HX2BW+KdQAi76wbAkn5C5csl
	AhncbFoUYehxlF21HLObLAaRI16ZEvAs0fVxO0vzn4k+QFEecXy5iOC3+qSz6jJOKSmgFGLNFx/
	6RnKqDQQGslOAt96ie7r0blUlmGVitEaoTEXE9CGSz8ywUCwgzLSKPJCXta/0TEPpykqNT0V/90
	oBHYdUkcgQM7bstFcyvgkQu3yZ38jr224Rpun7N/iRtPft+y5UXmovMeF4Gmx1s0qRJa3kug28E
	UoG9ccgqGoSRO4/dq74VyGENGY4q9jn+h4MW9ql3K8sy41Cu+j1NzRPKO7n9J8M7K36G48sHrFX
	PapFPX/1JmrxH215YyJoH5bwi7GWYKkqtC13pVKTzvWrhS9Q/4UDIn1SZsCVCXRzzoewA9tnW3W
	BIfKCaTt8czJws4FG7mH11bghYl6f13M/meNis76mH6Hra9s+PqujBAUIjLHk+zzJmMZFRO0ew7
	2gc88yb4Sf1RFDNpBf8hzrooIRqSaPOrPkRcai+OaYaj7N5YFKLuPyAwDoCsCCN/UT5B6ImFS0r
	/FDf0Gn9HrfvAvXrvdA==
X-Received: by 2002:a05:7022:ea46:20b0:1b5:23c0:4f15 with SMTP id a92af1059eb24-1b556918196mr34340099c88.39.1796126329454;
        Tue, 01 Dec 2026 03:58:49 -0800 (PST)
Received: from cantal.lan ([58.136.75.118])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5566c3052sm83957010c88.1.2026.12.01.03.58.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:58:48 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Thorsten Leemhuis <regressions@leemhuis.info>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Alan Stern <stern@rowland.harvard.edu>,
	Matthias Kaehlcke <mka@chromium.org>,
	Johan Hovold <johan@kernel.org>,
	Bastien Nocera <hadess@hadess.net>,
	Arnd Bergmann <arnd@arndb.de>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Douglas Anderson <dianders@chromium.org>,
	Robert Nelson <robertcnelson@gmail.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [PATCH v5 2/2] usb: misc: onboard_usb_dev: don't defer probing after the device is configured
Date: Tue,  1 Dec 2026 18:58:42 +0700
Message-ID: <20261201115842.3173386-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <9a10ba9d-d6b1-4d85-9b38-eb1e2acba09b@leemhuis.info>
References: <cover.1794018128.git.jjc@jclark.com> <e0e60a57c500ffbdb6addc268d41b7dcc4cf6c4a.1794018128.git.jjc@jclark.com> <6c9a5589-914f-4330-b3cc-4ccd7d82fb59@leemhuis.info> <2026120143-earplugs-cyclic-e886@gregkh> <9a10ba9d-d6b1-4d85-9b38-eb1e2acba09b@leemhuis.info>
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

On Tue, Dec 01, 2026 at 12:53:09PM +0100, Thorsten Leemhuis wrote:
> See "On the BeagleY-AI, this results in a probe loop, which has broken
> booting since commit f918e3804498 [...]" quoted above, which is a
> 7.4-rc1 commit.

That's right. The bug in onboard_usb_dev is old, but the regression is
new: the BeagleY-AI boots with 7.3 and stops booting with 7.4-rc1
because of f918e3804498.

Maybe the best solution at this point is to revert f918e3804498.

James
