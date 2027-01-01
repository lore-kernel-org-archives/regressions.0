Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.120
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798808969;
	b=5KQPt0r+Cay4YuGOMpiZJagfAGqbF9QFNiCQHZKeR320slFnshZNHhdAWFbVgS6vY9oZ
	 HAtlxbeyCfwuruyO/hBu5/ik8IPKUkEvwO23nB5447c99hs8QEuKurHdFBHcPMsbTf4Ur
	 AjyWW9BJt2owwkt0hF+w/taVRvl1Mz6hTD6ydmLQAPzaCXvmw/lwV88IQVxZFNoERNZH5
	 TEZP4mAj/ES0IbysLvNPBl+o5cAFbh5hDtfHeydo64/OV9HJw63XunaZehGk9rzuEjTxv
	 uAY/6jZRtuZct6vqVvE+CFPoo4XTQNjiYlHlKqssr2phg1Q1xrOZtWuahNZ6qd7MBog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798808969;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=O9VrLjD0EMclqanwL/nVrwfaQXycT1w5Ei9L4REgaDo=;
	b=j1M4itgWGOBou6i8aNbnY+6eOqGFzRk0Zjd9eghP1dgou4wiMMcWm8XBpnm1nuhGpMWz
	 JKNbs/L/yBrLXBInIG3sQ7EN5cwsuu/PQCsnbTWeQbbTmOnjUP2deEErAG1nz6O1DqTiD
	 orVvLGsMlyDuV9DUKuhfyx/yQidldBhnx2izQIyHC+WgfzEm3bBtli+tSIu5Et4ZjMliZ
	 rbpXAokM46Xq65q5p0z1SYdt5tQVS+Mez6eOwgTLL6ryueQi5V1+XRhtB7G4NUnbxjKTL
	 AnatkHHyp5B9c3syKqjFBDB6QNnK+s/+P+Ny0A+aItNStow3K0StUVuLf9BrJETLLhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a7snv.com;
	spf=pass smtp.mailfrom=a7snv.com;
	dkim=pass header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b="F/uyF/lO";
	arc=none smtp.remote-ip=109.224.244.120
Received: from mail-244120.protonmail.ch (mail-244120.protonmail.ch [109.224.244.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A536606A683
	for <regressions@lists.linux.dev>; Fri,  1 Jan 2027 13:09:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A536606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=a7snv.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a7snv.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=F/uyF/lO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a7snv.com;
	s=protonmail; t=1798808966; x=1799068166;
	bh=O9VrLjD0EMclqanwL/nVrwfaQXycT1w5Ei9L4REgaDo=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=F/uyF/lOdCUiardbOSsGzz/ZnUfUyddSo1wmWZtAUucZSS4ggQZzbT9Qyob4iMCIo
	 gSvzBwNDKo+GFKIuTjDF9QFYTe1BgyP358t2pv9IEZTaM5jcWBBpo+ea4Iup40zmeP
	 DUfSUrLxhdfb0ld8UA/9B9U7vpLNcXEqi0l/JqSzu9VFgVO/7I1n+CKgOev8V+QWCz
	 eDYCCWWTG1Pl6Bu/riUVqadW8fkUM2qh71SXj96Ai5JUpw5o8gnGGpTi7TtGnaJXTB
	 pYkOKUmhZrF5gtgHhOwnSw2T0ZZhvemUJaTTNTV6Cpuwp0NnehlMf0JmChyb7BlYVK
	 5PnSDWBQrZWJA==
Date: Fri, 01 Jan 2027 13:09:20 +0000
To: Sasha Levin <sashal@kernel.org>, stable@vger.kernel.org
From: Yun Wang <arsenova@a7snv.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Luiz Augusto von Dentz <luiz.dentz@gmail.com>, Marcel Holtmann <marcel@holtmann.org>, Bartosz Golaszewski <brgl@kernel.org>, YuanZhe Liu <25031212351@stu.xidian.edu.cn>, ZhaoJinming <zhaojinming@uniontech.com>, Michael McAllister <me@michaelmcallister.org>, Ibrahim Abdelkader <iabdelka@qti.qualcomm.com>, linux-bluetooth@vger.kernel.org, linux-arm-msm@vger.kernel.org, regressions@lists.linux.dev, Shuai Zhang <shuai.zhang@oss.qualcomm.com>
Subject: [PATCH 6.1.y v3 0/3] Bluetooth: hci_serdev: fix hang when unbinding during setup
Message-ID: <20270101130909.3415159-1-arsenova@a7snv.com>
In-Reply-To: <2026-12-30-1-daily-reply-0001@kernel.org>
References: <mjDo960Edrk-ApEpEpPDNxU3JgaJ6m3yYhLQxHYvi-ocfRrny8YvCImbSQCMkspnAcpGh3uTe5udsN76UBmzkQ2jEtJXWkYNHwMtOOFHK70=@a7snv.com> <2026-12-30-1-daily-reply-0001@kernel.org>
Feedback-ID: 235448903:user:proton
X-Pm-Message-ID: 84f4367c5887bda323eab0449ffd78f8d2572f8f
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

These are the backports for 6.1.y, on top of 6.1.197. v3 fixes the race
in patch 3 that Sashiko found [1].

6.1.197 has 21139b3ac62a ("Bluetooth: hci_serdev: Fix use-after-free in
hci_uart_unregister_device()"). It fixes the oops I reported, but now
unbinding hci_uart_qca during the controller setup can hang forever.
Patch 3 fixes that. Patches 1 and 2 keep hci_qca from using the serial
port after it is closed or could not be reopened; 7.3 and 6.18 already
have them.

Upstream, patch 3 comes after ee43bade37c4 ("Bluetooth: hci_serdev:
serialize flush with transmit work") and 62fd917f6d2d ("Bluetooth:
hci_serdev: stop write_work before closing the port"). Both need
disable_work(), which 6.1.y does not have. Patch 3 is adapted to work
without them, and the two races they fix stay open.

Tested on 6.1.197 in arm64 QEMU with KASAN and lockdep and an emulated
WCN3990. Boots that hung while unbinding during setup:

  Unbinds per boot                  6.1.197     with the series
  10, at fixed delays after bind     4 of 8       0 of 8
  14, aimed at the baudrate change   4 of 4       0 of 4

When reopening the port fails (forced with a test-only change in
serdev-ttyport), KASAN reports a UAF in all 6 boots of 6.1.197 and in
none of 6 with the series.

The same tests pass with 54334774f6fa ("Bluetooth: hci_serdev: serialize
receive callbacks with protocol teardown") from the stable queue added.

Two problems remain:
- Unbinding during setup can leave the regulators on and print a warning
  from _regulator_put(): in 15 of 15 boots with the series, in 0 of 15
  without it. 9ff5ff0b9175 ("Bluetooth: hci_qca: Fix BT not getting
  powered-off on rmmod") fixes that. 6.18.y and 6.12.y do not have it
  either, so I will send it separately for all four trees. This series
  can go in first.
- An older race: qca_serdev_remove() powers the chip off while setup may
  be reopening the port. Michael McAllister's pending series [2] fixes
  it.

Changes since v2 [3]:
- Patch 3: split __hci_uart_flush() out of hci_uart_flush(), so that
  hci_uart_close() checks HCI_UNREGISTER only once.
- Based on 6.1.197.

[1] https://lore.kernel.org/all/sashiko-outbox-288864@kernel.org/
[2] https://lore.kernel.org/all/179571958163.81221.3368253997777320112.wcn3=
950-poweroff-v4-0@michaelmcallister.org/
[3] https://lore.kernel.org/all/20261226113552.1325999-1-arsenova@a7snv.com=
/

Ibrahim Abdelkader (1):
  Bluetooth: hci_qca: Do not write to the serial port after it is closed

Michael McAllister (1):
  Bluetooth: hci_serdev: Unregister HCI before freeing the TX buffer

Shuai Zhang (1):
  Bluetooth: hci_qca: Don't use the serdev port after a failed reopen

 drivers/bluetooth/hci_qca.c    | 47 ++++++++++++++++++++++++++--------
 drivers/bluetooth/hci_serdev.c | 33 ++++++++++++++++++------
 2 files changed, 62 insertions(+), 18 deletions(-)


base-commit: 711867e49b17461b56324210dc09b65cd7417bb8
--=20
2.98.0


