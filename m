Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.210.214.84
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795983737;
	b=c2/l1cpMQrslgVa4Jg/w/XuHDO30WqHvZ1dDwyNYtJllsGFu0AryvAAFzrDzwdJlZehc
	 5PjqDJshpG+u6xAaAw3q8KUL8LQwKrZAR44BKWU0Zn9FftBbjqZta4s9IMLZQB9prlQYd
	 t+erLAAHJucSKYPXPGHSI3mmCF6n5fu8Z5F6+bX2ZMy8G4wuSr4W72UtYm5WaAto13+h0
	 O7vpDZVzyZFT4DC/WizbPwaeOPxiPaWJb7fc/32BZGLKr1rkuwMSfbP0iy0qoxPYqenXj
	 IYeZaeA+p/SYX0cD4ymhM2Iq51CZSnPIgBt3M031Co4Azv925wGemivdV22RDDd4kKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795983737;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=D2w2iHbhgpsi5thLd/JRCvBdkgWG9WO8QhL034HDt+s=;
	b=Ba9pnrMM9y1F9nIjvjK1zTl9ZQtnwOnN+P3//J20t8L1N9HQHfaPx/l64fd/KFpJLtQh
	 SZqi/dgQbL3vmJITU/++TVBI1DqaCpIMbcUV9zsW4tGnXKRLVcRl22FtIT6UVi2U379SI
	 fekhNZZKR6XYR8XXo76jwO9xbdx4Gu/VdjpRtHlaHlHdnN7ek1pOiUofFvLeK+lRoUIF1
	 tM7jgsERQF24Wklr7yelPPVtefX9wyl1+p1kWeOxPP99YLRwBxiYmqqCy7pfYVFPZi5LG
	 Dp548VSYAMJcbID/je4hEh3gFcorNKp+Y3BNRXfdzPJ7hungHvEUjMMTnseyPd3H/vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codewreck.org;
	spf=pass smtp.mailfrom=codewreck.org;
	dkim=pass header.d=codewreck.org header.i=@codewreck.org header.a=rsa-sha256 header.s=2 header.b=bQgvSsbz;
	arc=none smtp.remote-ip=62.210.214.84
Received: from submarine.notk.org (submarine.notk.org [62.210.214.84])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4583606A683
	for <regressions@lists.linux.dev>; Sun, 29 Nov 2026 20:22:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4583606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=codewreck.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codewreck.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=codewreck.org header.i=@codewreck.org header.a=rsa-sha256 header.s=2 header.b=bQgvSsbz
Received: from gaia.codewreck.org (localhost [127.0.0.1])
	by submarine.notk.org (Postfix) with ESMTPS id 7CD8C14C2D6;
	Sun, 29 Nov 2026 21:21:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=codewreck.org;
	s=2; t=1795983722;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=D2w2iHbhgpsi5thLd/JRCvBdkgWG9WO8QhL034HDt+s=;
	b=bQgvSsbzmq6oS60NxTFIZ5VYO+iCzEBH0TISasa52jJrjbTZ723oA2FwPlN5b2+vntiWjD
	0084sh8i+pbjiKp3DrA+6FSNfzWBa9xQdmmVDSqnhfI/e/+3v1AnfqxXQdhtoOGAAg+LZf
	BumGWzZ4ptXmcFQnSz85Y5G+3mg9Zzqp4DbLUhyomtTRz5twAPOVpVNXqa6xEoy1aSVdgy
	4SLim3gQOo/DLWz18yAesTm7Mo4lcAijlomOhZ6rMcDR1Uu+cJy4R7hkoNDL2ShJuFFe+6
	lTk7ONjOqh3sH5B/r5tRAviYm2qmC7MVl3YEkK5n7JgVoCahsE6KJ/Rp4z0egw==
Received: from localhost (gaia.codewreck.org [local])
	by gaia.codewreck.org (OpenSMTPD) with ESMTPA id 6fca488b;
	Sun, 29 Nov 2026 20:21:57 +0000 (UTC)
Date: Mon, 30 Nov 2026 05:21:42 +0900
From: Dominique Martinet <asmadeus@codewreck.org>
To: Sasha Levin <sashal@kernel.org>
Cc: stable@vger.kernel.org, luiz.von.dentz@intel.com, eadavis@qq.com,
	marcel@holtmann.org, linux-bluetooth@vger.kernel.org,
	syzbot+10bd8fe6741eedd2be2e@syzkaller.appspotmail.com,
	Dan Carpenter <dan.carpenter@linaro.org>,
	Dominique Martinet <dominique.martinet@atmark-techno.com>,
	Salvatore Bonaccorso <carnil@debian.org>,
	regressions@lists.linux.dev
Subject: Re: [PATCH 6.1] Bluetooth: L2CAP: Fix corrupted list in hci_chan_del
Message-ID: <awyJVs8v4eaeR8Fh@codewreck.org>
References: <20261127080307.3214776-1-dominique.martinet@atmark-techno.com>
 <2026-11-28-1-daily-reply-0024@kernel.org>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <2026-11-28-1-daily-reply-0024@kernel.org>

Sasha Levin wrote on Sun, Nov 29, 2026 at 01:59:51PM -0500:
> > This fixes the following trace by reworking the locking of l2cap_conn
> > so instead of only locking when changing the chan_l list this promotes
> > chan_lock to a general lock of l2cap_conn so whenever it is being held
> > it would prevents the likes of l2cap_conn_del to run:
> 
> Thanks, but this is superseded by the copy already queued for 6.1:

This mails predates your copy, but yes, I was too lazy to reply to your
notification just ignore this. Thank you for taking care of it.

FWIW I checked we resolved the conflict the same way (give or take
whitespace), so feel free to add a reviewed-by to your queue if that's
the kind of things you do, but don't go out of your way if that's a
hassle.
-- 
Dominique Martinet | Asmadeus
