Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798092184;
	b=ioINfbtCtUzJWF1BOE+6N90fyGEhkbSFAa4JZZDIYNqX3fTLnqy8RgaYnF3PT23/zG88
	 OBT8nin+UPzo77UQvLliOF0Hht+OYFSUlvCmSUxKxY0l26h1a07Q2quEAT88yt5oiEOxD
	 2YPMxXO5rGNTcLy4WjqNzX1FFtCYLST6CjhVywS+/2NnxO/pbZZ8mCb5D5V7GSg7e5ZVN
	 S5gszD+QxsVBxzTWyCNoVrF6ssdLUZYugl1PwPEf/SGalAVi/1ZlxfilgWK+h+3MfSf7/
	 fpmJVadoU1dufKqJnZYeDUXAVvF59ft6TB92X2tjATZbU5PMoct63jQcUinWhDK22ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798092184;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=Kw4FMjAwv+XfM/KJ7+s7sJzjTS4CL9UAdWjaIdX+Ih4=;
	b=NpNnp8AGlF0m99t97DikziGPICdZD7oHUbPnL7kro/mQSliuo71+X3+RKhN2ZbAYG+Nm
	 nTVAr5qO4Inkynz98ucBcmjgAEsn7EgO4ehxs9DD05jGQKsuudnAoRTzvErP7pmSpBCgl
	 buAtYHMHLkyuwE3Ib+a4kwbnpOZB6lqAjZDx0gqOAjSMR7mBzxx3ntzZ++JaIxjVhgj5T
	 ZK7NkMCyeFLyoE9PGvHOYZUY3pfRjW8YKqXe/qw6SrmjnaAIOzaf/NeRdt2FSuEaA+Hh+
	 7EoxtV4suQAknIHUwG8b6/V1IvZhO+qtOIBA58cfLJ3ZLl3GC/syv28j/pAw8JXvH1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a7snv.com;
	spf=pass smtp.mailfrom=a7snv.com;
	arc=none smtp.remote-ip=109.224.244.22
Received: from mail-24422.protonmail.ch (mail-24422.protonmail.ch [109.224.244.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DB66606A31A
	for <regressions@lists.linux.dev>; Thu, 24 Dec 2026 06:03:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DB66606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=a7snv.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a7snv.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a7snv.com;
	s=protonmail; t=1798092180; x=1798351380;
	bh=Kw4FMjAwv+XfM/KJ7+s7sJzjTS4CL9UAdWjaIdX+Ih4=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=Y41VQkNK6uAM5I4vKrPq1m3CvsT899jXLYIiDjKGfNIU8Vmm9U0ugtdhvBedU4xo/
	 sGNdfoFpwnhSsvtP0uD0jF+dHgin79/Zp87faOeloQ3TJKpc1qJwFwAysC5wdSPSec
	 GVDc+EuHeJEmeYNnSY0FWsTBSktehwGPivFEGYb92zhtUkv64Np6KMWh9sbnyCpsN+
	 aK8O5XE08LOrdkSyRLklS0tHj+UP8f1FDL1NkridoW2NpKtLAIkv8F9s4Zu1TCfd4r
	 oGVuYmb7Ep+3xDjWhAZZZyPgGjiOiAaQPPCcgwOLVsC3APwbhDNSj/Z+Z7xLalZPGP
	 iu/BtXUJoZk0Q==
Date: Thu, 24 Dec 2026 06:02:56 +0000
To: Sasha Levin <sashal@kernel.org>
From: Yun Wang <arsenova@a7snv.com>
Cc: stable@vger.kernel.org, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Luiz Augusto von Dentz <luiz.dentz@gmail.com>, Marcel Holtmann <marcel@holtmann.org>, Bartosz Golaszewski <brgl@kernel.org>, YuanZhe Liu <25031212351@stu.xidian.edu.cn>, ZhaoJinming <zhaojinming@uniontech.com>, Michael McAllister <me@michaelmcallister.org>, linux-bluetooth@vger.kernel.org, linux-arm-msm@vger.kernel.org, regressions@lists.linux.dev
Subject: Re: [REGRESSION] stable 5.10+: hci_qca oops in qca_close() on unbind; please backport 21139b3ac62a
Message-ID: <fUgtS-tcQoRrb5UvMYdP9ohb8Ff7Z9hEDrVubSBXu3eQPyaQrX6SCBsuw8I78f5ppXyBJ13XbjPBPtXk0Z0r8pT05hLBs_ihghpdAGqGNG8=@a7snv.com>
In-Reply-To: <2026-12-23-1-daily-reply-0005@kernel.org>
References: <20261215115054.4052254-1-arsenova@a7snv.com> <2026-12-23-1-daily-reply-0005@kernel.org>
Feedback-ID: 235448903:user:proton
X-Pm-Message-ID: 53dae9698662388e06e69ac83ab770dfe85dcf10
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
Content-Transfer-Encoding: quoted-printable

On Thursday, 12/24/26 at 11:41 Sasha Levin <sashal@kernel.org> wrote:
> On 6.12, 6.6 and 6.1 it still conflicts, since they lack those
> prerequisites. Could you send the backports you tested for them: all four
> for 6.12, and the adapted follow-up plus the hci_qca patch for 6.6 and
> 6.1?

Don't worry about it, I'll send the backports for those. Maybe tomorrow.

Thanks,
Yun

