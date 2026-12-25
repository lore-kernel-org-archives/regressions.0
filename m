Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=89.107.70.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798214873;
	b=gXYlH8L4KF8ovCiSaNiI4EpEeBmflWLE0PGEJhMv1U77qM9Ygr/keOgvqHUQ4xATlZ6I
	 bnCAPmYY+foatcha1bM94i1gTz69HvMhjr8H7OwjnoJueULT+GQN/oeNQL/xEPh7HRrld
	 dSugckgSw2/YFv0eyHv12qs6lsUIYDuSE4+r6Geo27dqIbmj55mUxta1Qo3s58CztALjH
	 X1Dw0Rebt60ClD2dNwdqBNaHxhlgU6VUJ8FGR3ajs806Jv6HupAA0qxXleFleyc8bSfcW
	 Qd3KEoGOWhJ4GkoOi1pY1V00ixIB2TGOzw0e/CCUlVYLYQ93NSGgTNwcZXBEtdufbEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798214873;
	h=DMARC-Filter:Received:X-Spam-Status:X-Spam-Tests:Received:
	 Received-SPF:Message-ID:Date:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-PPP-Vhost:
	 X-Virus-Scanned:X-Virus-Status;
	bh=wTybRKRoeVk4btxnzt09cXCgRM/HFQyklK37hOMqywc=;
	b=EdHX8xYo5708F9C0HqHkiQB6F8xxgBZq6h3yitLiA4YNIbbvSmEmv7SWRulUtqybQK/u
	 pkRx01YlTsx1/2YiJ66sUk1dO4NSYtsv/4n6U9Sd/ollM5HYktk+AnPiKDjA81pe3bKuL
	 4bayB4iLlYHcZs8FbBD55ybHAzsoHoilcqIZ4INZymXKRkyuF7NYfHHxfAEgMwyPu1HxM
	 EgO+LPJXgHJep2urOXS0v408RBYy7MvFHpvlbmFMhJPWL+hH4TX3Ja/cTzgF51zzfxC/q
	 HtkO9ovLeZhMVzSnFs+Z/yyEeZMJTytlxJpAsbWG9QUPEtobEJYOnzrYzEuzxJf+k8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=11110b.de;
	spf=pass smtp.mailfrom=11110b.de;
	arc=none smtp.remote-ip=89.107.70.8
Received: from sm-r-018-dus.org-dns.com (sm-r-018-dus.org-dns.com [89.107.70.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD309606A31F
	for <regressions@lists.linux.dev>; Fri, 25 Dec 2026 16:07:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD309606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=11110b.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=11110b.de
Received: from smarthost-dus.org-dns.com (localhost [127.0.0.1])
	by smarthost-dus.org-dns.com (Postfix) with ESMTP id 4F9FFA499A
	for <regressions@lists.linux.dev>; Fri, 25 Dec 2026 17:07:44 +0100 (CET)
X-Spam-Tests: AWL=0.419,BAYES_40=-0.001,DMARC_NONE=0.1,
	RCVD_IN_HOSTKARMA_BL=1.5,SPF_HELO_PASS=-0.001
Received: from ha01s029.org-dns.com (ha01s029.org-dns.com [62.108.32.109])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits))
	(No client certificate requested)
	by smarthost-dus.org-dns.com (Postfix) with ESMTPS id A7D69A4878;
	Fri, 25 Dec 2026 17:07:42 +0100 (CET)
Authentication-Results: ha01s029.org-dns.com;
        spf=pass (sender IP is 92.206.49.73) smtp.mailfrom=s@11110b.de smtp.helo=[10.0.0.30]
Received-SPF: pass (ha01s029.org-dns.com: connection is authenticated)
Message-ID: <0729fb71-dfca-424e-a0de-0355700c2962@11110b.de>
Date: Fri, 25 Dec 2026 17:07:41 +0100
Subject: Re: [REGRESSION] 6.1.191-rt71: boot hang on uniprocessor PREEMPT_RT
 after "rcu: Fix rcu_read_unlock() deadloop due to IRQ work"
To: Sasha Levin <sashal@kernel.org>, stable@vger.kernel.org,
 rcu@vger.kernel.org, linux-rt-users@vger.kernel.org
Cc: regressions@lists.linux.dev, Joel Fernandes <joelagnelf@nvidia.com>,
 Frederic Weisbecker <frederic@kernel.org>,
 Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
 "Paul E. McKenney" <paulmck@kernel.org>, Boqun Feng <boqun.feng@gmail.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
References: <b2df3351-244a-4878-bfdc-ae1a1c1add8f@11110b.de>
 <2026-12-24-1-daily-reply-0001@kernel.org>
Content-Language: de-DE
From: =?UTF-8?Q?Sebastian_Drey=C3=9Fig?= <s@11110b.de>
In-Reply-To: <2026-12-24-1-daily-reply-0001@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-PPP-Message-ID: 
 <179821486016.874407.5742003535865639913@ha01s029.org-dns.com>
X-PPP-Vhost: 11110b.de
X-Virus-Scanned: clamav-milter 1.4.6 at smarthost-dus
X-Virus-Status: Clean
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list

On Thu, Dec 24, 2026, Sasha Levin wrote:
 > It is missing its follow-up, "rcu: Fix racy re-initialization of irq_work
 > causing hangs". Takuo Koguchi posted a 6.1 backport of it:
 >
 >  https://lore.kernel.org/stable/20261224022416.30554-1-takuo.koguchi.sw@hitachi.com/
 >
 > Queued for 6.1, thanks. Could you check that it fixes the hang on your
 > board?

Yes, it fixes it. 6.1.195-rt75 plus the queued backport (and without our
revert) boots on the uniprocessor SAMA5D4 board: one boot from a test
loader, then 10 reboots and 10 full system reboots in a row with the
board's application running, no hang and no RCU warnings. Before, every
boot of 6.1.191-rt71 .. 6.1.195-rt75 hung within 3 seconds.

The same patch on our quad-core i.MX6 board (same 6.1.195-rt75 source,
CONFIG_SMP=y) boots and runs normally as well (6 boots).

Tested-by: Sebastian Dreyssig <s@11110b.de>

Thanks to you, Frederic and Takuo for the quick help.

Sebastian

