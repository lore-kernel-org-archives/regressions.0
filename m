Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.63.162
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206271;
	b=cr/b4M4HT2TiMgzFEre40dpPV0cquM3hWDt0Rlr85oShd5DFk0Q8KbULPNY/eb6nicDU
	 N+FyOsyVGBtsk3opO2/7RXl1IcT7y23fwUG5WFkmZR0M0Ph4K4sHm+MaKbeeEbJzibTXU
	 mw6wWc60smoqUoNb/lRSExoUvQS6Uwywb98r9JTDZTrAxLZvDGhCa7zMWASuSE9GRKnHJ
	 6Adjt60UKZiVQxvSeyCmdMJxPsjMmm8jkCQ+19TpG1EIOtzMi/78lmK6OyW9HySy3IfEt
	 UDFp0sZZ2aBZbQM3JHopuhBDrvaP34iT8YbSvJqLDd9Z4Xj39eugKU5yasUBRCBARWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206271;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-Rspamd-Server:
	 X-Rspamd-Queue-Id:X-NC-CID;
	bh=tuBZgOzZhwkZERIhteRVm/EoENwCxuGVZT4DGG0KnCA=;
	b=JdUcMHQMICBb8bFpQmLB5kJ8PeurYYzuoprp7ZRVGNIvMFdeBTLggCejQyveig0NC48e
	 FCtLopy4gHZWdLmWFrCtJd6SwllJMNHoq1ZSu2+zY1IdcGNFvShkofKawmCRMJyX9oxpo
	 KuzFJXtWFI/EhCAcE4aasUW6AaiCxUrPyzae14aK0JQRiDiqGJUqKqYpOOuWs1xxSflav
	 rd5146kv1mkh2ziQ2DgosfV6J/t2bM/P6EXXZfAk+EWeRDJ5l3aexndErvPJ9xe/QTdbk
	 rPKv1AJWg7Rt9xAS5Pj5k9JHAN23XIw85Zqp6goCNMBwzZ/480++olXy50YrF15Fmqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=VJwDRjit;
	arc=none smtp.remote-ip=188.68.63.162
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [188.68.63.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DC1560A5BCC
	for <regressions@lists.linux.dev>; Wed,  2 Dec 2026 10:11:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DC1560A5BCC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=VJwDRjit
Received: from mors-relay-8201.netcup.net (localhost [127.0.0.1])
	by mors-relay-8201.netcup.net (Postfix) with ESMTPS id 4jfYRh4WW2z45n4;
	Wed,  2 Dec 2026 11:10:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1796206240;
	bh=1dh3s0BHd1Ih4FUoV3js23g+mj1Sd825yYUVZyhqnmc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=VJwDRjith/ustDQZr7zqb7qSh4kiN1Ra4DUAWtAauE+m/SjLj7I3EdedmXsZyiL9m
	 CH/H7Zd/VaXV6ILLmSUskNNl4MqZNkjbHQ9iSqvTYTojEjIG8b8toA2Q6rE+81skAG
	 iy3mjjEi2p8l1V9z0FfAuhIkTPrn4Zcti9cWYO9IuQNbtOUHpP/AoSQs5mnUtN+lB7
	 oN2BgquUzXddITknqc7POQTINOBk9BAxFSJ9hlKnvLb+R+BklL5QJa/Qd0h1yrFMyN
	 tAxF44iXcIZqbHhWoDHsOuZ3+XZ5ZUO8BIi2gxlInqR/v25SF/FXzxO3/SUqMnI3Wb
	 duDRuWSqXpYXg==
Received: from policy02-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-8201.netcup.net (Postfix) with ESMTPS id 4jfYRh3mctz4DQq;
	Wed,  2 Dec 2026 11:10:40 +0100 (CET)
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy02-mors.netcup.net (Postfix) with ESMTPS id 4jfYRf5159z8sgw;
	Wed,  2 Dec 2026 11:10:38 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id 396E15F9D2;
	Wed,  2 Dec 2026 11:10:32 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <1f23ba10-a4d1-4d59-b869-1d29975cb852@leemhuis.info>
Date: Wed, 2 Dec 2026 11:10:30 +0100
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 2/2] usb: misc: onboard_usb_dev: don't defer probing
 after the device is configured
To: James Clark <jjc@jclark.com>
Cc: Alan Stern <stern@rowland.harvard.edu>,
 Matthias Kaehlcke <mka@chromium.org>, Johan Hovold <johan@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Bastien Nocera <hadess@hadess.net>, Arnd Bergmann <arnd@arndb.de>,
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
 Douglas Anderson <dianders@chromium.org>,
 Robert Nelson <robertcnelson@gmail.com>, linux-usb@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-gpio@vger.kernel.org,
 regressions@lists.linux.dev
References: <cover.1794018128.git.jjc@jclark.com>
 <e0e60a57c500ffbdb6addc268d41b7dcc4cf6c4a.1794018128.git.jjc@jclark.com>
 <6c9a5589-914f-4330-b3cc-4ccd7d82fb59@leemhuis.info>
 <2026120143-earplugs-cyclic-e886@gregkh>
 <9a10ba9d-d6b1-4d85-9b38-eb1e2acba09b@leemhuis.info>
 <20261201115842.3173386-1-jjc@jclark.com>
 <2026120147-snuff-praying-afca@gregkh>
From: Thorsten Leemhuis <regressions@leemhuis.info>
Content-Language: de-DE, en-US
In-Reply-To: <2026120147-snuff-praying-afca@gregkh>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-PPP-Message-ID: <179620623285.800880.4385033503100878381@mxe9fb.netcup.net>
X-Rspamd-Server: rspamd-worker-8404
X-Rspamd-Queue-Id: 396E15F9D2
X-NC-CID: qCoKpFAGaM9HKXJ9R//oG3yhREiXYj79/2Eme2oz9/+ByeMH/Z0=

On 12/1/26 13:41, Greg Kroah-Hartman wrote:> On Tue, Dec 01, 2026 at
06:58:42PM +0700, James Clark wrote:
>> On Tue, Dec 01, 2026 at 12:53:09PM +0100, Thorsten Leemhuis wrote:
>>> See "On the BeagleY-AI, this results in a probe loop, which has broken
>>> booting since commit f918e3804498 [...]" quoted above, which is a
>>> 7.4-rc1 commit.
>>
>> That's right. The bug in onboard_usb_dev is old, but the regression is
>> new: the BeagleY-AI boots with 7.3 and stops booting with 7.4-rc1
>> because of f918e3804498.
>>
>> Maybe the best solution at this point is to revert f918e3804498.
> 
> That's fine with me, it's not a USB patch :)

James, given that we get closer to -rc6 and you seem to known how to
submit patches, could you be so kind to submit such a revert?

Ciao, Thorsten
