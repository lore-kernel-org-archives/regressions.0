Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798756779;
	b=ypGbGvsPV5Z95wwWJfKsdRaJ6RR9XDHpNC+j3ZP+xFzA648N8IrdZVC7mlmpGGA0wKqe
	 J1q6WivoBESlKtdXx3IUQNHCEF8mO+6lhbjaOgzCNZnlT47r/M8BXIgSK0p0XizYgao4y
	 Jus/5ioOkQp1z9t6ysoXw9DJ4BJI2Q+MJkiCzF9KGriubKA6Q91X3YsijJ1PqhxzpPYKe
	 EGZPco1jrYlZq74z3YqK15cXB8Qp+83n8VI1OqJ1QpDO0RxWKJK8mDYRzL9RvyrFLR+f1
	 PUASLjrvVDyi4Ghe2x1Prw9e374PllLUc1bQs8HJWcPW16tuRFH7uoqcrAHVHYFz6xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798756779;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ugOUc9ZdYxXm843noxasGDfzxvBGpUuFtVWhmQ1QDeY=;
	b=JXU6KPJlScTrJOmwM82JkAKd5UkCU09Dr0dNz+yDYkBryBGsJlkCxVrpJ37vcc/RKvWg
	 TqbPeRPwPmxY7RjbsaBl6umty0PMW8hk3R6s/D/UkfGAfcL7IvClOhmbigYC5QaxieyBC
	 t+F51bIDHhzPTl8QOGtE91TvGME9tTbD6l1npruw1rdHV7Dk2D8w72jzk+fpEReBWLxKy
	 /uu16gSFFgiyQzc0g0nZdvuWrkIJYrv8b7tkUzVvsADKROFtcg6Dvae5a/jqC1846euzK
	 aVt4pLUJ7AwuQ1urzgcaDhT5ymVfWHpvy8D9Dkm2wg4PMGVV29QkD/aWXdzaty5VKcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	arc=none smtp.remote-ip=95.215.58.147
Received: from out-147.mta1.migadu.com (out-147.mta1.migadu.com [95.215.58.147])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACFED606A685
	for <regressions@lists.linux.dev>; Thu, 31 Dec 2026 22:39:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACFED606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
X-Envelope-To: regressions@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=ugOUc9ZdYxXm843noxasGDfzxvBGpUuFtVWhmQ1QDeY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798756771; v=1; x=1799361571;
 b=upShTPUNH5yqDhuE2CGC1i5lJHiLBD2pX9dJHYktWYmrgLWm0Hoe6i5aA1+/h93XCuAh4XuJ
 DkGIcRTAEZ8XyRPo+nBzf/lq3U4WXGmot/E5/yE/hkBqksrEChn4TIrc7ZYFGv2P3sH8Q1B+Ko9
 M1XyGk1W5t1+9efM/3ygY690=
X-Envelope-To: regressions@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id b9196b9f22a9029c;
	Thu, 31 Dec 2026 22:39:31 +0000
X-Mizu-Trace-ID: b9196b9f22a9029c
X-Migadu-Flow: FLOW_OUT
Date: Thu, 31 Dec 2026 22:39:29 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: Danish Khateeb <danishkhateeb03@gmail.com>
CC: Christian Brauner <brauner@kernel.org>, Paul Moore <paul@paul-moore.com>,
 Serge Hallyn <serge@hallyn.com>,
 =?ISO-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>,
 Stephen Smalley <stephen.smalley.work@gmail.com>,
 =?UTF-8?Q?Ondrej_Mosn=C3=A1=C4=8Dek?= <omosnacek@gmail.com>,
 John Johansen <john.johansen@canonical.com>,
 Georgia Garcia <georgia.garcia@canonical.com>,
 James Morris <jmorris@namei.org>,
 "Dr. David Alan Gilbert" <linux@treblig.org>,
 Adam Williamson <adamwill@fedoraproject.org>,
 linux-security-module@vger.kernel.org, selinux@vger.kernel.org,
 apparmor@lists.ubuntu.com, linux-fsdevel@vger.kernel.org,
 regressions@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_v3_1/2=5D_Revert?=
 =?US-ASCII?Q?_=22userns=3A_security=3A_Infor?=
 =?US-ASCII?Q?m_LSMs_of_capability_check_during_userns_creation=22?=
In-Reply-To: <20261231222639.161011-1-danishkhateeb03@gmail.com>
References: <EE1D338B-6727-40C1-AD95-4ADDC4967C20@linux.dev> <20261231222639.161011-1-danishkhateeb03@gmail.com>
Message-ID: <A65987ED-2928-47FC-B329-D5B2B9A7C619@linux.dev>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

On 31 December 2026 22:26:39 GMT, Danish Khateeb
<danishkhateeb03@gmail.com> wrote:
>On Thu, Dec 31, 2026 at 07:11:17PM +0000, Bradley Morgan wrote:
>> Huh?? What does this have to do with the bug??????
>
>Nothing, the fix is 2/2. I only reverted this because nothing uses the
>flag
>after that.

in the thread which either sarge or Christian commented on, I think they
suggested a user, a good way to not nuke flags, is to add a user. Id be
happy to review that


>
>> NAK. This will have a user later
>
>I can drop this patch and keep the flag if preferred.

See above :)

>
>Thanks,
>Danish
>

--- Thanks!
