Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.11.79.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796511222;
	b=Zidn21AKXY5UeHILklSSOpGxLn/YvwTo+qtcEgoWlzdD0h80qXWLszCcWX01BWQSV6/a
	 7R4iE9kWr6SUziUcsmgh7rspjOu5s+rO24mflnQK0qL0fmgAVT/IWLKqXPmhXoNZvhNLj
	 vJgkl0HmJ078XRSSQM7b13WPMvuvCFu4q/qZu20cyuID4/XeEvVJFQkI/uh8Wb90Yd9Yh
	 RqBfTZN2VVWA0MnTzIPx8ISolUDdFXJPjCTmalpn7zEWWjRs2qXrGzUMmUnOlq4soIet6
	 1xWkIw2POD9GGPeOQOAIkoDrQy/HXB9dDfjBdRyz44MQTqE7S2OU0jfdCzGWeKQcTTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796511222;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:X-Mailer-Info:Subject:
	 From:To:Cc:Date:Received:Message-ID:X-MailerSend-RecipientID:
	 Feedback-ID:X-MailerSend-MessageID:In-Reply-To:References:Reply-To:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=OB9Zm28BTwYIaQSsGGmc9ugCM75XWsn8YyMfqSY6GoA=;
	b=osXNox5ome1RYQMEZB4szyccS2VbrzZbj9itQkSOObdMSQE/FgGMdiY6DxsE+n5l1oUy
	 jX2VzDJn3tgvx/CRkB6W7lWRnDgikWMFRVl6ltq7VmjZvM8O6xoTLqWSTeOrCphxbJ3m0
	 MvbMR+SEJwnkA1zldqYLzA+Pp8sbupEn7aV8DBbIxhK3mqtuKhrGMHx4bVJOdCMwnjImD
	 9fG0krVJ96YpJeNePlZqLKJuO72MoGdYZMoJYOyDbOF7QlbHu+uA5b3Ja+czCAF6ROvgE
	 dMseHfATFAlTy1vjIa6NLO5gv5RgKG8Rr7frOwwA2DjtFhA92oEoVBpLb3RplVn+eng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hatchling.org;
	spf=pass smtp.mailfrom=mta.hatchling.org;
	dkim=pass header.d=hatchling.org header.i=@hatchling.org header.a=rsa-sha256 header.s=mlsend2 header.b="8HavBs/f";
	dkim=pass header.d=mailersend.net header.i=@mailersend.net header.a=rsa-sha256 header.s=ms1 header.b=H1QdGZUc;
	arc=none smtp.remote-ip=212.11.79.129
Received: from mail129.mailersend.net (mail129.mailersend.net [212.11.79.129])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1D9E606A334
	for <regressions@lists.linux.dev>; Sat,  5 Dec 2026 22:53:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1D9E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hatchling.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mta.hatchling.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=hatchling.org header.i=@hatchling.org header.a=rsa-sha256 header.s=mlsend2 header.b=8HavBs/f;
	dkim=pass (2048-bit key) header.d=mailersend.net header.i=@mailersend.net header.a=rsa-sha256 header.s=ms1 header.b=H1QdGZUc
DKIM-Signature: a=rsa-sha256; bh=OB9Zm28BTwYIaQSsGGmc9ugCM75XWsn8YyMfqSY6GoA=;
 c=relaxed/relaxed; d=hatchling.org;
 h=DKIM-Signature:X-Mailer-Info:Subject:From:To:Cc:Date:Received:Message-ID:X-MailerSend-RecipientID:Feedback-ID:X-MailerSend-MessageID:In-Reply-To:References:Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
 s=mlsend2; t=1796511215; v=1;
 b=8HavBs/ffcqv3A5DUC1iiygjmZUZ+b8B01arpRZR/wbTlOn8Fcy4rJDKsIHGRp+kMtS0jmV+
 f1AAYsxk/Ba8TywClNlu4JnmYMV4NZEQgBuxWnMclZ97x52wrVExBDDSieNXdXnTxNx5q5RfhD5
 tzjo+IguaY89jXjl1YEWcupQ=
DKIM-Signature: a=rsa-sha256; bh=OB9Zm28BTwYIaQSsGGmc9ugCM75XWsn8YyMfqSY6GoA=;
 c=relaxed/relaxed; d=mailersend.net;
 h=X-Mailer-Info:Subject:From:To:Cc:Date:Received:Message-ID:X-MailerSend-RecipientID:Feedback-ID:X-MailerSend-MessageID:In-Reply-To:References:Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
 s=ms1; t=1796511215; v=1;
 b=H1QdGZUc2yCJxMdVcs0GsXMC56YZuMTeg5drgyEPGhZOYCr0AUSRlVWULj7nhJhKY7UsfAa6
 PDY8Q3zIHoD1uivP0X7GuulcTaFKtfnzRMoKOSWeyl11JjCnzuuXFJMuTTq/nwyBkM6lhgM7g55
 BUNYKrLLu0YlHoNNVWcIjqohuV335eirSlRpF5X1xjVzhot5Llb+dE4WoHaZ2JRf46GHJisl6XM
 ajRkz8OIOoFptBts0gNyRd9U632NDmMqWyjEgdb2pTWqvdOxf4cjHYqSo5gJHqgsd9EpyHNR0zC
 FAxDNJf4X/xzXGaZXBrEu0anUteuuINyaMhGk5sI3ndPg==
X-Mailer-Info: 10.AZlZWY1xGd.AZlZWY1xGd0MTN5UzN.yV2ZyV2czl2buNHQsl2c0NnLslmb1
 hnLkVmd.gNiFDN5IjY4MmZiJTOhFmNwImMiFmNiZ2K0MTN5UzN....
Subject: Re: [regression] WOF compressed files broken in ntfs3 since 7.0-rc1;
 fixes exists, but are ignored
From: Senjin <senjin@hatchling.org>
To: Thorsten Leemhuis <regressions@leemhuis.info>
Cc: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
 Linus Torvalds <torvalds@linux-foundation.org>,
 ntfs3@lists.linux.dev,
 linux-kernel@vger.kernel.org,
 Marcin Mennemann <marcin@mennemann.net>,
 linux-fsdevel@vger.kernel.org,
 regressions@lists.linux.dev,
 Christian Brauner <brauner@kernel.org>
Date: 05 Dec 2026 22:53:35 -0000
Received: from 10.8.6.187 by 10.132.0.99 with http; 05 Dec 2026 22:53:35 +0000
Message-ID: <6b1495ef2acb3de3cb336b4d@mailersend.net>
X-MailerSend-RecipientID: 6b1495ef2acb3de3cb336b4d;6b1492b8cfb29aa60b2ba6bf;r9084zv9678gw63d
Feedback-ID: r9084zv9678gw63d:MailerSend
X-MailerSend-MessageID: 6b1495efb64cfe4a8189b502
In-Reply-To: <43983966-5807-4267-a81d-02e9fea2d7fc@leemhuis.info>
References: <43983966-5807-4267-a81d-02e9fea2d7fc@leemhuis.info>
Reply-To: senjin@hatchling.org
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
Content-Transfer-Encoding: quoted-printable

(Resending as plain text, my first reply was rejected by the lists
for containing HTML. Sorry for the duplicate.)

Hi Thorsten, all,

Thanks for picking this up. Marcin's patch is the better fix of the
two: it is smaller, handles the case in ntfs_llseek() by falling back
to generic_file_llseek_size() as before the regression, and also
covers deduplicated files, which mine does not. Please consider my
patch [1] superseded by his.

I tested it on 7.3.7 against WOF compressed files on an NTFS data
volume: without a fix SEEK_DATA returns -ENXIO and cp produces
all-zero copies; with Marcin's patch SEEK_DATA/SEEK_HOLE return 0 and
i_size, and cp copies match a plain read byte for byte. A regular
uncompressed file behaves the same either way.

Tested-by: Senjin <senjin@hatchling.org>

[1] https://lore.kernel.org/ntfs3/6adc95fc26efdd1658b01fc5@mailersend.ne=
t/

Thanks,
Senjin
