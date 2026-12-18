Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596652;
	b=JHKAIffdLt/FHa9qiNjmGSZgFTS9FAFURo1O/OLAA8AFi9MQ/U9bUsNmVt+XEzUo5byV
	 LF2SLu+lT9XTibjxz5vbF9xXNoErKm59pQUEL6JH0YL6B0kbNjoCNemW+nLxd8KVJzhwN
	 4ojUTEtbKGeAtS4aefneKBrJyF66HDiaBQRLzCqfAc4rCKRN471bc7qLaJbMDPfguD6vN
	 KH+N5J53bvkELBOCoZN/e9yQUG+1/+OeDh5WtzXQXFQXzG1n7/35vKjSx4KFeRgh51fYi
	 GIC6MeMkSbH8dra/XJUKZppjuydhv/eMk+QQKUy2CqfHFOvN//VGC39xolAFjbs4JXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596652;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=NxCo/1+VyYe56TlBqLbj3Fc9OKui3UgIxWrSyryq4bM=;
	b=Jj+ItaA7vIjlUjnVwDjxODNpV/XD6586MjGhpgyHO7p0Jba5drPnk70vOs3gp2Df+Bwg
	 u+PrP4yNg3DenNQiyWLjQEYMyfMPeLwlyf1CSqmTiQOnS8dH7LRpYEcVp8ZlqYoIOkq4z
	 O1AWq6/HVQg9wg7OD6jOsYPhNnWFC8PIDJj1zpOxA0pYWdwqiNqI0PMSMgBFkM1f3gSl1
	 +N+tRwB2EdcSJB+2UHo92mHFuy/t/JpaFpBmPUtWBjX8qMOsXO5Zids5TbWIMi7BSoOuv
	 zzluif/pWvpFmR5Ou3WInKZ7qsNXoeqafgILOLslvM1HQUHJZkqGJ4mfFiZ2c5Kc0dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BkwjQEHb;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACF3E606A32E
	for <regressions@lists.linux.dev>; Fri, 18 Dec 2026 12:24:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACF3E606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BkwjQEHb
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso2412173a12.2
        for <regressions@lists.linux.dev>; Fri, 18 Dec 2026 04:24:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797596650; x=1798201450; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NxCo/1+VyYe56TlBqLbj3Fc9OKui3UgIxWrSyryq4bM=;
        b=BkwjQEHbNXTWQV+9/JUbFQp25ddZR1XRbBedqogZQRpqjz14RDlKTmV9dWpFeoi97Q
         bQqk/Ux3qECM1Bo/sA+ilatmJFgAaq1K5gslA0cTyd4Xd9IYtaJOsfEb3IWgiXRIng1+
         kNAM4ZM8WRkD53f3Lu0PVBcS5kc2bgE9AmUp3QDJdLjTyXiLs94B0KVPQQtv6Sb7yXh8
         86PO5TECLzkk0eEmaJpWtoIKVpEHoYJBHqZXJ1hB7AYXm/lmz/8MjC6UR0a/NFObRI9D
         auSPknd42MwGmueD2pmCfnjegFJdXBX0cjHVbkq9QdMNs2t+rbUj6kpa2H73puoE8mdP
         6ROg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596650; x=1798201450;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NxCo/1+VyYe56TlBqLbj3Fc9OKui3UgIxWrSyryq4bM=;
        b=wHic1FmWU178l9XcmC5bPKd9LpybEp6h7/uq4pbhC3Q3kxe0j9dfL/nrs29E2SBOqk
         G8+qJCU37EbGfo9/Xz8ZpO0iBjESHVGHwJbatmhS3UEpr81vNgomwzsmfA7W9GLumhF0
         WUmxMVkDQ9wTpyGbqg+uFec86V32J/eNOhuwr/Yo07dl3rdEE5YZguY6YiZ4LuUhJpQw
         YePY+EWd1G6TJqduNkvxH7LBYe9xCB5ESN2cU1GR76zX4A4ZBWzi+YiwqggjcmBpShCc
         MCGTaaXU4qdw0w+dqjozJA04YvbeLErbIAU2gVaS905+rl8UzK0vumnrZQNiErpTAZS2
         vjHA==
X-Forwarded-Encrypted: i=1; AL+hErHEMKHucTvEZsNtG64UjMEgMwZV395uio7THGdhJCDgd1Mk4Chk2QSGUqB3u8oqQR5jrrKNXTEUN1P73Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uHTkFEFOplAzX6yaNJfOG2zDD3i5vZoOVs+UntNkqARlDZfJOK2
	14T3S7+ufnaQm9+DEXV7DtkIMpPImWZLzGyauYsOP+1txpjruAxxqb/n
X-Gm-Gg: AZFdTZeyJdkAKnNsPszJ/mGYDAbgP+2GWwpvXInYHcuMfmGOAJGqLY404LLxjWUySUb
	j4A4Tqi++BdxwDYwtYkOL7Zf8BkDd2FN6xvaH2i1E04WnhsEiBM62QM9btxqJhN40UTkbMKzD4a
	cIfPUhAadlZQ4Rnt3tbw2PN1B2RkGt0WHHlGDpAMzK0s3ghGixMswNif3OXh3BrKeBJooNVJoiv
	+SsxXGzDSzxcECs7xmZa+6nSfl4yAL4AVTbHYvVoHtxBxemT53X9kGIEsusunBCGRuHKE2AP3KX
	EnCzj5glJkv22b0xtqfCh47i6g2VWQ3NfnPTKHlSZJ6KEh44DXCBNA1cwwiFFCGv1nWQ3S72eHH
	Rx4x9hsqr9aWUeRVwNodsmbbLKl62LckOnlRKxV/nSYYR/Q29623FrfXzWLROnDc1V6z7R1J0gY
	GSqsMSP6v5U62BZqZAuCb281vaklMM3o8U2RzR1FRGkzR9zvctvVYZQjP1gYP8yLOMKlxuyTyVp
	JFTYIBxn8C0g7bjtZBrRVggeN+K/u94xjcTE9Foqd0xKmGuW+IIQrlLW7mvw9gi4Dz2b9Xpi5cs
	4eHukzKFyQQuaW3FXmDgO2cSozt+dinHwXkskmBn8OcuywUgMgq6OoElmn1dD6Ml
X-Received: by 2002:a05:6402:13d0:b0:6c5:93f7:418 with SMTP id 4fb4d7f45d1cf-6cb344db77amr3316330a12.12.1797596649894;
        Fri, 18 Dec 2026 04:24:09 -0800 (PST)
Received: from foxbook (bfe188.neoplus.adsl.tpnet.pl. [83.28.42.188])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb639015a1sm14404886f8f.25.2026.12.18.04.24.09
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Fri, 18 Dec 2026 04:24:09 -0800 (PST)
Date: Fri, 18 Dec 2026 13:24:16 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Mathias Nyman <mathias.nyman@linux.intel.com>, stable@vger.kernel.org
Cc: Andriy Nesterenko <nesterenko.andre@gmail.com>,
 linux-usb@vger.kernel.org, regressions@lists.linux.dev, superm1@kernel.org,
 leungantoine@gmail.com
Subject: Re: [REGRESSION] Sony VAIO SVP13215PXB hangs at xHCI handoff on
 6.18.67
Message-ID: <20261218132416.45c72c1c.michal.pecio@gmail.com>
In-Reply-To: <c073fdd2-478a-4a2d-8186-586d9f05d7df@linux.intel.com>
References: <CAKt-kUCh+y9BeCnUE0S7j8kk9BFifVHUd-7kBRrbyGvhhxu57Q@mail.gmail.com>
	<20261217164910.7e56bb68.michal.pecio@gmail.com>
	<c073fdd2-478a-4a2d-8186-586d9f05d7df@linux.intel.com>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri, 18 Dec 2026 00:46:19 +0200, Mathias Nyman wrote:
> 555040535119 "usb: pci-quirks: always assert xHCI OS ownership" is
> the likely cause
> 
> After that change we write the xHC OS owned bit, and poll for BIOS
> owned bit to clear on many systems that didn't do it previously.
> 
> It may skip the usb_enable_intel_xhci_ports() call if polling
> for the xHCI BIOS owned bit to clear fails with -ENODEV.

ENODEV bailout is a very recent addition, not present in 6.12.121.

This has to be something else - a BIOS or HW bug, or other patch.
The revert is in usb-next now so we will know in a few weeks.

Regards,
Michal
