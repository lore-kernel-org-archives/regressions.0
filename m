Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.228.185.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797779874;
	b=CWZsgqYgWZuE2dkkEB08d0y2AWx/pkgKcQ3vTIIop0JM1gqv6WnV7ARaHTF81UwuqyRV
	 ySI+uhwWTvFJxYAQVqHf558EkHId5oz46Z+mamVjy9si8NZDYdVlBGEDYwzUat0hZU/N1
	 p1OudTyG4/WvxaLqTkcpw9M6tX0aANxlcJTaRlEPGcQZP9J7twJsICsJpfo2ztoi2lIJ7
	 zjODRM5/Xw4vn8e4VpGtQ8G/FdRMH+P4916i1Dyc50TjtNgA6fUIWwjZCoBI3wfcCgep0
	 XNyKokXCHl1tOB4hgdw8oop1k00bcnQkeVJLGuHm9A3dSRX/65djCSX/HagCSC5zcKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797779874;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Received:Received:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type:X-Smtpcorp-Track:Feedback-ID:
	 X-Report-Abuse;
	bh=E16T80/qcBKAOEGKytR4ts4CxvBBeOUQn/mOOP3uzoI=;
	b=jgSeEc58pw2KskjfM42ym1kubvYQRTmGws4/ax7UpxQ/LQJ8A9/185JFtoRflmg5bc8N
	 P5g4thQvmpTGnxdOzxQk5D7SRtBJyfV6R/BcuKrfB5RcFqth0LH81SwppCu+7uLyrZ/M8
	 5+c0FdTydIGNB9ZRx8vpLf0oIqQRK8iwUAdYjMVMSDLkwphEXXwSqZZLGkHPprmt3rYcI
	 m6cqGyspPQwaa00sjZ5oiCOACRWW2JMBFXhwS2ih6ZXcG/pJwLvt909e4pjfx5GENHOdq
	 NYq5m2UCvMKUMNtV5f7CPjtC8cwK46z+OTAgAgb7ZkWKy6T4t9IKZ3u7BWJcyTO94ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dilluti0n.com;
	spf=pass smtp.mailfrom=em840244.dilluti0n.com;
	dkim=pass header.d=smtpservice.net header.i=@smtpservice.net header.a=rsa-sha256 header.s=mi0c40.a1-4.dyn header.b="M/OjlIVr";
	dkim=pass header.d=dilluti0n.com header.i=@dilluti0n.com header.a=rsa-sha256 header.s=s840244 header.b=nso1GVkZ;
	arc=none smtp.remote-ip=43.228.185.178
Received: from a1i434.smtp2go.com (a1i434.smtp2go.com [43.228.185.178])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02BC3606A31A
	for <regressions@lists.linux.dev>; Sun, 20 Dec 2026 15:17:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02BC3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dilluti0n.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em840244.dilluti0n.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=smtpservice.net header.i=@smtpservice.net header.a=rsa-sha256 header.s=mi0c40.a1-4.dyn header.b=M/OjlIVr;
	dkim=pass (2048-bit key, unprotected) header.d=dilluti0n.com header.i=@dilluti0n.com header.a=rsa-sha256 header.s=s840244 header.b=nso1GVkZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=smtpservice.net; s=mi0c40.a1-4.dyn; x=1797780773; h=Feedback-ID:
	X-Smtpcorp-Track:Message-ID:Date:Subject:To:From:Reply-To:Sender:
	List-Unsubscribe:List-Unsubscribe-Post;
	bh=E16T80/qcBKAOEGKytR4ts4CxvBBeOUQn/mOOP3uzoI=; b=M/OjlIVrLxZOFzw3G/XBNDJaFn
	ajuSwPs74Q4/UGMzNR7+5HL9QC8XcnIdxJ6oq+lhzwGEMMdH1dqwigWqUb2nOpzswuS55X39rFMr9
	PfGpG74ZO8OsPP+bxFZI+iAp/UyY+I5LZ63MZia8lGmZkuGdRVE4yNdqlIDdFGEPX18APs7EV9EGD
	IOC3OhdErRSx2l1ffTwB1FaRu3tnGAGFB0uIES4XF7Er/NMxTqgdGGbL0tv3wnvYJYRv4joK7zwWg
	HcJtL3Hz8BgTO6CPFpftH+hdIbBGzbNLv4rnBG6iZjkl3r18R48lNGa2I53aM6FVAiCNP+jSxvAz7
	BEVfaWDA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dilluti0n.com;
 i=@dilluti0n.com; q=dns/txt; s=s840244; t=1797779873; h=from : subject
 : to : message-id : date;
 bh=E16T80/qcBKAOEGKytR4ts4CxvBBeOUQn/mOOP3uzoI=;
 b=nso1GVkZxQQHDGhqaRV8bZJAhj0YtENBByygVk01rhdLKtYeT96+U5iHf1PGcX9Iq6mFn
 1eAirLG2YIGyWNqSpcGUASxqs+u0G/NBk1QCpZ5Df+RirQbYkuEb0zXxC8eG6qB34bOUjAm
 zpSGW5y4j0QUsks8Me3ykNzucBl06JIDaxEH9hCKtrkvdJ8QSFBmdVfQPgSk/gS0nHcELv2
 iStI5zYmMQcT78rc7m6/pe7V3QE3ypCCE+LrvVLxaPHGUmCvj0M7cWw9WAbn0vwk/zeoGmj
 uG7jqK4wYpDVhWBCg8+0RwzkZS9b5xIqphssltWJ6+7npfoejaFsHd+R8WZA==
Received: from [10.173.255.218] (helo=SmtpCorp) by smtpcorp.com with esmtpsa
 (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
 (Exim 4.94.2-S2G) (envelope-from <hskim@dilluti0n.com>)
 id 1xfIfP-bD9dSd-7I; Sun, 20 Dec 2026 15:17:43 +0000
Received: from [10.40.244.132] (helo=dilluti0n.com)
 by smtpcorp.com with esmtpsa
 (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
 (Exim 4.100.3) (envelope-from <hskim@dilluti0n.com>)
 id 1xfIfO-FnQW0hPr3Sf-9Bjz; Sun, 20 Dec 2026 15:17:42 +0000
Received: from localhost (<unknown> [10.42.0.2])
 by dilluti0n.com (OpenSMTPD) with ESMTP id 65dba706;
 Sun, 20 Dec 2026 15:17:35 +0000 (UTC)
From: Hee-Suk Kim <hskim@dilluti0n.com>
To: Augusto Caringi <acaringi@redhat.com>, linux-usb@vger.kernel.org
Cc: mathias.nyman@linux.intel.com, rishabh.jain1198@gmail.com,
 superm1@kernel.org, gregkh@linuxfoundation.org, philipp.plocke@delta4.net,
 Augusto Caringi <acaringi@redhat.com>, Michal Pecio
 <michal.pecio@gmail.com>, Niklas Neronin <niklas.neronin@linux.intel.com>,
 regressions@lists.linux.dev
Subject: Re: [REGRESSION] xhci: poweroff warm-reboots on AMD B550/Cezanne
 since "usb: pci-quirks: always assert xHCI OS ownership"
In-Reply-To: <20261211194613.1558106-1-acaringi@redhat.com>
References: <274036b0-4913-4082-a548-da9d9289ef1a@delta4.net>
 <20261211194613.1558106-1-acaringi@redhat.com>
Date: Mon, 21 Dec 2026 00:17:35 +0900
Message-ID: <87pkuwoub4.fsf@dilluti0n.com>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-Smtpcorp-Track: tSG3OjszrvQU.dEZ7tQSCFbz6.FPXcvAVs3IR
Feedback-ID: 840244m:840244atORciv:840244sV2hG-vkci
X-Report-Abuse: Please forward a copy of this message, including all headers,
 to <abuse-report@smtp2go.com>

Hi,

Augusto Caringi <acaringi@redhat.com> writes:

> Hi,
>
> We are seeing a related but different symptom caused by the same commit
> (555040535119) on AMD B350/Zen+ hardware: a hard boot freeze immediately
> after the bootloader hands off to the kernel, rather than a warm reboot
> on poweroff.
>
> Affected hardware:
>  - ASUS PRIME B350-PLUS (BIOS 6232, latest available), AMD Ryzen 3 3200G (Zen+/Picasso)
>  - Also reported on ASUS PRIME B450-PLUS + Ryzen 2400G
>
> Symptoms:
>  - System freezes completely right after the bootloader; no kernel output at all
>  - USB keyboard loses power at the freeze point
>  - Alt+SysRq+B is unresponsive (consistent with the CPU being stuck in
>    SMM, which masks NMIs)
>  - Requires a hard reset to recover
>

Adding to this, ASUS TUF B450M-PLUS (BIOS 4622, Athlon 3000G, xHCI
[1022:43d5] and [1022:15e5]) also has a similar freeze. Details:

    https://lore.kernel.org/all/87tsk8p0tc.fsf@dilluti0n.com/

If a reworked version of the original change comes up, please Cc me --
happy to test it on this board.

hsk
