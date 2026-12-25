Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798214321;
	b=bEPVCeha1I+ocdQFbPHe8pw+ebQ38QoQuk9mbnQO/AMhiSaJZ58qOgkxo7IqJheooZ4p
	 Yca+RNcGeC7P4dP++K2Bh4f9/yUimWOtCUTQTGBsIszSkK9WOt+ZT/PNedziyrwV3e4sy
	 +EDpSNccr7wq/TgYmdbvlYjBTohC6TXUUajuoj7FRke6O/eu/12wiMaluj7TC7zt9PY7e
	 XDyZAxehJnY259Lh0hJMmEd7hdlimRSW4TqTXVTorQoKO9Nbgc5etmrETY5ZNmxDMf97D
	 LTkbqA0YT06gjx8TCZa/qeENxp5Yf/7nFR45fN+YJl6H89pofE6flauX1RGJLoTTnJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798214321;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=df8wEfCc2qnimFIaPPe/dLghXsXRDuSeQz1SeIwA+cc=;
	b=a2h2F53DQskpw0pcAgEJN8Gb9bQvDfmpCBLVjNE0X7OFYb5VikagCwXeJ/eySGt7pTgO
	 TMKn/+LGmWAjmzu3HtLBsruQgxzfpO+9GpkyhBtDYVfnFFtlY41M7YlqppIXowi4mmTia
	 RE7GGDjgYxBddonqWo81fxBIlHpUSNWPk/EJcbxu8QNtF3uVBSF3oligGWCY2uB6JzYbp
	 J2UICq1EvHWE1BwlmWYnMhC16aPMf+AP6QOEzlFaQwthCt0SS8ERIXJZp2TOLIKfkCBRR
	 k2RwGfQZlmycknx41QibCqqpzFYt/P8cqoK7ySmQ9QxdGRr9xNqEBbUEIVnjGvnBb6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y16RXRO1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1AC8606A320
	for <regressions@lists.linux.dev>; Fri, 25 Dec 2026 15:58:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1AC8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y16RXRO1
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b91030a189so30313697b3.3
        for <regressions@lists.linux.dev>; Fri, 25 Dec 2026 07:58:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798214320; cv=none;
        d=google.com; s=arc-20260327;
        b=Urds0kVdq8hX2rKLyTwv4eGkE333lC3x2b5PiQNPUHc+6lbq3f+c2CE/hfYsOGeUCT
         JLWzLPFACMNawC280oihwMwzU3uRVV0E4jCBSLk3MRMvNk3xWeOo8lXTqTlJlN0HpPlf
         XmN3B6fmj2uYP0Y/J2OwHNpmcPLmTG4bxn2FvmRqtdfa81GORnaHntSnCirvNRogaBp5
         c3xRRa77brHeXuZLG2nN+p7Sh4UoLH0ZzFEH18DBND1g4qLgvImYwMb5zjEii1vhVTKh
         hl7GnEnv13Iky+vVo6n2XuIi4r9PFEuj+CFSrVxXBKpGjfKNrv1+lshCwSTXoWZ6MWEv
         l99g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=df8wEfCc2qnimFIaPPe/dLghXsXRDuSeQz1SeIwA+cc=;
        fh=OTRuJ6L9+ANpp5A4d+HOfoWVgC4loLVvRBCsaSQQJPs=;
        b=PHKpKuTMo4kWUd/N1TFhNjSknu20YJwltC2bh1Htof9p2c0MX6VcLp9VSXFL5ShfGu
         zkzv74dSyQFVqnEpDc0v5OJOJ31AQ4yNOUW70zCzArJ8ebf9/viyYnZ5kxT9Ah5Yv2pz
         zYfFbCTCB99t5OnVAMtQN9pq+gwyKxIlo2qFY20C5AMkRE/Z74P8oiSFOpIi+euOm7/y
         zqELRQwkm/f0swGIWhW4W8VUfrXQipsrdiMToaMnZoKM9rOtpTU9cOumpKsd4Vy3ShOg
         IRlmBG4Eh4LzbYBReslty2NhU9MQbWPrI4jA38ezZs4CwZRckBDnxAEN7jy54X3//Anv
         Gjew==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798214320; x=1798819120; darn=lists.linux.dev;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=df8wEfCc2qnimFIaPPe/dLghXsXRDuSeQz1SeIwA+cc=;
        b=y16RXRO17VPQHQe7VJXE5xgUC5jBgKKOSUTxsi0MhvkpjHYWXtI3EPvjR01PEWkBVU
         tdw0YcAJ3dJKUd4BjR++SyZ5kMc+iGjYNA6Ffnk0sBaDFsmSfiPwHt10bU7AD1p/oUw+
         /L7ADkIlRMb7kJhWouV2AwvTuFJDlTeLlwqekVDI97oVL2+QwcAloYer8lthNrXb41/B
         U68uSVSBj7OrJ5LVhI9+17QynWCyXTIAixhiOlsyI1kREE6JFUXm6P1dd45QZrSTssRD
         A3n1LlHNXG2UOUh2LvytQ6tnJM0urpG46eUFKHterDcJHBenNNYFp9Fw6Tg835dG1Svt
         ptiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798214320; x=1798819120;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=df8wEfCc2qnimFIaPPe/dLghXsXRDuSeQz1SeIwA+cc=;
        b=DbFMclq2fcrobyyF6IlAjAVkv5VlpL/UjdtO4Pv/jsZD9S/ZmbxPSC3m53+BQvvLl8
         s+NqBtnd6vW7uXQBf1LhAZIMU04t5oTcIBDr6OQ7a22B7sVmqhWIn50KhyMe1cczVw/M
         MXdfaGaHQhPhEBobfhiKmO/Nf//38pnbMMOoV4ZCK6WNn8MAXkeuKNbyzqj7OaLlChxr
         mFFD9uQf2rWnbXtPg15slCkJXZ1CrE3KOidtbb2E5xo23HOnsvi1t3qZMoSAyfQgV3OB
         QdML3VBv0IABdegmWHw15IkLKJPriy22jKOLNucIJqEger7o7itpRxjZi2RVCQAU2xFX
         +Sag==
X-Forwarded-Encrypted: i=1; AL+hErGx/9UinZVxIsyJTwGP7REoXD7OMhhn1EetvHTJuKsN2kRdTl+mnk8uDqfBF8DVpQJaxGNvZQMOh4H3fQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGakmmwQtmpYqchY5WlMGeV7biTrjxriz1IQfO5lw1x6whY3Mfv
	BB0quJmcYfNjRs4Jyyi+eFM4G822D3WsGLJ4ByEvSEYTmoKWc/CgOss7llfEngaCmPIv7v+xS2B
	jl4XKRJK+5uUgENlwFgEi5FOdoSpBobE=
X-Gm-Gg: AZFdTZc/+oSmz0Ify3JX+F3odWWO7542owgh9/hZXf2YWFfRDJQaBkqY29bwkP5amXp
	FKNQR+RXHyJoB+aqEc+dTDiKVQ1G0KQEnX5GYT9Bl7/b7sJwC1sAEDZTz9YOHR589c3fqoaIqNK
	WqyFt326YNE7WKc1UO+aQRj1svCM+C2Cq7qh3/+LIV0PYkcu0R27wGwT1Fy8Iq3tIFDiEmIph3J
	aKCuOQjx7KKegFQmhmrIs1vNPb01eeRzyHMga0fgxc7PL0P+wid87fQP5lN8ixNFgJb3ua38jTm
	sIx6c7i2v4Xyq9tq2MsEv5iWNOrdQCE9kiywaLh6w7v69SvSfCamXfhgzVklmnt/C637uirkat7
	F74AzFR5tUN5/h6aU5IQgNv8M/opQLo/htrFaQHYY/8scuX0rzaxjE8hY1OUPhGZGM7fX9wzIrK
	IAWoE=
X-Received: by 2002:a05:690e:b4c:b0:682:8de:51b9 with SMTP id
 956f58d0204a3-6820eb2f759mr3840891d50.32.1798214319789; Fri, 25 Dec 2026
 07:58:39 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Suryansh Sijwali <suryanshss1011@gmail.com>
Date: Fri, 25 Dec 2026 10:58:27 -0500
X-Gm-Features: Aa3M54qQc-EPOMBq-Y1_6Ro2GO-shBR2EoM4RV_sVa6zIFeIfkCYJ0ERBbigyk4
Message-ID: <CADM8ODaABWDSUXcu4n_=d=qGXhm6U51SB37jJZyAp4tOVnd7Lw@mail.gmail.com>
Subject: Re: [REGRESSION] media: adv7180: progressive mode no longer
 programmed in 6.1.y, 6.6.y and 6.12.y
To: stable@vger.kernel.org, regressions@lists.linux.dev, 
	linux-media@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Laurent,

Thanks for the reply, and sorry for any confusion. I only mentioned
Claude to be open about using it, not to ask for credit for it. I have
found the bug and verified the report independently and I included the
Reported-by line for myself, as I do in my other bug reports, so it's
easier for maintainers to credit me if they want to.

This is also not a bot sending out reports on its own. I'm researching
a tool that merges stable updates into vendor kernels, and I came
across this bug while testing it on the Raspberry Pi kernel. I use AI
models to assist with a lot of my work, as is common in software
engineering now, and here Claude helped with the analysis and testing.
I decided to report the bug, and I'll answer any questions about it. I
also understand if there are any reservations about using AI at any
stage.

When you have time to look at the bug itself, I'd like to know if my
explanation of the cause looks right to you. I can send the test setup
if that would help.

Best,
Suryansh
