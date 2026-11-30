Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796054570;
	b=Uc53Sa+5ailHH4aayv1PquxzbaBveIJOC39l6V2eLQlAbGLNgDVV0iSEGfXzbQqyhhJz
	 N7AEqvoa4Rc9UXB+cE10U0e6F0sM6SnJv3wg8V9eJCz6T7BKEJyDGO1jKPRdqDEm18gDL
	 plIG5OzAl53TM+QBR71omc+mNwHodY1Ln4ZHUVY3dtFFcp9Q0abnBm2FVCYuNAHbYutZe
	 B3L7UPDqV4yX49rTC9uw0rkEiJZebZ0h7idX9m3t3I4TZiVHSPs4SLWF6+ULzS5HiIwkX
	 dMxVsOrkn+OWYqtLkbJfSYykvPbOpRij77xHOp3xIV7hRFT/xZRc41FoB+pFPJQ+dUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054570;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=P1kNbJ5ndPmVR2x2BRSyzqnCMd3r3/8BRwUq2NOh7Aw=;
	b=wK+wkLaaVht191pAqnSDRfBnVBqpDAUSgfP8W/MzXwN+M5nv+XDOhcsisrJrtSomU8ME
	 Sxox+aWL0IqUhsvA2PVVt05byAoI8XIgFAL2yFLPHHdOAFiPeKaXJFHeYcbLuDZ6LLAoT
	 PSLOmu6HAMmaHX9839trQLfgmSxLUj6NC4Ol8LyM6uAPKyNpekWx4uJs/NEKDv4A2yDE6
	 80AzBHv9twOKiAbKMar/Yh8YEiDhE5qeabMO+6xhRPWR7L6a5cOqoYI5Q/YJ9wsfgdzGr
	 rwxFntyDG0k+MWhC2ME7IOGpNstw7omKxRNA+zQGNQjFC3BIhX6I3Ow9DOU732Z7q0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=beNtFlp5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 226E0606A327
	for <regressions@lists.linux.dev>; Mon, 30 Nov 2026 16:02:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 226E0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=beNtFlp5
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-92125687442so104681306d6.2
        for <regressions@lists.linux.dev>; Mon, 30 Nov 2026 08:02:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796054569; cv=none;
        d=google.com; s=arc-20260327;
        b=IPhx3MI4MamUbfE95hKQ9rf53lkzrbzXTMhuRIawn8XKy1c476liSFny5B5u+9bwV9
         yaex3YixHCQE6XWj4wWb6q013cJ9+Mp5k4X8uQ7dMmF4wIqHaNquItQT12XagQgXz58D
         uyb2PwPmD7L4rmzRIF3k1ZgJUMG5Btf2o2IUCqYbcJC3e5cgqtJ007XXDgqVfy57PJG2
         FFYQFMAJ1mcgtZKDjVxKB/VAh/KnOVblbnxrnUyygBIdygNa5eEIBuUcBs7Udgocq4Eg
         coEqVGrs9Q0EZ/IfN4eALK0VJRTxa2W2zUJPShfPfOehCtz2ax/1v3WWR1bowI8iYgQP
         gPbA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=P1kNbJ5ndPmVR2x2BRSyzqnCMd3r3/8BRwUq2NOh7Aw=;
        fh=78FUol0lJARSQyzEYV7Mka/xeCBVPGHO224ZwHqZH84=;
        b=X3rLrnN0ihOXIEJjguv1bF85wIZ2BDwg2ncMBTA646OLey1Jx9H7Wtcl5FV+SfPB4f
         eMSNvuBM2WE6DXazoxMpuJEK245mMBIEJsMgBrEMbs3tZ1jjHZQkyTBsJjkIK99Oib2w
         0AjgokWZ9EK5N+JB4kJ6rEmDyqQTfei9SxBAhynY4B+IzUBo24wsGCiUR+XG75EcxdQc
         bjo8kCT4GdMOoqSInmaLhlSXFqJMzhKsw+5JjFPihI6CnBL9FQwtybC2Cn2JObQ/kxbc
         zNpfHErvvDTo7QhqreIGKzw4L/vPuxbL4DQxsEx1mHbrZwVpx4mYFFJrsEW4g5UEfQBl
         Y23w==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796054569; x=1796659369; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P1kNbJ5ndPmVR2x2BRSyzqnCMd3r3/8BRwUq2NOh7Aw=;
        b=beNtFlp5og0IESmAjMcrmYQgvdol4xmHPSA1aGWhnF0qdSPaCJmUjTW4AkCHQDi0ig
         +xOz3jYwhIjEpHkm2PdPf6pSFGm8i95VxpeYwYXw+icPXLPS7ff9P37PAS7MooXYHHBM
         vDobrN8Y35FvgclPMBip/zVWlIZBE3kWJlN/3OpXBbptFlmiHdCmvxVwdTCbWmSc69Le
         0Fl9WxJaSCxlycZU2HBHvkTj1ZJG8eVJaY7Aw3Bqufa5yQ081JfYEXOw0eZc94Cwrsyi
         xezdEHEGh/3fAuL2h1Jf9R8b9f6HfYE+RlL4evAccbmU+QNYKY1C3+QQ17wNDv3JSY3y
         a0+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054569; x=1796659369;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=P1kNbJ5ndPmVR2x2BRSyzqnCMd3r3/8BRwUq2NOh7Aw=;
        b=AujJ4uJQpPLaFv69g58XCgaBYj/h2w5GmQzo62GJzlDJSFcdEXNE3yKKxAmRhqKkUB
         +Yg3fGut41AuS/0QdCNJ9dh3xnmcQ0iuApPV+Faqry08LkbLjOG/OSz8kVSfk1eMMzAr
         0h20Z6Z1k07eo6PDpnW2RU5HkGdxVgvfNMxoZNFNIqmwLZAVRK/EueGkbzOdxrgdLM+9
         C6W6dgU6M7kUT4qF0vSk2r0hoMFSE4Txy3O6CbiAeu1u/Wanbm3YfIJfflzVRBdGCClv
         GqfComzrgEXZnMyt6Jfc1n3On7eru8H5vCg/a8YGXk0C7Tr+BHfOelp19otmzMTs8wcP
         FuhQ==
X-Forwarded-Encrypted: i=1; AL+hErFaK21oH7bVF4zv3oBGMwp7CP4iq1yiYM9NgsZJgE+UKarEFR/cp12Np5FVTQ+rwfgThmRpHUlzRnkiAg==@lists.linux.dev
X-Gm-Message-State: APuU4Z+KET/bxtKyoon9XbeZmDYwMsGX+768Dr2U6L7HhHxlz3Vyinf6
	qweH6DWy88ollqCMY5W3cnpENuKSRBwNE+QbVQ53fdxPPCuqtYIDfAtDFVNLBWTes6R19NiAfdJ
	FmI4way38Lx+yW3kYrDyDK8rp9Rim29U=
X-Gm-Gg: AZFdTZfh91j3Xbi5GM/ET6tQkgcCr4jVsjwN68ZkufKQYuj1+3Crd2o804Hl/l94Njk
	kpyoQLC0wif2+G5mbf8LJQlGw7LSEzB7wJtjR1GRY+h543RF1zYQ6irgT5G9QXrJtsNu/Bl0LuQ
	YsnxIi6IbKEMeo6gm5VLILCq+xS4+FzyMxH9Ns6rPZ1vBGbmRq6dbgY4rZrWYH9lgtz4yg5Kh+9
	8uo592YD/zXZEUhGPZHlsBxakzlpqQMFOaH5xKWqXml1AfMsC0A9uUJz6Sb1mTrh7SIPtvVpGcW
	+ZZc2l2iwoGuEz+In44uHyNcuMFRa1vyTBHfbLyJ8Bq+9CDj9cWNOfm4lnlXlNjjFcBzEZbKlDr
	MOZ8asTDkISz2vBgckJSOxge1HxP2n3i8IUmPjdBybyl0WpaRl/d7vtVCWkdPrXgoPhOz1QWDcB
	8DkckOR1D7yOAeNl8b2kWR6CQeN/KkxRAIxH3b7H0F3qx6G4Ooe8xZTeziMDelIIH35S/cgiG55
	0HXjZQctSfvIwuxYDdKfYnSOLjKYejL8g==
X-Received: by 2002:a05:6214:1d01:b0:91e:f8bb:bfff with SMTP id
 6a1803df08f44-92134a695bemr652232136d6.10.1796054568687; Mon, 30 Nov 2026
 08:02:48 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261127154157.3541-1-kaynak.oguzhan0@gmail.com> <aw1hCuLuy095Js8m@z790sl>
In-Reply-To: <aw1hCuLuy095Js8m@z790sl>
From: =?UTF-8?Q?O=C4=9Fuzhan_Kaynak?= <kaynak.oguzhan0@gmail.com>
Date: Mon, 30 Nov 2026 19:02:37 +0300
X-Gm-Features: Aa3M54oWbpDLGV3vUAHcABRWwH6rg_tViVGgpqPiFORa-nj37VFCC-tqVAlaE18
Message-ID: <CAAKAQ7LG8hws9tFJpyvxqhC06VOWvfMES+Vp+mDPV=uBkLWEfA@mail.gmail.com>
Subject: Re: [PATCH v2] ntb: ntb_tool: accept hexadecimal addresses in
 peer_mw_trans again
To: Koichiro Den <den@valinux.co.jp>
Cc: Jon Mason <jdmason@kudzu.us>, Dave Jiang <dave.jiang@intel.com>, 
	Allen Hubbe <allenbh@gmail.com>, ntb@lists.linux.dev, linux-kernel@vger.kernel.org, 
	regressions@lists.linux.dev, yangqixiao <yangqixiao@inspur.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, Nov 30, 2026, Koichiro Den wrote:
> With v2, "0x1000:0x1000" now just clears the MW and returns success.
> Shouldn't that only happen when the whole size field really represents zero
> (e.g. "0x1000:0")?

Yes, the size is still parsed with %zu there, which stops at the 'x'.

> My first thought was to use kstrtou64(.., 0, ..) for both fields. But should
> "010" mean 8 or 10? Looking into it, it seems that "010:010" was (8, 8) before
> 21fbdc4d0b1e, is (10, 10) on mainline, and would be (8, 10) with v2.. :(
>
> I think the choice of base is the maintainer's call, but AFAIC it would be nice
> to document whichever rule we settle on.

Thanks, good catch. Unless Jon prefers otherwise, I'd use base 0 for both
fields in v3 (kstrtou64() for the address, kstrtoul() for the size): that
is what "%lli:%zi" did before 21fbdc4d0b1e, so "010:010" would be (8, 8)
again, and it matches every other number ntb_tool parses (kstrto*() with
base 0, or %lli). Trailing garbage would be rejected in both fields, so
"0x1000:0x1000" maps 0x1000 bytes and only a real zero unmaps, and I'd
document the rule next to the usage example at the top of ntb_tool.c.

I'll send v3 in a couple of days if there are no objections.

Best regards,
Oguzhan
