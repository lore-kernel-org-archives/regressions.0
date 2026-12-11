Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797030816;
	b=jgz3czqKmh1hiLvj3yslL2Unq5vJn83oYl9x/ZUn+8iLHrhg4n+lGpq1kyT3s8u4qGLt
	 B4+u0qijVHhzjXMB9BLWPU+hCFOaqLcuzbQvMOrIUEJaHF8gspFC69JiGm/Gbq2lmoO6M
	 CnwUwll3073crd3SWcGnrdudiitvPXK2zVpun9gmaNwUvNra379fe969U2Y9LWNE9uanh
	 kAQYViSUIi/0ivmSTZtHB0jKyqJNI98KPGfmUfTHo0Ega8AFNdXkOifuamOz4tMKrXzl1
	 aYpHVo9y7dWlEX0wxOwDD2VBPJx5MaCBEmgYiydmGjFJrsy/kIgvakOCH7W0CdEQSqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797030816;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=PHtd+PWUqK7pJ4NsgFAx1LYjNhirW8I1HpAf/uAzRLA=;
	b=YHqxIA4kbaFS0tLmDn7t1yYtpVti5+8Idk2WPvTq8+JSCe5RyHwXniVpihVIYSx96n+X
	 mfwJJF7vOObvpoltzvZrjPpS0vxh58Y5LhYHx/tsff6fny8TTrZaYlepjJlJroR5aZNcE
	 H9M16O6I02gnqlVc6NHPYbq8W1JUosKDYhz1rAB5XQolWbmYOOI/t/Kz2ZadI6/r3IJ6R
	 nEoiWtYjU2HVRzowT6InqqxAC5v8zbdX9kv06rqBlZUGb83SL4SDudAfTTYr7BXKhZ/YM
	 2I8Z4thJ2lqc1Vkg3YQCy3wYgAA7PCHpWpSEea7XbI/EepV4PXqsimiBT0hGVSo1CZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EZ5bGPPi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44D5F606A31A
	for <regressions@lists.linux.dev>; Fri, 11 Dec 2026 23:13:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44D5F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EZ5bGPPi
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b502b9b702so15850157b3.3
        for <regressions@lists.linux.dev>; Fri, 11 Dec 2026 15:13:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797030815; cv=none;
        d=google.com; s=arc-20260327;
        b=SZhs0h3uumf27EPBtnvpE2Auep3GPyvd1BZmspF0I4ppnvg92PgCdb6/s/pNifIlDS
         DnkGYa0x6t88V8oNJEnpV9Qt5XM8HOi9O5p3ksL2ov165JTFc8elUvS4WDgEwiBf+DUF
         ZMf4nGqYILvJErZXEPyrAoGUUKVLOeLQ9lVenH0JussI6GFf+H5A2od9cozAjdeWl8ol
         nA1EVcg77GKwBAdWXqNkulKhBsVHzWYNps0czOOeXVgxKLr0ehcvyYwAwr1YAMa9lEA+
         lldL5edyYjFRDjSMkyBhw0SZeXZF95hylUvbdLVvB6GJugukpNkNK9On5WN5QcJPfbqX
         GtPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=PHtd+PWUqK7pJ4NsgFAx1LYjNhirW8I1HpAf/uAzRLA=;
        fh=KUwRPFDO5EhkZbNVZB4P3dx9U4Mhbuda/bfYhHav2hQ=;
        b=mBDDa9vsZ3i2LZvJF5CPu9eKT/8gGeGRkkJMcifV2icyOBULj6JmBdFPg/YJVVeQkD
         2Y9eQG4Eff7BnFUcQZefCMM50xNTrW1riix7DcNoWZ7kyrDS9QadX7fbSMLB3n4gFSWR
         jeowGHWe8RN1D3hNJP1jG21bCuhkmoC519MOzEv2DGN5I0rJg72Ojc6ve+ej5BBiGbKL
         hJhcalf48txannNIhN2q/xOGHIuifNRcPhTdfxet77LW9tuGflvFy7PSAdlHkQVILJf5
         UxeRv1plgXNpzCrk7wc0r+K5TmcobcWy6drhtpBgKssbbAo95o+jfGKYfvs/slr8UTY6
         8M9g==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797030815; x=1797635615; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PHtd+PWUqK7pJ4NsgFAx1LYjNhirW8I1HpAf/uAzRLA=;
        b=EZ5bGPPiSOqqhlSBoOVvHDBEwsMDJxieHYV6HzbBE/3iebsgjUxyIFiPLdEFIkzDlS
         V8Rzoij8AvCh3rk5A1uN3Slof1l+56H+aGq19d24Zucsx0742NUsRI+dTqI9OQqzvyfe
         jpYyHVC1jAQfeFUVr4TazV+3gvyNhrdJ6oFHYIworyTIznciALdfLqTRpBM7oJjNLPbT
         k+DJAAKjJmA247wwwHYq9vDnjxpHQfhvRrUJaKKcMxLnDyUSg5jwlAOVTjBV3UUbAOv1
         QX9/EuHVYo8F2HiIf7iWIbbqNYwgQFpELpRvxvrccDibPpcAS2rsYmulc5irSc9ki81n
         ZCrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797030815; x=1797635615;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PHtd+PWUqK7pJ4NsgFAx1LYjNhirW8I1HpAf/uAzRLA=;
        b=rQQYM87MiXAULu/CfWRDZJUK6aNdPeXikH1HwIvb7qNUdFJYlEepxrcNCugxLdGGmS
         fgjbYtbvwjHGl77e2tuNHN2APh7gIzb7ZjlywndR1iwacIMlg3k448AdKYUbecxt/4V4
         qINmKAo8gtKHY7nqghh3Fgj7CeoESUrbOgvKWwOEw2JYM37MTVfcb8sQHwUqiZBjSCCG
         h0dqTxNthmOko9+zERHvkPqbwY5YC1Sq50QJ2pXg4JQHrt9EZ4MlT18INAlxCTqzi3N4
         t9keCO8J+kojlQXvxtVmVjv7pb+CLjcAwREGYugN1+B2z06ybOrEWU16yyIEYzw8NHAG
         PwuA==
X-Forwarded-Encrypted: i=1; AL+hErEIl+XyL2+Wt3THBWtRfFf4VL7uRHRuW0+Re7NFvwrFkfIX5AG1yOW1K9PBWxKnop1Q5l7pqqT3sVJ/hA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHKfSas5t4xG48+p53uwpAuot0gJB5/iJob+50KwKE5kvK6FLbp
	+jdXPZGRJL6UcvdM1kX4e5AQUaC7NlmwzyLRoR4P6w5tXUiWnDsfz2wMfRsO6l9D6TVu7yyjjEz
	B4Iz6UiuApWVrKLkftzrpp9SqSTFi7og=
X-Gm-Gg: AZFdTZdWGMs/yAAjIxifmK9FKYDsCePhyv3JDezbCe8jRICA0ORvqobyKp+tnvOkltB
	ByAKoDybW3G9mweXoOY90pM7vQy9v5o2E68xE7jiTTrVKJlwkIpxWG+RO3hr/hJlqrSTpHrzvLW
	wx69Zu8XsdtmuxjwGBe5GxrBcYyiGmtE9iwZ8+MPRwi/uQrw84dBLY7ER13JqngC1cMdRzd920I
	o/++aIoRIrO+TQ2dyi1wvGN7+bZEzWGhuXIRLt7KyYeyjiHQM32K4jzxRxlof7DBpYkd9yCULqO
	PHw10ef+Nh9l22N5l01RLZ1ZW5j7AsKsBuT2UqgZX6GgtW1B+/AxK9DfTWZSDjUZCNkjxpBmtyq
	+HZSDviQZzfTNVm/Jt4V0ZWLjoCxl2PHFoE9eUA==
X-Received: by 2002:a05:690c:288:b0:8b1:55ea:c6cf with SMTP id
 00721157ae682-8b772737b1cmr729957b3.52.1797030815332; Fri, 11 Dec 2026
 15:13:35 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <CAMmVqTEjaOnCvWHG2PWKeJcFa8Qn9rVhYpSUcw_kv3KmEXP+Ww@mail.gmail.com>
 <CAMmVqTEg=iT5-MqKZpr3iKepk3RZH2qAUQJjB6ihbuFLbxAJBQ@mail.gmail.com> <08c27b53-a8bf-4868-aa12-6648bed1df17@leemhuis.info>
In-Reply-To: <08c27b53-a8bf-4868-aa12-6648bed1df17@leemhuis.info>
From: =?UTF-8?Q?=C5=81ukasz_Sobala?= <lsobala1@gmail.com>
Date: Sat, 12 Dec 2026 00:13:07 +0100
X-Gm-Features: Aa3M54ooXbU4olb9kfoOl9R-AUHOKXf7St4-Z7wcmD31SaLjVDjB4hxEbeVcOU4
Message-ID: <CAMmVqTEmQjsPptUbZ=xc_uxyU3-UjOv_ubA1oxa_vRjWMkJwcQ@mail.gmail.com>
Subject: Re: [REGRESSION] iommu/vt-d: Haswell SATA DMA faults with 2MiB
 superpages, ext4 corruption
To: Thorsten Leemhuis <regressions@leemhuis.info>
Cc: David Woodhouse <dwmw2@infradead.org>, iommu@lists.linux.dev, regressions@lists.linux.dev, 
	Tobias Laas <tobias.laas@posteo.de>, Lu Baolu <baolu.lu@linux.intel.com>, 
	Laurence Oberman <loberman@redhat.com>, =?UTF-8?B?xaBpbW9uIFBvc3DDrWNoYWw=?= <70sp@protonmail.com>
Content-Type: text/plain; charset="UTF-8"

Indeed, the patch solves the problem on this older laptop. I replied
with a Tested-by in that thread:
https://lore.kernel.org/all/52E424E0-407D-40B8-BEB7-B1EBBF504C55@posteo.de/
