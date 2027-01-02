Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798895313;
	b=S6NyFsd8jGw7tlbRVxTLbtuGxK6KOxfYQFEOs1An+pJiScdHfAYH3v6Sy1iRJHKLLkfb
	 TTHyCg96BwiPFpcSJghJIahKg1OAF4LNzYRrLmd+DILME6ZMgYDWzg9XJBdZCmp3b/Do/
	 bVhO2k/lP3Uyjb6gKSaAu/Cdqk2ni4OfZ97+oagTApOeLp3Xh1onjGaGglYZapvtAaIX9
	 uvxTHjrO70U6RrIWEOuZatoqbCMCSwE9QtAcNbWiS2Y4tBW6iOhrtadPOmnPb4lOFaAD/
	 klnGMJ5xgI0HbrvMD+oI9AtJ5ww04BCdZLzScEGEPbobg6akG17wVp12dd98IcChw6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798895313;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3mlBhaah3yIJtBv/dSuyLqH7dFbCydTGV8RwY8G722s=;
	b=k/0dDK9KK8yeDDE0BLOJjYwnVruzgCeTHxBRpE0jkEc7HFgmqqGleukS4YYDLDHvihyz
	 RGD0xjDP/+fVK91IX0JCDnPTw6szFN2Dx/yQZ/mzZ56eUGhh1W3wUf64hgQS1hsdRqQ19
	 a5HqrAxl3wPuW41idOeByYw2062uUMYSHULPpOxgtyNN5p9QoZUY0BrzxVEVukK9fNrlJ
	 ddjhEnoj53CeEytFyjZMTvcfJ+rS17lGPiKqqNYHEj+1ucAwqtl9gnf+bezf0w42ILP2Q
	 7HgRxcZCYOZ/H7vJGc5aCz5wDUivzAxm5J/3n4svtyAUdPuVZaRJRlLm8uPBUgH7Vkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WbbPMWiz;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50232606A685
	for <regressions@lists.linux.dev>; Sat,  2 Jan 2027 13:08:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50232606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WbbPMWiz
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-868794f0e21so2108884a34.2
        for <regressions@lists.linux.dev>; Sat, 02 Jan 2027 05:08:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798895312; x=1799500112; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3mlBhaah3yIJtBv/dSuyLqH7dFbCydTGV8RwY8G722s=;
        b=WbbPMWizoQCk3q9DeUqhLT/PElvkJDD3gKyVZntntaFfTDzusK3jrJCul71m75rrK3
         MdjE3k3A+8fapmpfiZrA2JncAcU6CfcSq5M9Eq8MXz7MiQVzXPBaNeB1sHOxH24RDv6O
         9GsC7DZEzdjMvaVbevkjA28crzRHOW/qAx8oPyeKpgSjEyKGKlRWltHHcDYmRKjqxn3D
         WITkPRbOWbBfIf8Xj/Y1w24iTbWpuiSBN2Nj5OA5DGH4gIWtJ6meL5fBvLDhDDc267f2
         iAiTGKkrIrqbpyxOWtiMO1ecUGCh4th+bU6Y30qaojKd9AsMdFQprvZQHm2tPdnS7sfx
         Smlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798895312; x=1799500112;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3mlBhaah3yIJtBv/dSuyLqH7dFbCydTGV8RwY8G722s=;
        b=pLGHGX004J/xyjeia/h5mz0i7TjhiKv+a6f086FqVniO2b2aGhpW5Saus4u4UlOTtn
         kBj2WqW2+30n2n+2j0p9NvJPrbJo2BgXRc4bkBxKGapwX0eJn1xrF63erZiqCWkirB95
         9FoeNV1Gf7stVpDGL4nZgJIFHtExlPPVO6ZkSsVonjKj5wHHWKi8n0wVAOkpJRl8Lyfm
         PD50qtw3e+Md8Xx7K7JUTTOl1eWdQRoGNR2/VlAxn00hrflGJoBeWMpg8K/60qfa4zz6
         fttbqrPssKl23eE7e89NiyVlfp6EBEKNdSLF3VU0cdkReIIRG6YK/LJ3/pdmznM/Swbt
         AkmA==
X-Forwarded-Encrypted: i=1; AL+hErE+IcJRFbBPdr7wq4XEpJoDaf/YjkI6CwMd67sQWe2TiCo/NpgK0fmHLIps12Hx0cX9PkdHGIGFg6zRpA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFrY+P3cx8R1K55CuYWvRNBTEMMfGwmi+4RnnlQfsGhT870vA4n
	UG3FJgW6ZROQbXbZQxVQmGSJUjKGGArnYuotaM1HMCkxir2jN0S7pUsP
X-Gm-Gg: AZFdTZdUv9Txe7NKShV3MtQSK/HWHnwMlUEE+uAw8D/zs51LbAK+BghxiTy4cvSzH+i
	axkPyOVo27Sq31dQh8ROPfb2kqtzbxygDEfURHPe1OSBrP/VKKazXWr5vtLLxNsacK/CmclrBUd
	JlPBVAR5ZiD6XEeatEyIgTASmUe/9kOQsn5N67o4enUZQDLJLvSaKIIk8c2mDjgpY03amkrN/hd
	MD+vaWx63QmyMBEjeY906deVR9bu3lFHhHxi8Z9b9CZZW9mf3ujJphSpxPkH8PBP5i7kXloct1b
	6tlUaR0qn39AlPhlhFzO9n02SLQXBApjOp8aU+ebBOnwOYCFoPBMzbdmE5ODiI4M33FgX+guJ3q
	hPu1wIQrP7utz0mq8FTe3dcA0tyzP7N5RucTPBcggtEg9BXekE9M2TQQ/MpU1RbgpayH/8PS7U5
	O/a8TyJAAEp1O/31e0aEDaQErRm0bOx13GCpX7tdVYOII8M4y6E6iIHe7HH4qmkaIdsU8ixJEEM
	h0tQ7hf/j65FBZHIufBJ2KsJcNaRimmcW/3+pvsz5GM2bPQ6sw1nG2VTGPQLPHx8pJH0eABVWcg
	LnFNIlQabFZw9pLIAoGwWD9MRdgIocTppNszexYPGbWstNZJkt1Hiin+pnM5/D5gGEyLj3mskVS
	HHlV9MH0whEyw3HEm
X-Received: by 2002:a05:6820:4d04:b0:769:1328:bcb0 with SMTP id 006d021491bc7-7691328c710mr1849858eaf.9.1798895312294;
        Sat, 02 Jan 2027 05:08:32 -0800 (PST)
Received: from archlinux.lan ([136.34.156.120])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-75b53e7e1ccsm9429765eaf.14.2027.01.02.05.08.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 05:08:30 -0800 (PST)
From: Danish Khateeb <danishkhateeb03@gmail.com>
To: "Serge E. Hallyn" <serge@hallyn.com>
Cc: Paul Moore <paul@paul-moore.com>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	John Johansen <john.johansen@canonical.com>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	=?UTF-8?q?Ondrej=20Mosn=C3=A1=C4=8Dek?= <omosnacek@gmail.com>,
	=?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>,
	Christian Brauner <brauner@kernel.org>,
	Bradley Morgan <bradley.morgan@linux.dev>,
	"Dr. David Alan Gilbert" <linux@treblig.org>,
	Adam Williamson <adamwill@fedoraproject.org>,
	selinux@vger.kernel.org,
	apparmor@lists.ubuntu.com,
	linux-security-module@vger.kernel.org,
	regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] selinux: don't check setfcap when creating a user namespace
Date: Sat,  2 Jan 2027 07:08:28 -0600
Message-ID: <20270102130828.11726-1-danishkhateeb03@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <azhkhN1K9lxKNysL@hallyn.com>
References: <azhkhN1K9lxKNysL@hallyn.com>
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

On Fri, Jan 01, 2027 at 08:44:20PM -0600, Serge E. Hallyn wrote:
> Did you say 4.9?  As in v4.9, Oct 6 2016?  Is that actually the latest
> kernel under which bwrap needs to map uid 0?

Yes, v4.8 was the last one that needed it.

> But this will only be a problem for bwrap being executed in a domain which
> denies cap_setfcap, like xdm_t.  (right?)

Yes. In Fedora 45, that's 7 of the 114 domains that can create user
namespaces.

> And if you map host uid 0 into a new user namespace, where you get
> cap_setfcap, then you regain that capability.

Not if an LSM denies it, because cap_convert_nscap() asks the LSM again. With
the revert, tasks that SELinux, AppArmor or Landlock deny CAP_SETFCAP can map
uid 0, but still can't write file capabilities there. Tasks that don't have
CAP_SETFCAP at all still can't map it.

Thanks,
Danish
