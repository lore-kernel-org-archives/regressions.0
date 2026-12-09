Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796806819;
	b=XpoSA1MXnzaNHwMpsIs396cr+1nUFRWPm7iGrFEaTU3zCsq9u8ewLnk+8u+GSkwzrAS8
	 0tltY65Fq96axXBSLtFfDszqIo9cb0ahFxdlenG3VbjP88RKU7Sr797paYc73FyTIv7yo
	 zlJKd935SBDny1+4hpfImudA7g0Q7ejelWE2F0KlmnhzKipMWw+hjH8KPUC+d3KKqDtLD
	 lZ5UqYprpD/GZJuZ+fLMbs7MGiD9vMBpCmIgfD5GoUnqzre9BGkNJpNlJoqLc8vOvUaH8
	 JmB/TuUY98hTcf0Raa9ZDUHG14OQ07wO4JVjWXeA9FzUPyhB2c53hqI7UBqzJBzwz0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806819;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Received:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=/rWuRGFQwBbwzHz/xE3L96m7OPjhx2ocvxgjFEAH4iY=;
	b=qWqZbWTfhRRh/T4v1JNMO52rKE3ZvOGNRlsSrK7Hedhd52s61vq3/BAG9u1EAwz9Mz4f
	 vr9gZPfQQWpk5KK7Z3U7TU5EkwqWtVnzetgYwQWkDhQnNYOaf112N/c6PMwYgDgEy3wXO
	 vfF4HjvSmnnSuWFjv35/ALNc9i+ql4bBXPTis+Er+i1kLHAh8nHNDlJbD4ehVrYzzTjnp
	 hPokL6a+xOaXk6jWMkMOAHgli8EOd29E9Jm6NFGnbJELWl90sMXqTmYl1iF5S/UR3UCoQ
	 kfjoLt/m3G+O94mQ/bTPyw99rBD/rDmWNHr9BX9jbVUgpMEoxUYZ+Uo9tm/+nw+jJpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i3myt9xa;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C1E1606A68E
	for <regressions@lists.linux.dev>; Wed,  9 Dec 2026 09:00:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C1E1606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i3myt9xa
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so322421b3a.0
        for <regressions@lists.linux.dev>; Wed, 09 Dec 2026 01:00:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796806819; x=1797411619; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/rWuRGFQwBbwzHz/xE3L96m7OPjhx2ocvxgjFEAH4iY=;
        b=i3myt9xa4lgx8VKxLI/2gSsKTkuYTpxgx4ldytoovRui3P4YFRC0mXBUQ5IsS/y7Ub
         bXQ08Xb9QYkeLQFzXuAAyoawoCkxbFgH0fWDPtlxDH6bJ4g/CLyeaS3ejsAFRxyHN+6G
         YFacfoiujySh2KuxaP1/677rxkdCth9bsOM6KV6k08HCDCA4MbsP0kuOKtP6/3Pw7TRV
         26bAx7Kr8C/MsS7GXFTvrEFTPf21C4czlxA9kMIMAaG4krtgfqEM1qmi5s/py9n7Mry6
         KWPriQe3q4ggoPJgegPZnZJM+Up6pgmiUJY4f6s1dS3njAp7CVq2cIaSPI7H0D4+KsvY
         1MpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796806819; x=1797411619;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/rWuRGFQwBbwzHz/xE3L96m7OPjhx2ocvxgjFEAH4iY=;
        b=UJ86hOVU2ovdu4yS5kPfsT+WJ4Xo5r/TU4JOpEOxDknUDwEb4bDuub/1Ee2d4EQZ73
         izyNQR5vwkka98R5sA183vAmxhkGd0WJQ/SzTg3BySJ1mQV2Asoop7XOfmWxG8fkqyph
         ClT1Zg4r/B3Y116mNVB0c/0kz2PT+W9yiTYmUXf7RG+Xr0KgjBoPar9rfINfbHLuLpBL
         v0sCKfqQpzh+CwLVSMZIu3wwPzJDfquosN/FSZAqoWV43kny3DDZK9vQ4Iyc6SmqGeNp
         Pt+ki4GxyDUbfd0uV9IlWYK77JwLzw4qZdBg4c4HD7a4r2t4JnAHA8YEd+uk9YCEwgNR
         1Uxw==
X-Forwarded-Encrypted: i=1; AL+hErG88oIWqidAtpBJgUJAs2ypWgseqxJWLQlDzkRGYAu4HT06m8Vp+jHBej3z92FqBoDPmmcSaGtoWGXNRA==@lists.linux.dev
X-Gm-Message-State: AB4q+uF+OpZxZRUHur5e2vCg5ok7TZomB7peU2caaSqS++ZfVWkmB0NV
	sjcysjzDehrLB6BbL7MgzE9bBpWlDunCMUzqJEFkJ14OixvAyEjYq1BX
X-Gm-Gg: AZFdTZcY6XXVWoJSMQTkpcYAS0fz1aGqApVRCOfw9t4q5oEJ/Db0BsMWRIJwauU/Va3
	jDCwKGjhM33q2K88ZS9qXhRalpmL3D8pjIHanHInUrUo2FXx5lZkRbSq2vBYkvWWxUOgUEHZLo8
	60CzaAciq+0MSAJoGYo7wZBA6uN7au2NPZM165Ht0P4eP2t1r3EGK/gruQM5xAmAURbWRcF25J/
	p5aByzCHnEVIGk7q7YKdjw7Z8NJN1rTLsmrorlVuucnkvKgfefEx1CeLCjXavSdn+EJ9efdUR/3
	cyrYTX68qcUw1cYbu7LT+FJoqRyBuYHVZmGnlyrHEGfovT4ahLj/w2RRtAStLF5RgDi2wjpEHHN
	4N4UfjI8SwwGLyPvNbgR7dUmu2MwxAzCp8pq2VaLEBwiwHX9A8o0NFJjCnEwKIaDXgvFbzyBG5R
	nyKVoOWmIltGwoOFKUXb6/oOyp+FmYgDQfFOoM4hKyKTYbT4zHKEC6qhdh4Ih9FbgNQpos44Hcj
	MlqEiskr8CSp/lv66rDfdghj14F2Seso0e5MQ3idIK/3dsZAHvILhH3T+b22JcnEbBTFw4OkKrJ
	gjRv5uRqTwe4tT0sLMjPz6GDsarO1YTYCqHojStuf6by6kiGHA==
X-Received: by 2002:a05:6a00:4acc:b0:8e0:d02a:bb99 with SMTP id d2e1a72fcca58-8e5000a2a81mr3184259b3a.37.1796806818518;
        Wed, 09 Dec 2026 01:00:18 -0800 (PST)
Received: from twhmp6px (mxsmtp211.mxic.com.tw. [211.75.127.162])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc86859esm1265952b3a.48.2026.12.09.01.00.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:00:18 -0800 (PST)
From: Cheng Ming Lin <linchengming884@gmail.com>
X-Google-Original-From: Cheng Ming Lin <chengminglin@mxic.com.tw>
Received: from hqs-appsw-a2o.mp600.macronix.com (unknown [172.17.236.67])
	by twhmp6px (Postfix) with ESMTPS id 05971413607B;
	Wed,  9 Dec 2026 17:00:15 +0800 (CST)
To: Michael Walle <mwalle@kernel.org>
Cc: =?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Alvin Zhou <alvinzhou@mxic.com.tw>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [PATCH v2 1/2] mtd: spi-nor: sfdp: get the 1-1-8 and 1-8-8 page programs from 4BAIT
Date: Wed,  9 Dec 2026 17:00:09 +0800
Message-Id: <20261209090009.267177-1-chengminglin@mxic.com.tw>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <DNG2FF2ZHP5I.52HUJ443ZV14@kernel.org>
References: <20260914-mtd-spi-nor-new-issi-chip-v2-0-3cd4d7e434b2@analog.com> <20260914-mtd-spi-nor-new-issi-chip-v2-1-3cd4d7e434b2@analog.com> <20261209014028.233661-1-chengminglin@mxic.com.tw> <DNG2FF2ZHP5I.52HUJ443ZV14@kernel.org>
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

Hi Michael,

On Wed Dec 9, 2026 at 9:40 AM CET, Michael Walle wrote:
> There is also the param header version for the 4BAIT table. Would
> that work, too? Unfortunately, I don't have access to an older
> JESD216B. But I guess, it should have been updated.

I'm afraid not. The 4BAIT parameter header still says 1.0 on newer
parts. Here are two Macronix flashes, the one in this report and a
newer octal one whose SFDP dump is in commit f0a499acb4b6:

  flash          SFDP  BFPT              4BAIT  4BAIT DWORD1
  MX25U51245G    1.6   1.6, 16 DWORDs    1.0    0xffff8f7f
  MX25UW51245G   1.8   1.7, 20 DWORDs    1.0    0x000f0643

So the 4BAIT header is the same on the JESD216B part and on the newer
one. Only the BFPT revision and length tell them apart.

Unless you see a problem with it, I'll send a patch that ignores the
4BAIT bits that were reserved in JESD216B when the BFPT is JESD216B
or older.

Thanks,
Cheng Ming Lin
