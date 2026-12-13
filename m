Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797171755;
	b=pw9OQ/A0OV2YYTTrIaRfMvwpArgvahk1Bst3DdsLpD1Cmg/WG76gSzs/31NN7snQG+Y5
	 YVCkDkoMGPtYI8GdEwXC/uDwKENfLszhT7AkyW2bT1tWAKT0pgE5Kox1oBtjTez3cBGsv
	 63Ap2PSNtZkoR7+lbHyKEE7/XmbOq9GRP0jYsC2+z8UwCaPT1SmmkcUgZmDaIOUC4Ae07
	 jEQIz/2A6bIFgEsR7ClHCTKGYlmshsnpxCJzMnZN/lSny6NPlEIr7elFdnadqWS6TLxmz
	 tZ01taTP/OXTyNu/cmXhnd5lqU7CeUlLYzaCmJGfNrf1u2jOQugR6SL0kTN4fhseEOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797171755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 To:Cc:Subject:From:X-Mailer:References:In-Reply-To;
	bh=nyDbs5ukZoxJS4kHrTK4jjgsV8s9MEHeJ6L7jlVxqqY=;
	b=AyUU0BHLjqMp4fJK17Pdj29jjL27YzV7UA/xvFc6BoMmdng3nVVkODkWsE7nH+3get5R
	 whco/KbPpqTuvl+QO2laPffIK2iUALzLLN4xyy87xeGSlDL6DmBgIHpcSALRwzAai8mCp
	 9FmVTLKIo1sIEZ9rJTaoJB4rERL5bGDzkqZ3Eo1xb8s38NtcvXg11imGhganh+B1GC+fA
	 NuoGx4bzpbQQlVlEI1v5hJRyvUxRGfM58EGH2jrpZErmzboGrU1AX4BZRUIs/fOqHAPia
	 3j+Tsjbfcu+P71OEm5Nv73SxPNbFsY3/3UIheYvmMm1Msz0QrwDzvS8S9sAp2NE7SBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gJnBHyHC;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD771606A31D
	for <regressions@lists.linux.dev>; Sun, 13 Dec 2026 14:22:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD771606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gJnBHyHC
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b546061d58so5975561c88.1
        for <regressions@lists.linux.dev>; Sun, 13 Dec 2026 06:22:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797171754; x=1797776554; darn=lists.linux.dev;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nyDbs5ukZoxJS4kHrTK4jjgsV8s9MEHeJ6L7jlVxqqY=;
        b=gJnBHyHCTkvbbl6sk4l4d/wBUjO6r8I4SOlpVpmVuv6ZsbFo/XWdd97gPsjebMF74K
         Sa65NS3gIxoVsdpDJoqAW9wjfsTC+uTxrVeYPKGEgEh/2qir8NS5YH6CklOn7y68/z4H
         TgoaZ2EGtoWme2zTixcME+mmludVQLEatvRNvUVdQRVVJ2uzZhtS4kzQxVhwFTdP5x5G
         iFZNrwYIaWTmMgHWmv+SzVfUilAE9Tp1QUNtYTCt2VO20dB812zVM6kPU6j54xLrvqZP
         29EUxQ9Gg44f5Y06OxlilQpREmd/PEgNKTjqFBnkJNFyeujQ0gcIfA+TWHiw25j7nCO8
         aFCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797171754; x=1797776554;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nyDbs5ukZoxJS4kHrTK4jjgsV8s9MEHeJ6L7jlVxqqY=;
        b=ZlRfmgTrHHWWXfvD+fhcBZJCUcGFYupYvXq2fTNtrvgbERMhUsfV63y0qKII5W5CRB
         ZidchtwS1vMboMr6rBO27w0os71wPOAZRCj46eR4aBZbwHjIrwZW59lREErr339Nx1Pp
         +nBz5TMjXVcK3P/I8n2WTJNyfbug99M0P5HbMoO0o58IA/yaq7HLHc2Umi69TF0SMk2p
         cOiKjRgrGLnsR9H2/A1jtsqR3scSfd7QtjtLohmI2NvAdIsg3WlELN0Ab0foHohBPpIf
         LcX1YX7xYkTgmCvZPc9Gk0priVpsfnpEyaXA1rTy1vRFCwMHdKUzk9dUScnzC2iREFRL
         OTZA==
X-Forwarded-Encrypted: i=1; AL+hErGxzMP7WB2jXHL+iIfe8CAs9wdbItIIvSYKZmsY/T8kJ7snhN6+RdRLEnUqmivdnmmVW7NRBGMXCZdX0Q==@lists.linux.dev
X-Gm-Message-State: APuU4Z+lMiodYb77Ji0cg7+nBMRXCo7M5pl3k4LJhP2smDuBDJoLtQUH
	IsY4YbzI0sTA3gaWVY3Wz8dJYviTxCmsl0IEKDCaT3eXTLSMV1SIbpq1
X-Gm-Gg: AZFdTZfo08WClQ9o1sCXE4WpXbKzA+ks/77dZdCuSDQikfgeFbrTD6iGvCRX4D+9WE1
	AvHOhRWX6dQNOV8Oima4H4f8iEvXJ2PjdsWyJNas08wvN9wnn6iIGOJwUhv7BJQKEIRZi2w5a6A
	weJz0zGQ/ay0jVrmsdoBZDfFA6F3CjKo+FLs+UohJXjAo8oLY/yUqVtNKsK2i60ascN6H63ygkJ
	JWvtS/zPYtjxzyNGTfo27CyGHo5sJ9CPc3mOsdZyeKuh3y4A/OFyGZQCQPynRYwX0p2TMMyNOYU
	yVqTdCjmDdCrNinimrytQd+WcvLVib8cmYQto5ijUeMz5WzTpnyCt/zNsRjuVG/clZ4tY5PZwMr
	I+y9XtSycSjaF+f8v9opFtSKYEiTyOahaxg+2jKCusWSix73kckk6Ff/UD8yOGA3uimF2tOODYT
	DVAaudTM+9DsqTGGcXOC43hormyI/+WOAnr1wCgSlMy6uJ8qeWmoDTqXsQZDB3/poEwpCbJKJDc
	yk6avUXVt+N5R2ItXF0p+/COAOD9XMrprjKOXaHyLO+Uo5PP1IafAzG/KEhoLvtDhNsq2OG36zr
	ICgnmh7hNtl6m6BmpZ0wVo9tJr+SngNCSw==
X-Received: by 2002:a05:7022:b15f:20b0:1b6:19f9:2320 with SMTP id a92af1059eb24-1b62518d2e5mr2768976c88.10.1797171753704;
        Sun, 13 Dec 2026 06:22:33 -0800 (PST)
Received: from localhost ([58.84.61.184])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622138eabsm14438020c88.7.2026.12.13.06.22.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 06:22:33 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sun, 13 Dec 2026 19:52:26 +0530
Message-Id: <DNJO7QT3MWTP.9WSQMSK27SC6@gmail.com>
To: "Salvatore Bonaccorso" <carnil@debian.org>, <1155086@bugs.debian.org>,
 "Yangtao Li" <frank.li@vivo.com>, "Chao Yu" <chao@kernel.org>, "Jaegeuk
 Kim" <jaegeuk@kernel.org>
Cc: "Julian Lorentz" <zsiamion@hotmail.com>, <regressions@lists.linux.dev>,
 <stable@vger.kernel.org>, <linux-f2fs-devel@lists.sourceforge.net>
Subject: Re: [regression 6.1.y] Linux kernel Oops in  f2fs_issue_flush()
 when booting kernel 6.1.191 and later
From: "Vivek Goutam" <vivekgoutam2003@gmail.com>
X-Mailer: aerc 0.22.0.r34.g0d169b79
References: <179547774043.6733.8633663192363199133.reportbug@WhiteNoise>
 <axVpbm27YlkFOcTe@eldamar.lan> <DNDWBNBD52G9.29MG8F2FH2S47@gmail.com>
 <179547774043.6733.8633663192363199133.reportbug@WhiteNoise>
 <DNIRINFSVVLK.3V8UCUN1SNYNV@gmail.com>
 <179714354022.395102.7075582235184726101@eldamar.lan>
In-Reply-To: <179714354022.395102.7075582235184726101@eldamar.lan>

Hi Salvatore,

On Sun Dec 13, 2026 at 12:03 PM IST, Salvatore Bonaccorso wrote:
> Vivek, it might be helpful for upstream additionally to confirm if the
> problem existrs as well in the latest upstream mainline or at least in
> the latest upstream stable version if you can test that additionally.
> Could you have a look?=20

Mainline kernel 7.4-rc6 boots just fine even with ro in cmdline. I
compiled the tarball from kernel.org with the config from the package
linux-base-7.4-amd64_7.4~rc6-1~exp1_amd64 but I'm yet to test stable.
Interestingly findmnt now says noflush_merge despite fstab not setting
it. In my earlier tests with 6.1.194 I tried setting flush_merge and
noflush_merge explicitly in fstab but the crash still kept happening
when cmdline had ro.

uname: Linux devuan 7.4.0-rc6-f2fs-test #4 SMP PREEMPT_DYNAMIC Sun Dec 13 1=
2:40:44 UTC 2026 x86_64 GNU/Linux
fstab: UUID=3D3b6557ae-2a0c-404c-85ba-056ac78da5c6  /  f2fs  defaults  0  1
findmnt: /dev/nvme0n1p3 f2fs   rw,relatime,lazytime,background_gc=3Don,nogc=
_merge,discard,discard_unit=3Dblock,user_xattr,inline_xattr,acl,inline_data=
,inline_dentry,noflush_merge,barrier,extent_cache,mode=3Dadaptive,active_lo=
gs=3D6,alloc_mode=3Ddefault,checkpoint_merge,fsync_mode=3Dposix,compress_al=
gorithm=3Dlz4,compress_log_size=3D2,compress_mode=3Dfs,memory=3Dnormal,erro=
rs=3Dcontinue,lookup_mode=3Dperf
cmdline: root=3DUUID=3D3b6557ae-2a0c-404c-85ba-056ac78da5c6 ro quiet rootde=
lay=3D8 rootwait

Thanks,
Vivek
