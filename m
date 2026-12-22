Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=50.85.12.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797932551;
	b=SkigFaYEJTgfKrIk2+Wgr0PFR41v5ZirrAzJJBK2372hRkcB+bgKD6hIOpsN9Ivpltxn
	 3c7eR4PqUpdnk+PXfys/7dX0OhHi5D3z6eFIqfXHJo4g8oQff+NesdEIul0sm73sWKgrB
	 HvzPF3vbiIFEyLqydvpBmZXd3rJIM6bK3VTHDr85tRZPYxij4013lK4Ulu6dRBwVvfEWD
	 ACiZiymvTIt6hsgwo0h7JjRK7cvwxVwAn9b2zYmlAA0Wn657RJp/mKgY7bAsvDzDTvTHq
	 8M8RH6s9bWBZ/5cVqf/VUGftxYLqKPgdEkkidzgbB4tnFRhVX+RmHRJIfH+/5+3ROkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932551;
	h=DMARC-Filter:MIME-Version:Subject:Content-Language:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Bar:X-Rspamd-Report:X-Rspamd-Score:
	 X-Rspamd-Action:To:Received:Message-ID:Date:From:DKIM-Signature;
	bh=aQ77t8cnxnpwrLIV6UZymzarkuvQUFjQvPGmMouoJZ4=;
	b=J7WW/Hq139RGQ6WiO85molsBXcorXlFmuw/lpIfQNgMMPKfHoR9vcXM84hAsAf6MLzSn
	 CyXM6fCVIA1cIgIK/nFzRSSKZR/kKju3ly0ZzXFHZVC4J5B6cRw7DNkq6JDevetZ5d6+u
	 CrFNQKt37O97JWJe3uQVt2fS8ecWw+t4rfudLR1KgIFn9xz14X2/XRyqY99Xd46TKjF9K
	 bbSltaSk9U10/OjxTYK4T6nZUVzPTxpvNdWJSVmDgshKevZr0D7vW3n3fRwzCgd2BHvPn
	 oW9vpAb36fCargK4KCw3U4+XdWh7Doim+uMJW58atuB/jSvlGBDgL1iNQ/SFDdLacuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=duck.com;
	spf=pass smtp.mailfrom=duck.com;
	dkim=pass header.d=duck.com header.i=@duck.com header.a=rsa-sha256 header.s=postal-KpyQVw header.b=D5p+pb1J;
	arc=none smtp.remote-ip=50.85.12.2
Received: from smtp-outbound25.duck.com (smtp-outbound25.duck.com [50.85.12.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8C78606A31A
	for <regressions@lists.linux.dev>; Tue, 22 Dec 2026 09:42:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8C78606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=duck.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=duck.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=duck.com header.i=@duck.com header.a=rsa-sha256 header.s=postal-KpyQVw header.b=D5p+pb1J
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Subject: [REGRESSION] Bluetooth: LE link dropped after 2 s if remote features
 take longer
Content-Language: en-US
Content-Type: text/plain;
	charset=UTF-8;
	format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Bar: /
X-Rspamd-Report: FROM_DN_EQ_ADDR(1) R_DKIM_ALLOW(-0.1) MIME_GOOD(-0.1) DMARC_POLICY_ALLOW(-0.5) R_SPF_ALLOW(-0.2) R_DKIM_ALIGNED(-0.1)
X-Rspamd-Score: 0
X-Rspamd-Action: no action
To: regressions@lists.linux.dev
Received: by smtp-inbound1.duck.com; Tue, 22 Dec 2026 04:42:22 -0500
Message-ID: <A24981BA-B5DB-4891-B2C7-A524B7CFB6E9.1@smtp-inbound1.duck.com>
Date: Tue, 22 Dec 2026 04:42:22 -0500
From: jabla3000@duck.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=duck.com; h=From:
 Date: Message-ID: To: Content-Transfer-Encoding: Content-Type:
 Content-Language: Subject: MIME-Version; q=dns/txt; s=postal-KpyQVw;
 t=1797932543; bh=aQ77t8cnxnpwrLIV6UZymzarkuvQUFjQvPGmMouoJZ4=;
 b=D5p+pb1JOE8i0Cq3gDr5ImAmQeyFVbEMrDJZ5CGX4+OZpZpul4jLSG+SZwsLYhWxVAplW2KqT
 Ijo4rK8g0LmwF5CSBCXX21l5EtojAv/aEMSb/tVsGDmQefz11lPzrsjUo9Jv5H6jocwuFcxbUId
 R9u/uT2pk8FVSO2Fd24u9Pk=

Hi,

LE devices get disconnected 2 seconds after connect since v6.19. The
report is on linux-bluetooth. This mail only adds it to regzbot.

#regzbot introduced: a106e50be74b https://lore.kernel.org/linux-bluetooth/C3390118-87EF-411C-9D13-C56A46A07815.1@smtp-inbound1.duck.com/
