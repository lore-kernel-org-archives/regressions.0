Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797668208;
	b=bzv7pmpbjTiBNYDssDwSIDcvvX9FmymvWvGXvkH5vjXnlagnx/xuqVyqLDfjM4twET+g
	 XNA8k6yi7jLdu8XPl4abIHcZ0jpiN1Oh2WkxzeB4h56jEDQ91gLFj1iY0HONbgdfzdmUD
	 Q4aiJrUHmn3lEiwSejHup2oVgvO/X6CBWHmLnfCdQhxoEgUYxdbrgZyrljOjjop8okkBG
	 4GZ8QA+zg3ePz3loqBknWBDl8+ZxeIETaJI7+eAD/XXRQJ5Am/Tcx99+UfGGjtfCsfm+7
	 pKqvJzFx/m8bOSc78/JK8h8ihxx3U1VYFQ4r25CFvwhRPfS10Gbt4pa7RzYDvCXPyPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797668208;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=W1fk4OBVDi0xFUwDuFAqaQgWArrcia+t594Vy/1YDL8=;
	b=hfzNW62uaDK/FGA4N54AUbmN1uUp9hH+ZB1wnzz2BEEfCyiGePXBAVhjQj8lRudkIDhF
	 TCslKaeaaocKdmJff+5NYejWKc/SgumQ6spei2kJ1JvkHNWedN90CJZRqyi7mjsJPB03j
	 cRJRRshm38fw/9m4IBrAmd/GyCLIpPt1jHGsj0/aB2gG47Kuut5TWbpG9PgMhDbDJXbeE
	 APexFWC549xIYxAQkZnpsaa/FPwvplJk50asVahy8v8LjpyCMw3m8rJy8Q3n3eiCAi/A2
	 6rasOx+cnSEfOp4oRerA6pUYOzRZLxoB8nKXomZJKoetjwAKzoapi+qte5TwKoz1iug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=M6eA8S9y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67ED8606A32F;
	Sat, 19 Dec 2026 08:16:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=M6eA8S9y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39CA21F000D9;
	Sat, 19 Dec 2026 08:16:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797668207;
	bh=W1fk4OBVDi0xFUwDuFAqaQgWArrcia+t594Vy/1YDL8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=M6eA8S9y6pTnMBIJw5kN/Hz0JJu3CP98wJOan/D5DcbnnMV/VLRNoEd3opc+ydy/L
	 XRYEAHbHfNjfrGDrP4MbECin8o7Mla3ca9eNk/tPZusKz5t+MeTRlz6hEMXvq7NRAj
	 P2p7ct4xibYuSgLF30WlIzDnJNCjnZkwut/Bya7I=
Date: Sat, 19 Dec 2026 09:11:54 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Thorsten Leemhuis <regressions@leemhuis.info>
Cc: Linus Torvalds <torvalds@linux-foundation.org>,
	Linux kernel regressions list <regressions@lists.linux.dev>,
	LKML <linux-kernel@vger.kernel.org>
Subject: Re: brief and rough regression report post 7.4-rc7
Message-ID: <2026121910-collapse-unbeaten-104d@gregkh>
References: <c18c2bfd-3a97-4abe-a098-c8bf105e9c7a@leemhuis.info>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <c18c2bfd-3a97-4abe-a098-c8bf105e9c7a@leemhuis.info>

On Fri, Dec 18, 2026 at 05:14:08PM +0100, Thorsten Leemhuis wrote:
> ###
> # xhci: various problems (poweroff, webcam broken, hang); reported by
> # multiple people, affecting stable, too
> #
> https://lore.kernel.org/stable/323f7fe3-6fbf-45ed-8665-313753e45dd6@delta4.net/
> https://lore.kernel.org/stable/CALwWL8V4ttU5127i8RnjnFcP9dAgSCFrEL1462pHq_P4nf8TRw@mail.gmail.com/
> https://lore.kernel.org/all/20261218014519.33726-1-jearil@gmail.com/
> https://lore.kernel.org/all/caba4f94-7995-4e11-898a-f282c76cda21@krc.cc/
> https://bugzilla.redhat.com/show_bug.cgi?id=2596433
> 
> A revert is in next, but not in pending-fixes, so apparently scheduled
> to be merged in the next merge window.
> 
> https://patch.msgid.link/20261215-usb-xhci-handoff-smi-v1-1-3588c433ee8f@amd.com
> ed33571be24683 ("Revert "usb: pci-quirks: always assert xHCI OS
> ownership"") [next-20261216]

Ick, I didn't realize this was that widespread.  I'll just send this as
a single patch to Linus now for 7.4-final.

thanks,

greg k-h
