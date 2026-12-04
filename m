Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796342693;
	b=46w0+j4CrEWvb45wWWz29o+8p29U0+WY9pUcLs/vKUr+8KmlftlzE+ZjEQAVD414p8kV
	 7pCUo4mn4B0kZ2YqbpLxzVRGcDwNfhTDZ++Z8C4R6jI+yNJDpOAOZs/2XdK8GvSwk54Nc
	 oxI3CHr3Vnc3l5VvAUomuP4cVeKOwtgw7eT8Ppoa/MOiJDntspfE9MsB2zBUfH6eCm4WN
	 PTVhNV2/eEBG7Q7l3BqUOb+u711sheRV/gNYzvH+d6biiOo0BWFb+bI5WTA17r5/JKHrH
	 cUAwJHAYkzY0lEJmc/gve1R4fGrlvikUc0J5zBJyRmz/7WQwXuAavdY0mHn2329s5qQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=esgWOJjayzQLIORXu5M7hiYj6AR4O7dE2zhjOhRHhqI=;
	b=Cyt35FlbijL0jXmOvYV9PrQ+SaX0TzsmRPwjuo1eMjsLph5M1puTKUu9sgsiOwC7diwF
	 2ugRbLQP2HHxqOPVd2sboH1+dNPyLBaqUTbkCbR4r5IhFLalIOxMRo7YWv+Mf9Rb9ULMH
	 Bf2LzfQyfKH5JmYvoP/Kg6gVXhB83PZlBZwaeLn3KPGL5AYpjZHq2yMMFcO9vOvKJpoCv
	 gJMbueZuEWSUYBx644eSi+wL0ss8Xv+0/Q4Zk8evWSglHizeX1wFmZeb/EzcYTpLE6paS
	 TC3PKp+XgY05u4/gqGXp8DfTcr1qqA7e+mGQBrwl7SoR3maUHAjkB+ekpjXnMcXyzbA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kzRMC6wt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AD92606A32D
	for <regressions@lists.linux.dev>; Fri,  4 Dec 2026 00:04:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AD92606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kzRMC6wt
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-67db5e13b0cso422995d50.3
        for <regressions@lists.linux.dev>; Thu, 03 Dec 2026 16:04:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796342691; cv=none;
        d=google.com; s=arc-20260327;
        b=dq7VI3PmPinxGT5BDjkDKZ2XZ0S9LR3hC9GJ7pXt14KcL7RMl23JNXQsluasUyVZMT
         kBFQ4nmVBotq85asyznpJBU0JQkb7ugI8NFlNiLNBSZsHkvhsqQ7OSoLwNG5yneWPBA/
         leyyT378295unxmlZ5UqQxDXhzssoz0SnNBncikd6SCIEywbnpZ1uIkQNqtpZELAv21i
         ItFQfOxY637Po6dTVcj7uMvkrQgUlmcriTYMwsN8ALwt5W519ltasAp9OqmqM1IkGPmi
         1qOrEDykOWD2N3EGm8rxSYxKmqdFSOg5rd+sOWoGjmaKSSe2vsf2raR79A+kXfCaa0Wr
         B/nA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=esgWOJjayzQLIORXu5M7hiYj6AR4O7dE2zhjOhRHhqI=;
        fh=JOE2FtQ/KPFuNXYjtIBYWUXURwFX03msq+UdGqJKbDc=;
        b=ivUIAaDG80+SZuIvXRxdMOegYMNPdZfq3BPIb/+R5J7g7ablMMdTC8NZfzYSJYs6K3
         r3fzNqCwASdXOCSJzqzCTjS/zcPpY7couwGjnbeT696T7emUaxn1+x8hkWfgdyEhb7Fo
         FjkFzcXfQGjfzQ/tVyQWusb7FWyeObgTP0FLLICunJx/myWUy41H/rCQG/uUuTBvPsJj
         YXmftpqVT3mO79mTO0XRyZ+47wQbGcLPvLzQgLpeAlznZfdnYqBT1twPOiI5NYCX573F
         K/rzRfnwNJ/w//wrQIZlnckrFgv7BJAsmja4uyGn4tm26yEHNiVRWuLPKyr7W7SEkt7g
         FHxg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796342691; x=1796947491; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=esgWOJjayzQLIORXu5M7hiYj6AR4O7dE2zhjOhRHhqI=;
        b=kzRMC6wtrni1ufONfe4+HMsbQ1YdXgu3+nhzBXcrhJVWyQMoKF1htI6WMnN56rpI43
         yZA3OL56/DUxsstjrqXo+BkCBhV8FmXWGQSEjlLQT3NhcOLZaQHIIvf1tENIk0I/HDjG
         oGLXW0FUUqiUyp7+X0FltUrhd11Jxo089Ht7gZXCNP2pO/RLxp/H64+dzuaBS0FaWW6t
         9pXiyKxRYPQcaWY6Uxt6IyphKF9VPbi3M/S1U1XOSubOOhyfLMr1w3s4ZF3UfmfaiIUT
         WOC6FIDxwymqzxlB+vhWQSH7UkIbvf33pLVFSy11rWgHteAUyUvOzhdxTH+pS+SM4TGU
         5QXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796342691; x=1796947491;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=esgWOJjayzQLIORXu5M7hiYj6AR4O7dE2zhjOhRHhqI=;
        b=U/RJf04UuQxA/yc4LWGYPYLz46IaEL0ZCmiW3VkIT2KXM41f68+ZlbnxhU50l80SOc
         ySEkjdcKb8O2LZCLNlvRfohimsq4wkS0NWsTvtXhc7decys6V/t4or4HpyBRScvDG7zk
         0liLhXYheeTU724eZnSO8Aicxy9ZSsqbTkJd1NYMHwkcpOMcu/Gqv44oBXsgzzgCbfvL
         oOE86vnDXEkfJJM6YaoiLaRNAuuR3IoFX5ebNcP1kmcAbceih2v/2AK5Z49Nb3tGwvch
         y1F65GZl4rAXsZFXT2oCSYqCtvLN77nG/MyLUAAElV0PjAtxd2vuidA+akKm2x+iZisy
         f1oQ==
X-Forwarded-Encrypted: i=1; AL+hErEHOhvjjQbnHm6/41sxkMZdTyw/vxAES+eAAd8CpcAHcvwHFTcoyAHk0fn9FHBRbUWqHNuKwjYa3JUNpg==@lists.linux.dev
X-Gm-Message-State: APuU4Z+0xxBbO2OLIkrF0rgokNQx4G1JZPOoPusSa9fvVxFCwvniHhTw
	J7sSIYZZHPCicQ/gM0Llz40n3WRAO+nkeQ/roGODSnqqkqgnzu8ENkBGE8KkBm2CvQE2Huu1CD5
	jhX8Z8DmYPTKPrlADlymm7dcYIyHzOoY=
X-Gm-Gg: AZFdTZeQNoJQzzQveYit6Xztkl7CAnJhq0guftQEkAzkny2jdwOGsaIlwlaeQjmnm7B
	uCLsXI57YA6/4PagU39/q+RYQg5LMVzqxMauBEWbPU9bPSyOKNeyrdNNxlB1K81vnPssOafqgKk
	Hv85bAC5WwQgIBZ+3IxBS6LblFZICkbE7Uz+IICKj/mSb0cAOv35Ut8LH7AeEoCIBtuG3/jefmF
	h+aEi/1zrto4PgTZJ7lvKPwqGacNoDFu3U+7Y6QK0CoLO6beYSBVoIvJMpl6qIrF3+5j7sXfA07
	NQuyy0/EtkoR/1fRkLgFZK7sMs6BbLtlx/SR18qLCQKIrRy/D9gO1Qh1DWvLKyNmecGdSAvKN0F
	LuuRAt4eGbklyC47zC5dRD4aaTo5R9oPcl+b5AgzS/5AEfSdJiITVWLUACKCRw/hOR8l5
X-Received: by 2002:a05:690e:11cb:b0:67d:a3f0:7dac with SMTP id
 956f58d0204a3-67f6a41001dmr186388d50.14.1796342690915; Thu, 03 Dec 2026
 16:04:50 -0800 (PST)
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
 <CACpBZmXvVzT+9xS72akJm1vxHVO33z0E5f+FRpuvW1qovH9ktQ@mail.gmail.com>
 <0ec60b70-1140-4028-82fa-664463efa6d8@kernel.org> <CACpBZmVZOZ8aP8GXTGbk2mNqPaL37wgviUHQ9n8WX5RRiGRasg@mail.gmail.com>
 <723687f0-969a-45b0-83fc-fbfceca4e451@kernel.org> <CACpBZmUnb_ZV0WxnwwWhfkkv+JcSfNuz8=OGcrcANHPkA4cOng@mail.gmail.com>
 <db94e266-467e-41a9-bad7-1b541641ac1d@kernel.org>
In-Reply-To: <db94e266-467e-41a9-bad7-1b541641ac1d@kernel.org>
From: Kameron Markham <kameron.markham@gmail.com>
Date: Thu, 3 Dec 2026 16:04:39 -0800
X-Gm-Features: Aa3M54oipMgmqjkT3wNgLp_Yfgdje6gJsYP708KaOJg8zeozwh6XQZoqXh9cjVo
Message-ID: <CACpBZmWMpv+Uf0BfWAGsKWAfKWf-Og_OaOTujA1=F-5DH_peAw@mail.gmail.com>
Subject: Re: [Bug 222253] New: Dell PowerEdge R730 resets at boot since v6.15:
 failed disabled ROM BARs trigger PCI realloc, I350 moved
To: Mario Limonciello <superm1@kernel.org>
Cc: regressions@leemhuis.info, Linux PCI <linux-pci@vger.kernel.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	regressions@lists.linux.dev, 
	Mika Westerberg <mika.westerberg@linux.intel.com>, bjorn@helgaas.com
Content-Type: text/plain; charset="UTF-8"

Hi Mario,

> Right - but my point was that it fixes the reset you were seeing by
> arranging resources better.

Agreed, with the default layout it does.

> Please draft your proposed quirk for sharing and we can potentially roll
> it into Ilpo's series.

Done, posted as an RFC on top of superm1/genoa-mess:

https://lore.kernel.org/r/20261203-wellsburg-tbar-rfc-v1-1-ef8035ff69cc@gmail.com

It reserves the hidden TBARB range early on the Wellsburg LPC bridge.
On the R730 it boots in both BIOS configurations, and with
pci=resource_alignment=21@pci:8086:1521 it keeps the I350 off the
hidden range where the branch alone resets.

Thanks,
Kameron
