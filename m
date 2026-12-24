Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798135431;
	b=VPT/HZvv5xkcn2/aZJQfTkj6F8+ONGN9jtGwcdXvjlC4AcstRxGtEHLup2eA+MQVS78d
	 /lg6uZf5ICR4Nzn2niO0356MdibFgVZCNYJvmx/Etdgs7l13Gke4A19uwFwlL6dVcpxZX
	 qOqs8gg+4lovDR0I3VR/lOJs/68qyTPmIIQ2+OwMpBRLl+br0iLMBk4YUyQ1E+wWPyV7D
	 ePkkAu14g2WFMWOHOZXIb0AiIESLp/m6xyR4SwSRd4lvfwQMrh0AZOQ6Cka6X0QQ7vcoM
	 7gPQhLjQ3XtYnV9mEh8tQUEuo+/nvlgtqfHq8OdH3Levl0qn0k7xB3XdOFlfsuEFq4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798135431;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=kHWyDtBCTEAgvCAIQ/Pph+sdr+26LDYlcEu1Jqx09oQ=;
	b=y3JQ8HFtN5DuUEu7/8gQhSERxG7PyCUTheLNRiLqE0Bnf2CGAqyeNcSQ7zQKU3ewWQZu
	 3Hr/BSTTUDbzsr1Za+g+GTn43F9DhVmGznfkkuDN/iME8Rlr+LTsxMM7vISgkGV7VIliP
	 2DUy6oFjfIlrBqnuzOU4SaM1O2FyI6RnxzpQCHvvPKo88EthgFmylyFwKi5jo6kDOXxnC
	 Y5o28gL4kw4f2n7D4f/FGozdi//l52B/gMhfZOdDhixaHuHg2wIfbyaNf0DEL3FO/1eDK
	 kNSUydDjhzweeueXAtdpifmKCIkCC46NG8gvZ5v/3Ks+4gx2T/O5eBK+Yb4aQFTYcRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a7snv.com;
	spf=pass smtp.mailfrom=a7snv.com;
	dkim=pass header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=XsDXtN5c;
	arc=none smtp.remote-ip=109.224.244.20
Received: from mail-24420.protonmail.ch (mail-24420.protonmail.ch [109.224.244.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31D5D606A327
	for <regressions@lists.linux.dev>; Thu, 24 Dec 2026 18:03:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31D5D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=a7snv.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a7snv.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=XsDXtN5c
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a7snv.com;
	s=protonmail; t=1798135428; x=1798394628;
	bh=kHWyDtBCTEAgvCAIQ/Pph+sdr+26LDYlcEu1Jqx09oQ=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=XsDXtN5cVMxWD5Tx4OUh40ysvNjsvFmGthwySFN8d4xZtnFo/PKRjNLEnLetNGJTH
	 a4Tp2VJHnnsgsbWW10Hc+QoFMFG5j9JmXhw6/Lpa63WgSPZVTcrbo0xELEuWHonnzu
	 LlfTom/j11LtqNDnsID42bMsPt5kytWADDFfAZzHDLBKG152NdjarkHnEI3q6J6/et
	 ZXvi5unjd8/0g/6lozvnItgY9r72cMLX4MchGcATZf2NEzM1m1hFuBtet5qkdHs56/
	 50WEntY6MF5NwXoXiU3H4dpBCWv9o6ySKAXWHfA7qirgVZpYdZmQuAq/CuixQeA+V8
	 NB3ToKU/2o6DA==
Date: Thu, 24 Dec 2026 18:03:43 +0000
To: Sasha Levin <sashal@kernel.org>, stable@vger.kernel.org
From: Yun Wang <arsenova@a7snv.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Luiz Augusto von Dentz <luiz.dentz@gmail.com>, Marcel Holtmann <marcel@holtmann.org>, Bartosz Golaszewski <brgl@kernel.org>, YuanZhe Liu <25031212351@stu.xidian.edu.cn>, ZhaoJinming <zhaojinming@uniontech.com>, Michael McAllister <me@michaelmcallister.org>, Ibrahim Abdelkader <iabdelka@qti.qualcomm.com>, linux-bluetooth@vger.kernel.org, linux-arm-msm@vger.kernel.org, regressions@lists.linux.dev
Subject: [PATCH 6.6.y 0/2] Bluetooth: hci_serdev: fix hang when unbinding during setup
Message-ID: <20261224180335.3999269-1-arsenova@a7snv.com>
In-Reply-To: <2026-12-23-1-daily-reply-0005@kernel.org>
References: <20261215115054.4052254-1-arsenova@a7snv.com> <2026-12-23-1-daily-reply-0005@kernel.org>
Feedback-ID: 235448903:user:proton
X-Pm-Message-ID: 87886f7789a74649036258a12d1e3337e257e8dd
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

These are the backports for 6.6.y, on top of 6.6.166.

6.6.166 has 21139b3ac62a ("Bluetooth: hci_serdev: Fix use-after-free in
hci_uart_unregister_device()"). It fixes the oops I reported, but now
unbinding hci_uart_qca while the controller setup is still running can
hang forever. Patch 2 fixes that. Upstream it comes after ee43bade37c4
("Bluetooth: hci_serdev: serialize flush with transmit work") and
62fd917f6d2d ("Bluetooth: hci_serdev: stop write_work before closing the
port"). Both need disable_work(), which 6.6.y does not have, so patch 2
is adapted to work without them. Patch 1 keeps hci_qca from writing to
the serial port after it is closed; 7.3 and 6.18 already have it.

Tested on 6.6.166 in arm64 QEMU with KASAN and lockdep, hci_uart_qca
bound to an emulated WCN3990 on a serdev UART. Boots that hung while
unbinding during setup:

  Unbinds per boot                    6.6.166    with the series
  10, at fixed delays after bind       1 of 8         0 of 8
  14, aimed at the baudrate change     4 of 4         0 of 4

Unbinding after setup works too, in 3 boots with the series: adapter up,
adapter down, HCI socket and "ibs" debugfs file held open, and 10
bind/unbind cycles.

Unbinding during setup can leave the regulators on and print a warning
from _regulator_put(), because setup turns them on again after the
driver has turned them off. Before 21139b3ac62a that was so too. 6.6.166
did not do it in my tests (0 of 15 boots), because setup fails there
when it is interrupted; with the series setup can finish again, and the
warning is back (12 of 15 boots). Powering off in qca_close(), as
upstream does since 9ff5ff0b9175 ("Bluetooth: hci_qca: Fix BT not
getting powered-off on rmmod"), makes it go away. That is not part of
this series.

The older use-after-free I mentioned on December 15 is still there:
qca_serdev_remove() powers the chip off while setup may be reopening the
port. KASAN reported it in 1 of 15 boots without the series and in 1 of
15 with it. Michael McAllister's pending series "Bluetooth: qca: Power
off WCN3950 safely" (v4) [1] fixes it.

The backports and the tests were done with the help of an AI assistant
(Claude).

[1] https://lore.kernel.org/all/179571958163.81221.3368253997777320112.wcn3=
950-poweroff-v4-0@michaelmcallister.org/

Ibrahim Abdelkader (1):
  Bluetooth: hci_qca: Do not write to the serial port after it is closed

Michael McAllister (1):
  Bluetooth: hci_serdev: Unregister HCI before freeing the TX buffer

 drivers/bluetooth/hci_qca.c    | 14 ++++++++++----
 drivers/bluetooth/hci_serdev.c | 18 ++++++++++++++----
 2 files changed, 24 insertions(+), 8 deletions(-)


base-commit: 92d8838b168bf8ed26c1ac4cc2704287f121cb75
--=20
2.98.0


