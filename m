Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798755650;
	b=kF4P7zkTJZCO7wLYrshzH/XXaCREHpR0WEXzduBBIJ+kyM8Tow3SKp8uXyzQE0VvgX9y
	 2afmIo0EPlYjrmL+2ZKv9WxppZVtPj0IASrK8azUETZ7poTsY3/+HFg3yNEJdfOhLVp5d
	 4lWv1G3BMC2sBCi6NZ/p/IJwzIifTVwiiydzF/Xav5X0f2CJ1E3/IB8E/fzanI4eLoW0M
	 y734go7dDqoUQKu27xnnkXEevmrVz7+SpSeTP1cb5xhlPMQu9dfv22gc5D/7Es+r2k8ny
	 XgCe9ihlXWywlJnuyaxEOUkrSsSWM9BQlJFLSEIgVnGG6hpUsqc1t00WTCrX0XnQRFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798755650;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BxOMqfQPoh6dhAwlwLP9/HHnJB6B1F18GAXe4n0nCew=;
	b=yuFko0faTDG8yhxR5cVWIuIiMcMvijIiwhNzvhsLs/nIdll/4R/s52SgjEbrZupgmY3z
	 fqTAsxVzUCL2lQKAYub+wQDZJU1vSnptlFcVAynpAQR9mZRkujkKDyEkkyfYuqy0IMFpL
	 euFuk8NXn7f9iRSCyEdhcNRvvJTNtJ3gyGO3A/bB94hPzk5Od2ndDzgriOhDdDexcobyh
	 hhx4+rXtqPTNgSkOO5YA9WEorCKnsdGSnpy8eVpfzONSjIL6Y7iHAdpqTXgAM9T+/Su50
	 AV0n3J7AD5JGhlxSnAChY/sB+Un72xZm8vYvIGm5W+e404utsxCtjmQTnoR9VAAxHCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PneSlgBK;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 018E3606A683
	for <regressions@lists.linux.dev>; Thu, 31 Dec 2026 22:20:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 018E3606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PneSlgBK
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-70059e4dab6so4337719eaf.3
        for <regressions@lists.linux.dev>; Thu, 31 Dec 2026 14:20:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798755649; x=1799360449; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BxOMqfQPoh6dhAwlwLP9/HHnJB6B1F18GAXe4n0nCew=;
        b=PneSlgBKIF2TFzIRKNPwxcEKip+U6Zd2BbR3E8jJVTJTGemVqzdXvEzxlHTPUyOwYh
         4IuKzjtwP8LfWL/apEDc4cZXAWlYoo/DHAxNjffMFaIAp7qox7HGBxpSQ8qMUs4qlayi
         atFPYXEManUsL+JrwBGOQ9RgU6sp+UU02P3TT4jIN4gw7UosktCASWb0KSz+e8F4ZOwX
         kmaKpdJg1OxIHPMsFA4GJTCo24OWC1gQ895oXAjRsGq5PDja10OeGaOrF6MZrPmPy8wB
         gYFr0kBhnC2r6Go2djAHuIGZ7ZZTXsKzGH6LvqSELhuRCfA3wrNhyz4tcnJxW1Y+SdMb
         yzjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798755649; x=1799360449;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BxOMqfQPoh6dhAwlwLP9/HHnJB6B1F18GAXe4n0nCew=;
        b=no98lgQDp/bfSXqyMZeIsesOiwJNzAzQu8kKpvX8afzrK1QcaKrxo2ITD+CvZHKh5m
         7cABC9jAY7Q99D2LuA5i/AH3iYp49/TpNw0VoquJwN9mVPuFwS5LYleYCiioJ82wOG9P
         yUJuliJQZjgBjG6LfLnH82afsPpejGUReQQG3KwVNkgIs4Z+3iHz5mwcqQDx/DpSjO7O
         noNf5r10AaZ9hbvVVXS3Y1WpErDxTDo3qAipta21CAvbB7+kwpGWtGn2qvnXlhZAIIm2
         CEhur0uacbLg2OY4WarExopyO+VtIXCFMbb6OSirUnqXOCNHdc4aigiRyOiPb3Fo14q7
         H1IQ==
X-Forwarded-Encrypted: i=1; AL+hErFggAkBZmtXWzTClDKnpyA3Yp6mxyD1l3AyjVR+jvSOGCqLoh/OcoJ+uLH0noND3hIbs/KYCxQ37m4XQQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uELaZPfxqCF7cGVCBL2YS0Jtvv1vkYMJWBYCArxGT5woHsYTngS
	DsE7IczOvb86tEeS7lXWUtBfZ054aT8IKkUvgBiinaEOnlsW0YXqagl6
X-Gm-Gg: AZFdTZdu4QVczx63hTDTKEUoBBm/G4IWA4DKEY6y7Q5XRPbRDH4hWLVntwuVSmGlzVp
	3iNY6v8e1LnN8K+DHgLeYHROj+xOPiMa+VET38kmGGnsbYPaGcKv4EmfSxtfGmJ1ckaCnPHjXf+
	dhjGq23RMykT4bgBWE2pgBF/hoVkGOvi/V+Q2mQPGa34WXakNC2D9QwjmsLCYXR4LAaP9xlJta/
	gC9FzZ5pPo2NcL7g0+w/GWZmrI0DZH46VPXHnppQOxDB+F8IjbgOHrdKdSzFmeIGnWpvY9I7rPS
	7O59XT6Z7d7B0TCY26sJhcwOKxtLfQ6tKS6I8Q7OR+ey9khmj3TqNoxqTWLwWwFSdQYmOCSqWMS
	m6DqyiHwkREilSuchgrB/SF/MIAGouyxkx2mUFqPkKfTSava5+jSW3hvHyRUbE1ImdH/B/zJjO2
	KvAwjuZh7WUr4D87e3U37gQC6AjoyZqfdTGGWJdnD++rNHdTMOdXze1MbI8/F0rHelRKNlmLhuc
	8Utz14ZeVq3wBW10kG9vYzFOFpKd9O8ggMVf+tHnbwhW4o87AFROqkspF0K+lkN9vFjNGez+7BZ
	kY4jNWRCs9YHgQgPEUml8QplMI64+6L6IadXeiR80z3HwmObDpwfg+D4hHQ4p8fXVCwvIG6oK1R
	tWkcFcTAP3anGP0CkEw==
X-Received: by 2002:a05:6820:61d:b0:726:f21d:d2fd with SMTP id 006d021491bc7-73ac49a2620mr23786890eaf.19.1798755648935;
        Thu, 31 Dec 2026 14:20:48 -0800 (PST)
Received: from archlinux.lan ([136.34.156.120])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1dbed4sm37097685a34.17.2026.12.31.14.20.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 14:20:48 -0800 (PST)
From: Danish Khateeb <danishkhateeb03@gmail.com>
To: "Serge E . Hallyn" <serge@hallyn.com>
Cc: Paul Moore <paul@paul-moore.com>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	John Johansen <john.johansen@canonical.com>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	=?UTF-8?q?Ondrej=20Mosn=C3=A1=C4=8Dek?= <omosnacek@gmail.com>,
	=?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>,
	Christian Brauner <brauner@kernel.org>,
	Bradley Morgan <bradley.morgan@linux.dev>,
	"Dr . David Alan Gilbert" <linux@treblig.org>,
	Adam Williamson <adamwill@fedoraproject.org>,
	selinux@vger.kernel.org,
	apparmor@lists.ubuntu.com,
	linux-security-module@vger.kernel.org,
	regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] selinux: don't check setfcap when creating a user namespace
Date: Thu, 31 Dec 2026 16:20:45 -0600
Message-ID: <20261231222045.157917-1-danishkhateeb03@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <azbI4ydIgHV3WwhX@hallyn.com>
References: <azbI4ydIgHV3WwhX@hallyn.com>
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

On Thu, Dec 31, 2026 at 03:28:03PM -0600, Serge E. Hallyn wrote:
> I'm curious, what is the goal of this mapping?  Is there a reason why it
> can't use a different uid than 0 for the nested mapping out uid?

It's only there to mount devpts, which needed uid 0 mapped before v4.9.
bwrap --dev still works here without it, so no new API is needed. That uid 0
is just the user's own uid on the host, not host root.

Existing bwrap versions still do this, so the revert is needed either way.

Thanks,
Danish
