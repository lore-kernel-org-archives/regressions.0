Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335262;
	b=mBYYIWAgFzbOra9xz+1c0YIYkWTb7fqPWZCoFHzXLphTGu0xC2hcGY0TeWYYxDbr5nBG
	 46dFoRKGmprVfnLNAmay0M4JSR28PbezYcczW9BLHGvt9SpAl67vHwn2V5n2f2WwjpRbf
	 1XL3lR5hdBFPvTXwu7HefFBDOgeOnK4wRlkzT9UAY61MFvIEdxO13+O4RiGluvydX1tZK
	 TLPZzFGCy3MdhTmiph/AE+l1ahnC4uNEA9h1TNXBV8eXnmzd7KB7KAU654MQaXusomgcR
	 FYzAOdupsIab9kJA1MXFLNySLXUgTkYXinA0aCt3CTpMGnyDaJZIJGpn4CjeImdsXCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335262;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=svKZRGqki21l+BBQCRElj274cFvH8aisieurYWZQZSs=;
	b=aidDmgwgll5/3XwrfiqmgZeFZcGEnW3dZuEWGaXm+WOxBrSteyUPl5vPZ1mIGHs24gG4
	 LPT4gzZaZH6LF/x9tEdVV0BUyAOOh2IF1/CNnMRDBPSfSZebeO0f36NArFftQWZW/o+u5
	 dA+hYLWvjruUFePEhb33cb8iY9nf/fFhNIPF6BDXMW4eDrJQsv6d/e+HXev/SSyCEZVYJ
	 8Ggzd4LfKtJwoRPtLZD1TEn4yTE+21LlxUM4wkiewoaP7vnseW07BYNShVL6ZkayNxi+X
	 H8BGT6Uyyn0k5V+stLtVHJTtd6+cnmyD53v9iT30pi/ghhGpNNcXg8p2u8MT63/79Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a7snv.com;
	spf=pass smtp.mailfrom=a7snv.com;
	dkim=pass header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=RMjBZJPI;
	arc=none smtp.remote-ip=185.70.43.20
Received: from mail-4320.protonmail.ch (mail-4320.protonmail.ch [185.70.43.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57D34606A31D
	for <regressions@lists.linux.dev>; Tue, 15 Dec 2026 11:47:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57D34606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=a7snv.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a7snv.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=RMjBZJPI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a7snv.com;
	s=protonmail; t=1797335258; x=1797594458;
	bh=svKZRGqki21l+BBQCRElj274cFvH8aisieurYWZQZSs=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=RMjBZJPI/odwZfGTzkTykZSDNDfmCfFHQYWzgTr5V/Zc8lSMakZ+TMdA6G+7kwbfc
	 +clls/1tN0RY/CQeWAYQot2viD3Uidd9CC9RAdPX7RHfvDyC8orkfhZROT9KylIjrW
	 JGzlMPpIoOdh1ipEpU3WXRTVrqnIDMogAtLfPq+FOlYJpC5lpU/m0n5GxIKxvN8puB
	 wzwCM646RyTY4VOgfbD7k7V/AOhRdStBBG/y4Kf+aTZuhV1eb84hXkQX/nvodfQhsC
	 hwabqZOibN9VH9EHkdQYd21Pft7AAEKub0fhg8jXSTYeP7Vfvb+WU+Xd23f59RA6MF
	 3BcEOhdKPTKCQ==
Date: Tue, 15 Dec 2026 11:47:32 +0000
To: Michael McAllister <me@michaelmcallister.org>
From: Yun Wang <arsenova@a7snv.com>
Cc: marcel@holtmann.org, luiz.dentz@gmail.com, linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org, brgl@kernel.org, zhaojinming@uniontech.com, stable@vger.kernel.org, regressions@lists.linux.dev
Subject: Re: [PATCH v4] Bluetooth: hci_serdev: Unregister HCI before freeing the TX buffer
Message-ID: <20261215114701.4050742-1-arsenova@a7snv.com>
Feedback-ID: 235448903:user:proton
X-Pm-Message-ID: 0a935dd689330ef77826953e5113c6b78b8db637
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

On Thu, Nov 26, 2026 at 06:59:41PM +0000, Michael McAllister wrote:
> Unregister HCI first, before clearing protocol readiness and cancelling
> write_work. Skip the HCI flush and close callbacks during unregister;
> the transport teardown frees the frame and closes the protocol and port
> once setup and HCI close have finished.

This also fixes a crash that is new in v7.4-rc4: unbinding hci_uart_qca
while the controller setup is still running.

  __mutex_lock
  tty_lock
  ttyport_close
  serdev_device_close
  hci_uart_unregister_device
  qca_serdev_remove

Since 45e28b01e4d0 ("Bluetooth: hci_qca: Don't use the serdev port after
a failed reopen"), hci_qca sets HCI_UART_PROTO_READY again when setup
reopens the port. hci_uart_close() then closes the port, and
hci_uart_unregister_device() closes it a second time because of the
proto_ready value it saved earlier.

Tested on arm64 QEMU with KASAN and lockdep, hci_uart_qca bound to an
emulated WCN3990 on a serdev UART, up to 10 unbinds during setup per
boot:

  v7.4-rc3:                      no boot hit this crash (12 boots)
  v7.4-rc4:                      4 of 4 boots crash
  v7.4-rc4, hci_qca.c part of
  45e28b01e4d0 reverted:         0 of 4 boots crash
  v7.4-rc7:                      14 of 14 boots crash
  v7.4-rc7 + this patch:         0 of 8 boots crash, all 80 unbinds
                                 complete, no KASAN or lockdep report

The patch should also fix a hang that 21139b3ac62a ("Bluetooth:
hci_serdev: Fix use-after-free in hci_uart_unregister_device()") added.
Once HCI_UART_PROTO_READY is cleared, nothing is sent anymore, and setup
waits forever in qca_set_baudrate() for txq to drain. On v7.4-rc3, 2 of 8
boots hung this way, and 0 of 8 with 21139b3ac62a reverted (both without
the debugfs_remove_recursive() call in qca_close()). With backports of
your patch to 7.3, 6.18, 6.12, 6.6 and 6.1, 0 of 40 boots hung.

It would be good to have this in 7.4 final.

Tested-by: Yun Wang <arsenova@a7snv.com>

--=20
Thanks,
Yun Wang

