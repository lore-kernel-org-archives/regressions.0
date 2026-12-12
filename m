Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797085170;
	b=hxmjzMs7NMPFQq0FLA8m+wezL6mHY/4akXKyy2L4cF8jBAoIAhFCeIQjBMkivqNVGdyR
	 IzGAxjSVDDb8puPCLQWQwZs1Duixuu3gzPLAmFODSwY4VoE0L+B0O/nD7wmjJz3y9KE2J
	 kDi7tZqtxiwWZ/tSvUnC42oaeDSsNX4q0uZjdTwveLmEfuiu5pNw6p3uUmXwGZu/B7yX0
	 ljPvswJ3EvUNCeK91/3h9Vpsh72UhItfY4RS4PLgkM0Eo21R+5vVS+Gyzrzkg8t9kb9Jl
	 jbq38rmOb/zDGzWUfVgyrPSG72rQm9eRsfSEPeiNmcOLCTaUiHl7AEDOwy0uC4ZhA/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797085170;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:Subject:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=2Rnppql7v6C9Rns+l+GOtgNZAFEtNjrb6p2Or5Zn8DY=;
	b=ziP7AqMI/3yJBeUhsn5yMAOv7aBxz66wsQZ9OZN8+hSHQ2hZZaft5VSOz3bor1PRBEjo
	 mIOpRJwF1jBAhaqaTnfH1BhQnC/5QbpOPBl8LtpfyURBcnEV06scefIi16aJqZBn2ta51
	 MJlYfGPiXr0lpgzILbdtJiGaevJlxrPRGXLROb+LBoD8fhNrcay9CTnY9d0SXU0Qr5Scj
	 3nQ2X06cNNhPEPG2GRDtpmYxRNYX45lpJSOprs8wDwoevJsoRYF043Gs0Emwb5R5Q4ZvZ
	 AaDnktWzUDURkjWDMbez7a/NLirImQcCvNx5iHA3tPOejf27g+6d0sMeEgaLGyXoPMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="P7iW/vg8";
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E1A7606A31D
	for <regressions@lists.linux.dev>; Sat, 12 Dec 2026 14:19:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E1A7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P7iW/vg8
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so15962115e9.2
        for <regressions@lists.linux.dev>; Sat, 12 Dec 2026 06:19:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797085169; x=1797689969; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2Rnppql7v6C9Rns+l+GOtgNZAFEtNjrb6p2Or5Zn8DY=;
        b=P7iW/vg8+YPyO6wxrdXF/9cV/YLDbO0+XMVvC7S1JSVpdIuLuk3Vpbui0pb0bugz7Z
         j2SC1DvhGBXlRmqr5emVZr1tBuYI4QBKY3WFLyDz749Y59j0RlsPoM2ImIX4uGAYXBQl
         NdZMUHltgVt0XSkTO62DvP61IUdeXaDytqLwoTVm7oE2QzF6ogoIsxUIwfYKPKZIZk4P
         AztNmpmBb/r1cZk9yDLoN5q2FI9k06qvnexjYSdhUuZdKK/mEj34oYxvbt1pNwWmx/3m
         54h6UldmH8PQ/8RervIMpjM2LXysGkKCDYxXEDsUO6o+WQTzc1u/I6ib4SqJb2rXv/f+
         oM2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797085169; x=1797689969;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2Rnppql7v6C9Rns+l+GOtgNZAFEtNjrb6p2Or5Zn8DY=;
        b=WhVxWegPcD3pKoHNA1GrrI1E+yrbJTJEOMVrMj8gUhb/IBlWy87FfNF46mCzbdEwYp
         B27EzEe8Z+1x6CUbcWIjVmWUS6kMBTH82wvp4hOx2020fYIXuABDTElAvVMz7cKpYPG0
         7iaS4tEIEjuJVF7T2teb9QyqaKqzZbKbVeSb6zlnRB42VjXalkNx+X/ue0td4YeHhD0H
         XWd0KjnQGds7089QjHBmZ7hU+bI3P//W14N/ySI31c6XMQzT4UPiN+E6m32IA7Za9YlP
         RLQSDdCNw9nXO8PY0yhBo6vUxo+vjZSvOzQDmt7TTfxWI5npt9elwIHRiGlq+kdJLr5O
         Bttg==
X-Forwarded-Encrypted: i=1; AL+hErGvcbzh2P5Kyzhn9BPjlrS/N5ECoytkQ8MFajSncGykOI2HxW8yxFLb6x0zWYoP2joG8xcOaRSZjv9UpA==@lists.linux.dev
X-Gm-Message-State: APuU4Z9KC0oJlRHtQZRGgm0TPu3o13Xvhoh52CuzZ882d9zjrTMqmYGL
	Rx9lV+r9biFVVRLNBaAAvtc8/g1K2Hy20d1uI88Ac2BnG1C6McqMHZqb
X-Gm-Gg: AZFdTZdtAzDIPOHZSw29njmdEGHC8HXR/kGceFEhawNpajOS7AHv1ijgLEvgCkR6Sgz
	EvBUV4NOdzMbcRYOl5PpvbGuznbozZ85zpw/bqi3eDLyQnWq/7iPqnmo6i98OGqtDslesro5+dH
	oOFrx/+zq6iqNg5o8luCKIrv3cnkx7YIzZmaIWTPZApGUXv3LN7XfWajsxgTIXTHAwp7TsoM/0L
	j2p7rqu30M0Ol79moBoXj+LXKlGB34lODJ9kKPXGm6+gvQVdMfjgVnlcB4vBuy/lhJtik2rh/GT
	NQKep7/Ulmrp4AbelJXtNtFcFt3bqvDYV/eNdm06yu/H1yiYJVHPw86X0K5PMs6+x+wyTVuarn3
	WQZ3w67DOooPd9ffOfvIFmfcXZdEze7V8nGq/gtWIg9M8qY2zz3jaLbgriGBWleAz3TMXiagQ/C
	nRMxA9oFZJk6Y1T1Zh27N/8wcvnm1o30IsNZ8ipJryj+EcpIZzXb2tu7l6L5C3T4s0Tgk5TuWPc
	4Qi2TrFPRIgHeWO4jupGPnWmk0ERsHHaNnvViXzHffp2ilLt6fJTyl2BOzHW2Lgq644Wp3Cv1Nq
	TGlIZboNLdF+ye8fuHTYJQe2ol+fAeM7KXeHmj00SGbWIK4CcKDvOeQxv1Nl
X-Received: by 2002:a05:600c:414c:b0:4bc:3399:c9bb with SMTP id 5b1f17b1804b1-4bc368765fdmr17340875e9.14.1797085168855;
        Sat, 12 Dec 2026 06:19:28 -0800 (PST)
Received: from [192.168.1.88] ([72.255.40.119])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28aeaa8fsm58046005e9.2.2026.12.12.06.19.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 06:19:28 -0800 (PST)
Message-ID: <8d14d0dc-f45c-4c0d-9677-71eb3ff6512a@gmail.com>
Date: Sat, 12 Dec 2026 19:19:24 +0500
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: saadahmedcronos@gmail.com
Cc: dennis@dsine.de, gregkh@linuxfoundation.org,
 mathias.nyman@linux.intel.com, patches@lists.linux.dev, sashal@kernel.org,
 stable@kernel.org, stable@vger.kernel.org, yiyu@yiyuzhou.io,
 linux-usb@vger.kernel.org, regressions@lists.linux.dev,
 michal.pecio@gmail.com
References: <394c5518-a492-4bcb-8ddd-3918505873c3@gmail.com>
Subject: Re: [REGRESSION] v7.3.8: xhci: Xbox-mode switch of GameSir/Zikway,
 2.4G dongle fails with -19, falls back to HID mode
Content-Language: en-US
From: Saad Ahmed <saadahmedcronos@gmail.com>
In-Reply-To: <394c5518-a492-4bcb-8ddd-3918505873c3@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Adding linux-usb, the regressions list, and Michal Pecio, who I
missed on the original report. The full report is here:

https://lore.kernel.org/stable/394c5518-a492-4bcb-8ddd-3918505873c3@gmail.com/

#regzbot introduced: v7.3.7..v7.3.8
#regzbot title: xhci: GameSir/Zikway 2.4G dongle falls back to HID mode (-19) since 6895dbdc19d9

