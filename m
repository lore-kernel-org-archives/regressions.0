Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796325105;
	b=TuQf7NUSWKbMWGJmXtYukeC5yVm+pyKrcFHqCvow+AmPiY0CK/eXufDWOeqzHgVtAok3
	 CMGeUcvZWY1qFudq9DIjMz/ZpSEnwd0xXDgoZk8tq2u9Iv8Y/sGPCfhyDmkmzyEk3J/LD
	 om+KifW9vZWd+0VCr/4K8fkUOueuoqTUtbURkrJHUiJRgqZ3RZm/idvXLMVKrGkHtVA1V
	 HA9QRGHqaQtieocHQPWyiqfXFoxth3ZKbd7M9UMbgWY9+L+DkvC1eu2YC+xuZ5aJ6LmGP
	 b5t5r9jqjqllIOXe1/2q03gamhhaV0E7fX488jHd5wC/5gK08OmSVRsvv+Y+/gCm5/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=15tcmhEVivq1h8Us8KMCJXKXwE8rpChYxnIMPxYH/8A=;
	b=mOmZe3CqDD29j+n7fdpHjrSZJHdnDxYX+/oLSTJaj4/2X+4MTIiRrDTBvk0eT3B9Rv2R
	 G3uQZqBahI32ARR94y2T58UDH8RRVKX9a20wQ+3D725+Eo0Az8h9s6nn/624kVxEcXlN5
	 dFumDA5nWIlLTDYbXVX33IvOXt/Lm5R/wCx8RO5X8GIpJt+RKoJiyjnsR4Y4Xi0yinhhX
	 OturanV4zv5D1fZyBrb0Kfw6IUgCU1UduIcUd6JeCZFVmjKTv2t/palT/vSsxEhJ/D4pA
	 XOvXXR0duo2OQve1WIQ2RXOdN75E3H8nsTi0rJvbq0Vvat8EMSnZfcXGi9yS7Sg0hiA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gcsscVQ5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D02760A2614
	for <regressions@lists.linux.dev>; Thu,  3 Dec 2026 19:11:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D02760A2614
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gcsscVQ5
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-67db763cec7so123683d50.1
        for <regressions@lists.linux.dev>; Thu, 03 Dec 2026 11:11:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796325104; cv=none;
        d=google.com; s=arc-20260327;
        b=NQIKbIlW7f7XVTGHvDj9HYL3XWmOt4knuiNH9sWPYGp+PzRLyTVLsjxzJynj1/u9BJ
         G1YEPkmlCrf/WMYh471R0y+7xIEQkHdC959Q9DM/OS9KH2pgUqFXxR2vHc+wQ0xrFFIp
         pBGc8J2OaTbgdvxo7X5JXGyhN6sxvnB/ou9F03/6VkyZhT/Ly0amydt8O92pu+VkcMQI
         tG6KyrErc4l/Yn/4EEDfA8qMPpMOPsUFUaZEmY8SJn5/1UPoc05Uw/Oe0bwCUY25TAxf
         r769wKjM9/em+vusuoo5bCLhWy0Pug5SRao7gowaU+vtPRev4Ehfh66rjUJhntd1oSRO
         SMtw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=15tcmhEVivq1h8Us8KMCJXKXwE8rpChYxnIMPxYH/8A=;
        fh=zrqAYYW34eTqfMI7uISN1b3jq5aDOoOq6AvlwFa3KV0=;
        b=Ilcp5HcW951omabRrURrL2DGipqM/d6ggafTmM2WUH5M9SR7ZVVbkxjQA6kxRZ8QXW
         w9Y3uAzXkX7lFFqIXDYhQ70UOs1Ewycp0NwC+oNdEGZdMAfj5JooLEsLjxb79gdvIJGq
         LlkGlI47mEFW+E2k3XVaqzHUkXwhh9tl1IqPCBedBiXSoaIdgZ3BF47GUlnjyxw22qO1
         ocpknmmRhCXari6r1itCOxIzyMU+SBLkPOOvCgFsT/1hvrn6qM0hL8PzbTEA5hvAuU5K
         LwKWWl1+/Y8N4ensdeaVJS20dctbLrFH9U0gr5H+kRqrzWL4IOjIEWUFTwFD5VIO0lwT
         gEFg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796325104; x=1796929904; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=15tcmhEVivq1h8Us8KMCJXKXwE8rpChYxnIMPxYH/8A=;
        b=gcsscVQ50UWlhZgXPQlolVOe0XZXXks8phRmHVYm+2EVZPVUWZSmhtJHwf5gEkg3iD
         H7Odnd/XTmxGdqcbv6w4/X0qPZrOKsbm8cxoVP5VykQliX2GNl3WxCgSi6u/NDsXh1Kf
         jqSfUAEWF2fk+mtivU+uxnt5q6p8Y2+xKCtVVdVCnvzXyIrdHf9LvwfO3dC9KWFGWOTT
         B7NclyOIt/cshVzROqzrbzvjPxByVieK+2kMELwNf57OOVVCUlSn3WYxCDtSE8LhLkib
         Fa7TX+icvUHkfVimERCapWAJGqXymMaceJY1fwVfpG3nx63KUtPklTAOXyopzQ258eqa
         PrMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796325104; x=1796929904;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=15tcmhEVivq1h8Us8KMCJXKXwE8rpChYxnIMPxYH/8A=;
        b=n+TXq+xVOx03h0LbLfX68tIvXDqmgzoiBf8UzvEIWmqcXO7zvUdbKDtG3PvaOpvH+2
         fV9YtSXfRlw45qDCOinf6Cp1/xc7xS0dQGqtkRi3DkTrCXU5ykBIpsDMlwauuqBBuGGW
         Bywt35ndMKZGVIFNMb5pz53iYotYyNZ0eYsbanO8di4g1CESaQ6gBGyMOQoKRQtPA+Mp
         wCYe2cwel625MhBddEyV2waRM3rgZbXQELdU6fTQSqCuxyfBpP2Q6xmu8nLPzvKy+Ahk
         AmV0QYe3VyQAkxxjIZEmEiiLAsjuAmIqRLDKG00ENmQbn88/6fOMQxbVFcbKPB/RT+8W
         vYlA==
X-Forwarded-Encrypted: i=1; AL+hErECPzHATBHWWlLZoHq5sIiAxRQsJvIqyaRJJGjLjlOV+93NtMKhiu00JX3k72p7JneQwatV6vDYeCfstg==@lists.linux.dev
X-Gm-Message-State: APuU4Z+xKrkd8+yYGeBJfBu8ZYIJAJrK+XUT+zKPuPe+jdHaaQUSRCz5
	d0EHLfmiOpsGQzN/44Hk7m2FTyoG95iYA2oee0hI56SSwmhDR7fyy4rsCKT28dF3v+wSDVHyytw
	HDGQHKtsDA2kl9bUnGdVnL8Rz0U6Wl7M=
X-Gm-Gg: AZFdTZfD3o6Pnx/RzioD5Rx7LLpvMPFnqvcbi4gL5yjRzSswNF6HBtQe/czMS9dQtHH
	UfICmkVZKxk6ecSoYkp7AB4Xk4r2sWAc5ouRC6D1Ln2GyN/Z5pMfdg3Z2+LpMpwpheU3QaKvNgz
	iUYmBZSwmaHImzT1Ur9OJReXJtUDHMgg1k+L5r8RoiPo/mwOcZgRcoYn9f/WYkivo+lnXgf3kPr
	Zs0Taj/0VGRecFzosTsbS7+YpZ/SafwNxIfmriiFpJoDkBVLlRjxET2Vr1hq+2dP0l6xDs0NCCG
	4dATPzOJxxo0FIXvADmDVJKfzqIffn8uTXTenspq3bFOgGGc/6SGBUC+ZY8mE9/TP6yc7rPBeCK
	qkKHDf+9zm0ozGPCWbb/j86AQDwyvztFP6/IvezXtFwYAfB61iqjG0FFiAaJgepXkCOaI
X-Received: by 2002:a05:690e:440e:b0:679:9ad9:b103 with SMTP id
 956f58d0204a3-67df4505236mr10598309d50.136.1796325103986; Thu, 03 Dec 2026
 11:11:43 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <bug-222253-41252@https.bugzilla.kernel.org/> <CABhMZUVJjeNUwp_yT3kkyk1U+0MNw0_qF=RU39keKnypd9T2YQ@mail.gmail.com>
 <CACpBZmVWnoRCRmvLBTQ2T94NG5Vbyw6wkg5g3crbg1MgpSS6dA@mail.gmail.com>
In-Reply-To: <CACpBZmVWnoRCRmvLBTQ2T94NG5Vbyw6wkg5g3crbg1MgpSS6dA@mail.gmail.com>
From: Kameron Markham <kameron.markham@gmail.com>
Date: Thu, 3 Dec 2026 11:11:32 -0800
X-Gm-Features: Aa3M54qxxGYn5zWfYoMk-8vmJ6yKbLO2MgkrH9bZ-3qswXNDHYjHfWk2raZ8CMY
Message-ID: <CACpBZmXvVzT+9xS72akJm1vxHVO33z0E5f+FRpuvW1qovH9ktQ@mail.gmail.com>
Subject: Re: [Bug 222253] New: Dell PowerEdge R730 resets at boot since v6.15:
 failed disabled ROM BARs trigger PCI realloc, I350 moved
To: regressions@leemhuis.info
Cc: Linux PCI <linux-pci@vger.kernel.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	regressions@lists.linux.dev, 
	Mika Westerberg <mika.westerberg@linux.intel.com>, Mario Limonciello <superm1@kernel.org>, bjorn@helgaas.com
Content-Type: text/plain; charset="UTF-8"

Hi Thorsten,

I'm following up on Bug 222253, the Dell R730 boot regression
between v6.14 and v6.15. Reserving the conflicting 4 KiB range
let stock v6.17 boot on my R730, but the address varies with
the firmware layout. I withdrew my original ROM BAR patch.

There are similar boot-reset reports on two other Dell 13G
models: an XC730xd that resets when igb probes the I350 [1],
and an R630 that logs a machine check on 6.17 [2]. I haven't
verified the same underlying conflict on those machines.

Could you confirm whether this is still being tracked and
point me to whoever should review a platform-specific fix
for the suspected hidden thermal BAR conflict?

https://bugzilla.kernel.org/show_bug.cgi?id=222253

[1] https://forum.proxmox.com/threads/186063/
[2] https://forum.proxmox.com/threads/177201/

Thanks,
Kameron
