Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798195351;
	b=hCfD2TRBQc1E6mcNy2mN0fgE80dQUQ5apsCHCNucsa9jzWSz8OxzKoGG/Bm5qzLy1oQC
	 Q2rCsQ7sdOrsUwHjZfJjgUnAAYvFWmPNzCEWvw5oWKqdvuCqEe1mAkCR3tjuqqSSkFg0q
	 vi8hQEKIfXC6PZOBRTya3C6C8O/57pOeuSy0rs+nghQvdDGOuzwftxUTiYBJGtDOgQ4lg
	 kSjRNSGUoh6gIjHe2n9pewjipmZRDccVt5UplK/w3h62W5c1jxDiUFFx6efp4rQpRIbiw
	 qEUljkcx9eM5SOQUot5qbFzp/smFYhmjZmOtFUqZ2wAybR6qSMi4ETGVUVPxsJ6EVrQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798195351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=sjDzlIN3b/URvHVWPhQ+G6L5KFN1VXcU4MnctxSw1Rw=;
	b=Tws7u/lxpaYTOx6D08Lmo3+R50ll/Hilaj9J8Zef0AkGrDKRd3NWLvdKvMErHm1Lpy0p
	 Y9wG38/vIqqUuNVUAjFg49LueSBInO/brZya4sjSS4nkWNDTeWaD+OOpOljTs1KvSLRHd
	 aZ9Jo5kQe1KeQD0+bVC5VcAq7PaAW+TPBanDLLpRailhIlse9CB+tMVl9wzdOS2yjaI7N
	 2BCxmqPObNziakhilSwRvd6w4M889NXvWKWynErXn0TQJPzGra4eRFdN46gL2o3orkwvk
	 Jib9eiB1HmIEPinYhvsBqVU8KXoYQ79dAuaFYhjlMQSgPeBt/dLIcL7SgBwQfgiF6oA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cD8hMfJp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91048606A31F
	for <regressions@lists.linux.dev>; Fri, 25 Dec 2026 10:42:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91048606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cD8hMfJp
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f76bb5e893so26618835ad.2
        for <regressions@lists.linux.dev>; Fri, 25 Dec 2026 02:42:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798195351; cv=none;
        d=google.com; s=arc-20260327;
        b=FFWgGx0+d58QAfCp1jiFiMKOn+EjYNyGFe6hXOmBUja2dBUNmolPA3+KlIfTKEySYD
         VaqLDfLjZaIhkXUPnZAIOLE0fJf+WM9fCl3xZbiDolM+dk13JSHoGZiEDdpBDrSXxcm/
         EAXBimS+AcyGdWYjw73HCq8KMIrQOKSDtIjJbdLpHsQm+jcLOYFUCF7eICwKeAsDJZCT
         iSrzo2PlS1h5HACAV5gq4iU6A2WbEY3hPVxNqsx6gr2NbHpvVUGcgMz8sAJ5S2HJ4VkQ
         XId77llUJVwZrjV0Ng8BI9oN3MOLyfnQBjl4bMCKMS2+QeNPEinbZz+OTJl8R9HhB3ux
         CltQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=sjDzlIN3b/URvHVWPhQ+G6L5KFN1VXcU4MnctxSw1Rw=;
        fh=xiQFdpqWAnv8fL6C/vW0e0lGmFAJHz2BUPyl05goWJ4=;
        b=PvkWrS7jxnTuQwE2RIcuPlwIYH0s9x6vA/f3XCXv4g2XT07YnBl3p5oFpCL17C5s15
         Pu7NBEB45EUYZPJgwBNtVTirUAn05iBc106OXeaRX79cOmOYKUu94NOd0HJVJiPUE4ty
         ZC3jTgu9SPneq35Lif9CFWPf3g1DB6ra92O9l4BrZrx0ioriHpSOQdEBEFZNcMcq40ba
         CWT2es+l26YenfxaCYt//0J085IWmVicw2BisQoDxeoQGM1S8r5AkrkdK1plxa+Rxjhx
         kMcHdB6E65rlGn5WGnacrNzz5eQgiBJLeQR3RZVqsQ5cgl8tK02QRxjW7tA89I2F9Po/
         S2Vw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798195351; x=1798800151; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sjDzlIN3b/URvHVWPhQ+G6L5KFN1VXcU4MnctxSw1Rw=;
        b=cD8hMfJpc/g6BBWsMJikES2zc+WhSHbVE9kwDA07McdPIqD3Am8s3pPENxxIaZbCk1
         isbe3LEHqlxTXGxrKlSW6TAseXOYGdADHLm1H0QjyR9U3xMkvcy2VMob7Qd30Tu8DwTg
         /JCOzWfVBnRT9pWaCl/h/v1783+HkYaoMfvy9DBMzuNj55/GVbqWhdeIwbrMfcIv+Df/
         omXT+yTQRnm9E04E83El7g1ud2xnQyBw0JJ/0AiD1/hFx+CvRShvQ4HfzL6QkPTvj+aW
         I4AwQZ8NcEGOFWWnewxUjm7xJ4IgXr3UMd0bdA7HHa68ULgGvBpaa6TWis3KYD5RhlC8
         KwoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798195351; x=1798800151;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sjDzlIN3b/URvHVWPhQ+G6L5KFN1VXcU4MnctxSw1Rw=;
        b=f8ilvGlyFhdzlfwNeK7Cqej5RQNNju0oi2cPH2V85MTi/qyXSlgh9BE/q20214Uju+
         5eqs0U//j/BMHy1ZW6xwwx83XiCvVhSQP+8oeB61e55ZBHwh/GYIJxPrVgBb8SAw/xmv
         8FjAiGgBQnnQKI1tkf2+GjSoOYA6dSlN/s4QyIJy6ymIW/rrJNN1QLpAAhxwQinqsVQu
         GPVczAexT3yBXbaitIRzqB6nofGyUWSPasrIvHaUUeBBJCGrHYc6DhAmizGSNGu0tdQ1
         ByTjZnq98a4+a38XMbgPokvMK6nvdzmbV7+heenzhK1P69sl8sjI10MVCPs1ISyZaH1O
         LD4A==
X-Forwarded-Encrypted: i=1; AL+hErE3BrNfnFhD3Ww4RhzO9W7g0SpIqLXKOco+VW0X+TbVjuzxR6pbvnXGBhC8SzgP7CXl3uP01pEZmln2uw==@lists.linux.dev
X-Gm-Message-State: AB4q+uEMAT8nDaWvM3ab2DW69/SfsseDTXtLNKd6yKG999pxv9bRIBJF
	UN3z2wyT6o/rJM/sIORsPIxasVdUNLYyyX2DCUW1CK2il6jz9Y/AbPqNJE/0//6Odrpmr9a4gPz
	fAnMGVhMxOEAxKNzAjNNTcIxGybNCY68=
X-Gm-Gg: AZFdTZcnibAcVoiVppYligvZTogVI/AxM8LCF1nRotLbkWAlxhuid6bVpjXipJ562ZI
	p+TUnJPfIvo1cFxcdKvXI4y7mC8cH/CRhs2MsYRIc0w8N8EaxvAtSGq59IpTrnKA0tbvJ3AEwud
	4dCpe+38ta3q9hBxet3vJR8fd8R7luBR5xQnjQvcnPQNqcEkBRIJ7l9LFwQkDzSFh3sr8FPJGBa
	XRUKPpE1dhGsqBeQ19aIsDb8dw+lbLd8ITJkwN5XRKJHhBXbti9fJN2T9JnAWmqcYog9lafH+uu
	kynRUpBJKFBDQ59QOWCnxkl3tri+eZOnNof1iR3Q0A+VsC2hXTxSJdChjDk+s3I8ITCIkApwg9V
	JdO+4dU4ZQ1Oh8vxtql0o0I9UGCwunPhqW2qzfBG7lCzYYrQPtZSRAspTRwzcO5a4/jMke40e/L
	iN0XfJEUYzJQCMC+zboSr3tneRbAvUh5mCiw==
X-Received: by 2002:a17:902:ea0e:b0:2f0:3c38:9133 with SMTP id
 d9443c01a7336-2f77236efa2mr96059565ad.43.1798195350832; Fri, 25 Dec 2026
 02:42:30 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <6b9ab8fa-b483-46fa-bb93-6940b4b578f7@floating-gate.com>
In-Reply-To: <6b9ab8fa-b483-46fa-bb93-6940b4b578f7@floating-gate.com>
From: Pablo Mazzini <pmazzini@gmail.com>
Date: Fri, 25 Dec 2026 10:42:03 +0000
X-Gm-Features: Aa3M54pJkzZnIFTCzFylSaz0MTqLRHDtLeX_s-GCGkJTIhgrBe9vg5fmhdi3-GY
Message-ID: <CAAxh=jvMzahSh-jYtq942aigQ-JCJwD5c2KFPoHo3UDew+Sj4w@mail.gmail.com>
Subject: Re: [REGRESSION] Linux 7.3.11 boot failure on Radxa Cubie A5E due to
 missing pinctrl fix
To: Kanta Imai <work@floating-gate.com>
Cc: stable@vger.kernel.org, gregkh@linuxfoundation.org, 
	regressions@lists.linux.dev, linux-sunxi@lists.linux.dev, 
	linux-gpio@vger.kernel.org, linusw@kernel.org, sashal@kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, Dec 25, 2026 at 5:36 AM Kanta Imai <work@floating-gate.com> wrote:
> Could e7876aaca263 be reverted in 7.3.y until the corresponding
> pinctrl fix can be backported?

Yes. The three patches of the series need to go together, but only
the DT one was picked for stable, so it is better to revert it.
6.18.y has the same problem (123a453356bc), please revert it there
too.

Thanks for the report and the bisection.
