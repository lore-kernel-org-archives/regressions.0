Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.133.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796148099;
	b=ciTxfBuBcs3QBlqVT9hl1eCG0pLXlhPXw/uFH2/CLdhz31qS7lrOQZUPuh3mlzIuuxHu
	 C8vEVuf1HKnbZyA5aEYfQkmYhLLMb1T/NVNPsQCyCOV07+Dzl5B7FkcZhQ8NsA1vkf4br
	 WT84ZKJE2YbJDLpHXbgfDB859UsOcuZ3kou74PVyt8pEG3BfC/35DfIpo4J1O+F51JLAm
	 eWDJuuZKMDDacBf7vyCyrf5IO53EKf78YW0CXGipXQzghp2zRcVLUxRob0B1qSFcfNRoX
	 7miLb1LssJa8b7irqK2ZCElufux/Ztfyw2RdLfZ2LAZPJDvgx9o9NOfE5jSUAqypRMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796148099;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=dTahpA8c6QuEP5GNFjcj5OYtLs2XhRr5Pmp9mTtn5h0=;
	b=OmF6yeikngCmRGT4AoxxQuuR9IBawhZJex8wFAVLx4qYw0L+SkepCCh0HUciMJmoijwq
	 K7nWqku+EaYNMgO/zs+nKkhUk3+mbMUoUfSusfi/BVy0AP86ni1Ln9y3Qs/+L1QRMVSgf
	 xhvTDhDFF/QRTxwMpbduufSnVpL205LJY0WKXrrxEf8L+hJKuIUp4Mm7CDDRzyZFgAZX+
	 xZhnQBP8itr2AArdWdnopm+d5H6Fa4av6L+57cZ7anq8FwCvllyYxzJktk72GNFOPWMDF
	 F9xYqW1bnHbY33T4ycYYRL7HA4YiegMUvz7Ja3LPkoffULNHvahc9rlrnfWzai8YClQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=wunner.de;
	spf=pass smtp.mailfrom=wunner.de;
	arc=none smtp.remote-ip=144.76.133.104
Received: from mailout3.hostsharing.net (mailout3.hostsharing.net [144.76.133.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAE0F606A31A
	for <regressions@lists.linux.dev>; Tue,  1 Dec 2026 18:01:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAE0F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=wunner.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wunner.de
Received: from h08.hostsharing.net (h08.hostsharing.net [IPv6:2a01:37:1000::53df:5f1c:0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "*.hostsharing.net", Issuer "GlobalSign GCC R6 AlphaSSL CA 2025" (verified OK))
	by mailout3.hostsharing.net (Postfix) with ESMTPS id AFAA0C25;
	Tue, 01 Dec 2026 19:01:29 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
	id 83092602178B; Tue,  1 Dec 2026 19:01:29 +0100 (CET)
Date: Tue, 1 Dec 2026 19:01:29 +0100
From: Lukas Wunner <lukas@wunner.de>
To: Thomas Belway <thomas@belway.ca>
Cc: linux-pci@vger.kernel.org, Bjorn Helgaas <bhelgaas@google.com>,
	regressions@lists.linux.dev
Subject: Re: [REGRESSION] v7.3: boot hang in PCI enumeration on AMD EPYC
 Rome, with pcie_ports=native (ANFE unmask on 1022:148a?)
Message-ID: <aw8LeULYb4w3CXzd@wunner.de>
References: <a138596b-9ff2-4484-abd1-9c4784f0a106@belway.ca>
 <aw6pM41ZRPDSqHfi@wunner.de>
 <d3y8iYKLUkXhUZOqYU6TSo8cGFQ16giDP20qvY9kiaCMRyknFpTm35qLO6nPQxkdKgY2wOYBV3N4rjNxyg9j22imqmDTFrYoBnNrVoZQBPY=@belway.ca>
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
In-Reply-To: <d3y8iYKLUkXhUZOqYU6TSo8cGFQ16giDP20qvY9kiaCMRyknFpTm35qLO6nPQxkdKgY2wOYBV3N4rjNxyg9j22imqmDTFrYoBnNrVoZQBPY=@belway.ca>

On Tue, Dec 01, 2026 at 05:45:42PM +0000, Thomas Belway wrote:
> Wow, thanks for the reply! Not only did I test the patch to prove it
> doesn't solve the problem, proving your theory becaues it went past
> c9:00.0 but hangs at the next function c9:00.2... But I found that the
> AER reporting option was under the NBIO tree - so I missed it when I
> configured this bios. Setting this, the issue no longer occurs.

Thanks a lot, good to hear that the problem is resolved!
Let us know if you do come across other issues.

#regzbot invalid: Resolved by enabling native AER in BIOS
