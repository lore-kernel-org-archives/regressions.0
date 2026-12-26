Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254892;
	b=me2ajmnxmAmbrOS6WI9qrFbMP2h6kOrtiws/oAT8q6AINJ8wrz6VV1LJCRLf4HrJLCyY
	 stB62FmgPN8X0wvC5FUmu7BkCXf+cMnvFI2aF/6xoFHeL2t6z9lx1MGuT6cpGwSJoobpJ
	 fnvmAdMgqu9AL/Gmre2Ztt7hbdUwws0YuWC3KTJdoR9bENBdl1+5+X97w1M5qJbbMWYcg
	 V8puIA2s5wAq2Tt+UCijTDEaevXvJm4mGjhYe+4Pq3grpX8bf57Q/BGUi/B121KqFfwAb
	 kaWr/GxcpShYqoAdmaGML3z/PPLihSjIb2VY22rylZmcb4tHZHL5mAMNNWNZRzf/82Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254892;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=NUVriGP++Y4AZm44SPepjcombGHwz1t2eeiWdpebgwo=;
	b=wQNpoBxnQB0OqWkHNY5+JQ6Obvqec4VUMSRDPN21gSnXhoTJHRh1wqiBJwlhMehsekr0
	 ql4AwJerms0vUtdf0X4kMSd4CtjkYuV36FgQLWK3PbTqaF6P05sIGVrD0PcIlye+sLtP2
	 q+M7977iRUumR8xZA9dvUWm5rPerflqr8Yh74MeAWBw7clmnL6F97LAJON6QtPYfO/VUZ
	 Oj2sYM+RJZouBDqdT5kjOrWQXccB6cmz7oV5WQaU8vk9Z1pbUZuJWOhydVfiqGUb9nlov
	 n7Z73/h8EdMWmZJO7UuBciXdzvHXemWMCnfawARoIq/xVpBxwX6jfvlEAryzrKxM5+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qfgrz1UQ;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BF8D606A321
	for <regressions@lists.linux.dev>; Sat, 26 Dec 2026 03:14:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BF8D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qfgrz1UQ
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f76bb5e893so29952215ad.2
        for <regressions@lists.linux.dev>; Fri, 25 Dec 2026 19:14:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798254891; x=1798859691; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NUVriGP++Y4AZm44SPepjcombGHwz1t2eeiWdpebgwo=;
        b=Qfgrz1UQxG/hjqeVpfu8i3a2xASalkQDOWd6qKFJ9/MlbqnxdwlWM/b1IfBOxTga8a
         aqtVSg/R6S86RblILvFMiemzato4GUKFdVnQxLF5ofFrQm7LMfwWon4+iE66aZC/BAw3
         oYQJepBkKHM2XdgHMsMd+m5iF9PIfVDXDjkN+g41dE/o2qvqgq6mgjqj+zmEmaSWzQ3n
         pP7Z1aCJhqMtCWWBlLxYU/WTuMrgEp9bATEVp8O8tT92xtbl13NIJoW2TX+KwlzJ1DIQ
         LBbV4fzoAgmA9FGnYNfhNodXGcWFnjyAlZ3MtaSsboPMQletyekt1D0sw8K9GocRz/rx
         DUIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254891; x=1798859691;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NUVriGP++Y4AZm44SPepjcombGHwz1t2eeiWdpebgwo=;
        b=zUtvXOWSpawvk3mdzqJbn7VIvO1hQSJp9Lsu+eCAht4N0u2LCtTYesgj3iJH8cAwJy
         fRV82GK3u0fMvXtkTTj1spvQ9OksTwm4to9U8MYjeDgHIydhFS2+g8x7mHhNPNYiIx9h
         eKIPDsA6bkmaaFO2+m53S69fYnYmm76MPrAIAG+Rm8rbMrT8v3gvt2JcKz/572+62swN
         uf5lQE0SFPQoUJAyyhZZGSIK2CdXsV5y/dduc/qmm2MttIXDJDaCVdrjAkHqCEyMqkZv
         pHEAaXqA/AAECiy/eGcD/a0Uslx39oSp1yTg7a/yVUEW7xohyVOWaJXu9yaYk1q//wD8
         GKHA==
X-Forwarded-Encrypted: i=1; AL+hErF4ZBVvapdReKGzPxUmoke7ySSxRxHwM1j9qCbJ87kOmE7xeA1I3WGVEAptmwRl6mEQJHaA2b1H6txN5g==@lists.linux.dev
X-Gm-Message-State: AB4q+uHP/CuifuWs8evF+n+rGDG/V7PzXaWaOqvLEE3kC7X6UKGdggjt
	R/xucTz8mgBrPXL/MK8NG/M72N44j1ZltLzeGrKfcQpYPBdAw2Z7JjOi
X-Gm-Gg: AZFdTZfuOueJnqKHnctH2FeEsxLxy5f66OdhiXh+SC35pEO6OykhKTPnv9wqx1S9lhg
	jcoNJ+CPW8T05t44qLu07XoMmA1A6HQWiwIsNaIvcESUMz1yOvQSn2vn2DVKyAgtf/MvPUZbrES
	BH/qLgWCIwpkaFUDWDICRGHsijepju4FavtWSbpl3lKF9mLeFyspED3ydgk56gc5qAWTfkb4zze
	9G9D3uX9Uvny14kecoPoZ47oiER+sHQYeH2XrzslSDObYV8Rk0QcTYea6cnlzMR1benv26lEAtI
	z3wNYHu7Vcm4aQ16Bc5ikcxQ/dozHQ9XNgaL3lVSJhnFrDol5GSX7+jvKtFM9ZCBo2bwRro7wxW
	gsBESoPHfouk8JODAOl4AAtYylULzdbWHlok2xk3Osaot76qpK/7V8Vx/BE7O/grrH1GXDaWnQx
	Tllw6iEXNOdrQ5fL1iKWuYzdXDOaQDDn/3hdXeJkdjdvSw9yYLRqCWTpzu/vq8wUMOXEu5mm7JL
	05Cg0D4UCs0YyjXK9bn08sIWTMWdAjKYmFkkZ8QBVg8FBixvNRpmlhcjKwfM2JkI3qmEGI4oF3r
	Nlv/tfCxdjTyidvgGEBxUNMLOgSgxNxrRTf40DQIbI17Hq5jnuUVcwNeTbbk/NOPq80ManrRZUO
	m86o/8C0Xe9pn
X-Received: by 2002:a17:903:46c8:b0:2f5:3f6f:128 with SMTP id d9443c01a7336-2f7722fcdcfmr99442755ad.13.1798254891447;
        Fri, 25 Dec 2026 19:14:51 -0800 (PST)
Received: from archlinux ([2402:e280:3d52:6ed:433e:591b:123:597e])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f793fa385esm62993875ad.71.2026.12.25.19.14.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:14:50 -0800 (PST)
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
Date: Sat, 26 Dec 2026 08:44:40 +0530
Message-ID: <20261226031440.23761-1-danishkhateeb03@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <ay6fx9dg6zbMnvzT@hallyn.com>
References: <20261225024254.88465-1-danishkhateeb03@gmail.com> <ay6fx9dg6zbMnvzT@hallyn.com>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Fri, 25 Dec 2026 10:54:31 -0600, Serge E. Hallyn wrote:
> > > Can skipping cred_has_capability() when ns == &init_user_ns let a confined
> > > root process bypass an SELinux capability setfcap denial?
[...]
> Yeah see this is weird.  The CAP_OPT_USERNS_CREATE is in the wrong place,
> isn't it?  It is not actually gating the namespace creation.  It's only being used
> to check parent_could_setfcap.  That check should NOT have CAP_OPT_USERNS_CREATE.

The bot is right, so v2 will only skip the check if the parent isn't
init_user_ns. The Fedora login screen still works with that.

But SELinux needs the flag to tell this check from a normal CAP_SETFCAP
one. Would you do it differently?

Danish
