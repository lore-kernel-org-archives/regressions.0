Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796760644;
	b=S0TTG5J0j6o2ktfZkDMZQxdkwRWtc+4jtFeA7MG+pC+NDvqtYTHrl34cgy0hwt4pjTTw
	 2BpNXMN1cOe2HiNcd1er+h2OOA0JGxFVYagySg9wjh5Z+blzdesv/Db4FzsGkSJmkN5xf
	 td1wVEWCdF0DPjKlbXgGkwkzNSvgi3vueZ6l0XA3fjuGs+qDEcvncyd3MDwKarQctR8AN
	 dQl2xl5B4hbi5atiCBVkf0JQiCw8Mq4FGr76WKYpyIZqwzkZsetu/q2Wt90Tak29TuKLp
	 xkMVtbIGQXl8E/PX9g+CDneIE+uThhLVO/b/QeXmvfUj+N6lvFwvTiOBXlMSWV5+PRg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760644;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=KLRKyY1AiAPXnJvi+/QlrjvGD4HzqMH4inZr7ty7tvA=;
	b=GbXpSHzOZD9t/144Csf87hz/9gUwtV/8gmW5JWJlJX00H74nGr+3FaR5qAd6vX42ejUO
	 jhSxa68+Ap0vbaOvNbpv1q58TSQ4jtMwWLLVhYjIQ2uB2aPxZvrS+ixCKt/jq9Xo3ZhpD
	 X1/o7cR9ltPKXt9ER+7804EUUEvcHUwslaF82ihtvhlmnvigC9igYtXe9aLCHpWSxgsTz
	 B/Laros/LtXXQ1TMIkbVox1aQeMmqqBCeX4EvAADYre4WpAdN+/aPxpZ2CdClXtJ9k2fD
	 SClhcqlYf72mrVzQ8pfG/JZCSLQcaewHJ0w/FyzOuiVKsdeaEbGTXZxKuvBjUMgKq5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Drn5Ts8q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6078E606A32D
	for <regressions@lists.linux.dev>; Tue,  8 Dec 2026 20:10:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6078E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Drn5Ts8q
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-677bc4704cbso11960d50.0
        for <regressions@lists.linux.dev>; Tue, 08 Dec 2026 12:10:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796760643; cv=none;
        d=google.com; s=arc-20260327;
        b=Ot7HRavWetE5/6a4LGvq3EgI2m2VGKCmIlYMWpu61vwebQzGX7ZcRQOUrMsOaE0bUS
         +Y/vNQL8a/2hOFL9I9h0BTeLR71Z+WnpY8Yeak3pRFKrD7n1TQdBBuJ097QwYVfEqqgp
         kTBrNPciOG0H8fOd30INANmM37aziVqE8DjKDNVhT0pOFlylFM31AjN1Xk2MPD0myPGW
         sW3nTMv8zrIGz7X8jO3tJWpmYkQHb816NqciPMOOhBQfoL1ydBjhQoZN7mj6veQep1Cj
         OsURr61jS7cwLMWECo0B9NZQVJC3eRt2yPTNgNadAafqZWup8cGX35bOrOg3V3fjgzeP
         LaMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=KLRKyY1AiAPXnJvi+/QlrjvGD4HzqMH4inZr7ty7tvA=;
        fh=sf22SK+zWchyGt8/XDyiGUtT7WTTgy8tnQKm4vS2kUg=;
        b=roXYJjgRAC805DIApDOT+8B/VHgFp14zDQtkqv6l5uXJ6OrNaxL+euD0x/cE5k3z3i
         wQzj9bso+k8LRUFno9smGdxujQEdF9ncxbYBJidIthEc6z1tN/hRcJcawf0fVMhisGJD
         pWTi83amEeQ81P7IJNeZdKjFrI8ifDlXWSfUTqUIoG1KR8QzPvPlB7D3AxRyAen9u7+x
         YYLLfYIad55ENRsQold56wbJO4t3o6gW1Zcyu/93v9N5Nx1qsZb7PRy2vhZneellQvfU
         NdC6IIuFPQQG2n6Rb/Rsc521f84HWsOEFp2aog/kyj2Bef8k3aPSXng1geIniEbT6dCx
         Y81w==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796760643; x=1797365443; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KLRKyY1AiAPXnJvi+/QlrjvGD4HzqMH4inZr7ty7tvA=;
        b=Drn5Ts8qu/ysre4E66teJtHzTtcXLOnyCqRLUNaXJAdewqzD1ZERalbgCk5QWBu7fI
         meR7nFawy4COkBGtKnsP/xNSBWIR2j8IvS5uK8deYr1Rf1SRO3cX+8B1m90PJbEFL56W
         +3VJPPt8M0mh41nuHSR5G3Rz87PFKM4cbhxzblOip7Xws0wkEPo1Kp2cIf3XR40T5Euc
         49lZTrUB1lQsQ6OF5sH41dUdKXnRnV98R5MKctQggQfjOs/iLHs73+R2sChbSNB7F6+v
         gp88zjYzOk/3WcFQ98r7fkJ/BO01E8m24tZ0lN2h1qSZJFRr15c/RC9JeOkQ0xFRQ6e/
         CQ2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796760643; x=1797365443;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KLRKyY1AiAPXnJvi+/QlrjvGD4HzqMH4inZr7ty7tvA=;
        b=xLtnkzDz1sBLBs1Pm5jtBvdZ+ycIOSdxOhnPc21Wtax22XhQoyZGt/N6t2htfiQBrg
         lBX0Xgp1XMo/1XAUZzAKcM0OdGiy1fnaxeUcCW7P30emARLAUFgWm2emdZ9IkF++k6j/
         Fv0rN9iFpcW7r4SpEQtC4kGMJSw0MRdewtJrNINT0SjBg278BIycw3kr7NW3CoL2OCTQ
         HJcSkpkLAJZDZ6/PPjrXHsYj5lokhVS7TW7297SKVmV6GzdiN2E3Ihn6ONSqm7BrfEKe
         2raMO01Y0wv7kW+4lnoCoijj6nogfdYcDpRCPWZRUfH0orzfDcim6EshpArbnGj5aZfR
         QzNA==
X-Forwarded-Encrypted: i=1; AL+hErHbXMCw89kCHs8f3RfcGFpW5dEEa1h59P3If1AxyFqGxID85GF76TSrM86jQqcGY1g3T+yGYBoRsfXURQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uEhEoPJMbshR+6PAkN3b4LbMqq86fNOm2OHgtKr4mh3PTBbbVHe
	10QsDewJ7+4DbVLMHZr0XiUQQbCNpNjWLw1nLYuJKTbsLYqd6ToFsJZx20IYNLShPyUWvAQpYlz
	6wBSbls+pDUECFgEou5gsD4WWGy+0YiU=
X-Gm-Gg: AZFdTZcNdjyIwxu+Vbea/d5UZJPDMXtyxX5uE/F7fazOlINCaSuBZjCO4UqXL/G6ypp
	Oc5kroCBrXdqF1sw35Xa4JeeoIGa2dSCekxSMG1dmhorw8ECB/CrYQ5AJQ5k4qAUe+yC4DAUqJF
	oJXfgT6CQN5g9JvgZcOaowDEStnd2QZOrkYe//zdl+ieqZD6Rw5TeUG2cDrS+/0RduMkCWjd4BV
	AWsOFek22oD8DSmOQ4ltDlfSmyAQ3d/6sDBTJXkNAPkHK929WG3kwBS/BOUkaPn9rH3JItxI3w6
	6YQhIZYDLI0Z8h14cn9lWS6AqqgZ0iVagPd4CbEQahTIgapKqb4UbSB/EQcqEbY4sDc8lpd+8s5
	MHzxkp9kJsP/k7IMsQpU/gOi5lXNnHCXU8y9Ppdm86cgSUGT2odOMKGdD/Vo=
X-Received: by 2002:a05:690e:80b:20b0:67e:4603:e7c9 with SMTP id
 956f58d0204a3-6802db2e7ccmr40982d50.74.1796760643435; Tue, 08 Dec 2026
 12:10:43 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?B?RWZlIGF0YSBHw7xs?= <efeataguljob@gmail.com>
Date: Tue, 8 Dec 2026 23:10:30 +0300
X-Gm-Features: Aa3M54p6PhKdanBuUZ9sJiw9G4uhqrak6yT0hakMhVvd8aTYyPPDVM9omC2dlk4
Message-ID: <CAN6aPnzv5aWtwwczjnOYEGuoCXLkZ1y89Pz9Saqh5bbowz=iGg@mail.gmail.com>
Subject: Re: [BUG] KHO handover hangs when memmap reserves PMEM
To: chris.bainbridge@canonical.com
Cc: rppt@kernel.org, pasha.tatashin@soleen.com, jasonmiu@google.com, 
	pratyush@kernel.org, graf@amazon.com, ran.xiaokai@zte.com.cn, 
	regressions@lists.linux.dev, linux-kernel@vger.kernel.org, 
	kexec@lists.infradead.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"

Hi Chris,

I saw that Ubuntu 26.10 disabled KHO by default as a workaround.
Has the upstream handover hang with memmap= been fixed, or is anyone
working on it? I'd like to check whether it still occurs on current
mainline.

Thanks,
Efe
