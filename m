Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798134259;
	b=Wq1KNkTjG9NOF9uBujzSKu3m4+6Rr9VX/jwXj9/8evZhh5dSbFx58+gTctKRZWBLeALM
	 73q8Cd68sex5/LIUYDaS5vkOZMcMNIiNnUTFooSDYE1kD92V1KSdRTOtyxthcrmcD4IDC
	 9cCLXU2NqrHSBKbKTXQTDFws6UsAvH27N6oV7ixk04PWHudXL9rQ4smivELzRfOkexVO3
	 RknEDpZPhLIgZEQ45y7wfztazPxToBEISdYtFvURcBwduzP2phvqQVyPWo29UpthaSPrL
	 G9sPd9VgxJaozNpIoLAmmck+DRwsTfriiD/IX3mScfmtcsfuv4v7uulN8Wz1pbyPBlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798134259;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=8cvE4bj98zdlbuIga8N1UJuAoeyHGiVLJiW1/I9T6Pk=;
	b=N1gWw78sj+VOz4+eija73PZH9kTZDT22shkbNd0L4TlvxQ6JBhn4mG5gI+2whp/ai2vf
	 aUbD4VzKDGQ7E+gFjGfLDoTxK8huwQ1AXMpsZoik9Fmgydd0mscLiNMzkZcJZ453cWsFs
	 Jr6f/+2Qi5yoq+5QGNN8LE0INPu985sT+kj5lGYW8qTza7Xn6T1ntK9iVPNjc8v6Z5Mc4
	 bsmTK5ETvVDBHMwcHXa5MpiOg/jn7ZFWzdjUpXkoYyPM0EsZrxF22FlZ0ClHCjC8eerHI
	 BzpggurYOP5OOs2QTujAdQg5lOTPQirjTXq308YcdRgpfZ+Fy5CFP41ydlrORy6LaVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a7snv.com;
	spf=pass smtp.mailfrom=a7snv.com;
	dkim=pass header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=gtq9y+7C;
	arc=none smtp.remote-ip=185.70.43.20
Received: from mail-4320.protonmail.ch (mail-4320.protonmail.ch [185.70.43.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51009606A333
	for <regressions@lists.linux.dev>; Thu, 24 Dec 2026 17:44:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51009606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=a7snv.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a7snv.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=gtq9y+7C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a7snv.com;
	s=protonmail; t=1798134256; x=1798393456;
	bh=8cvE4bj98zdlbuIga8N1UJuAoeyHGiVLJiW1/I9T6Pk=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=gtq9y+7CuYa9/1b60WbLT18qrwqHINy2/PzPNEa2vxHE28/4xks5XvWjsjNnt7bIa
	 V1NBfAlcBZNxkLh+AjRLQpjurwIqdTze9+PDxiz3wEwe33Z1Kugib567tkg3rm2Hp+
	 8fKgnt3fEKInwUji9L2xiTreS4lZAjHxJ5VQSGD6bac63/2FrWaIhiWpnsoF0XxROQ
	 KzeVcyPOKBiLSAQp3LuGmRVtPM53Bt0PJnu6f7+diSdlB/PtSBJhrfXOt1E3kSilxP
	 YOT0LdvV5OI19OOK0dmjD2cTUdNbhOkGA0f7gw+jwdxK7dc9sUbxY0poR62ksoUGeW
	 +q1aCjQW2LwEA==
Date: Thu, 24 Dec 2026 17:44:13 +0000
To: Sasha Levin <sashal@kernel.org>, stable@vger.kernel.org
From: Yun Wang <arsenova@a7snv.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Luiz Augusto von Dentz <luiz.dentz@gmail.com>, Marcel Holtmann <marcel@holtmann.org>, Bartosz Golaszewski <brgl@kernel.org>, YuanZhe Liu <25031212351@stu.xidian.edu.cn>, ZhaoJinming <zhaojinming@uniontech.com>, Michael McAllister <me@michaelmcallister.org>, Ibrahim Abdelkader <iabdelka@qti.qualcomm.com>, linux-bluetooth@vger.kernel.org, linux-arm-msm@vger.kernel.org, regressions@lists.linux.dev, Zhao Li <enderaoelyther@gmail.com>
Subject: [PATCH 6.12.y 2/4] Bluetooth: hci_serdev: serialize flush with transmit work
Message-ID: <20261224174346.3616894-3-arsenova@a7snv.com>
In-Reply-To: <20261224174346.3616894-1-arsenova@a7snv.com>
References: <20261215115054.4052254-1-arsenova@a7snv.com> <2026-12-23-1-daily-reply-0005@kernel.org> <20261224174346.3616894-1-arsenova@a7snv.com>
Feedback-ID: 235448903:user:proton
X-Pm-Message-ID: 66f97e6fcc5ec1fa3adf2b88038e0cdf58bd2cca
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

From: Zhao Li <enderaoelyther@gmail.com>

commit ee43bade37c4578b52a76cf0cdb199d3c0019506 upstream.

hci_uart_flush() runs on HCI close and reset and frees hu->tx_skb while
write_work may still be sending the same partial frame. The worker can
then resume with a freed skb, or both paths can free the frame.

The tty flush has stopped write_work before freeing the partial frame
since commit 1b0d946d6f08 ("Bluetooth: hci_uart: clear HCI_UART_SENDING
when write_work is canceled"). Do the same in the serdev flush: disable
and drain write_work before releasing the frame, and hold
HCI_UART_SENDING meanwhile so that hci_uart_tx_wakeup() only records
HCI_UART_TX_WAKEUP. Then re-enable the work, release SENDING and replay
a wakeup that arrived in between.

AI assistance was used.

Fixes: 82f5169bf3d3 ("Bluetooth: hci_uart: add serdev driver support librar=
y")
Cc: stable@vger.kernel.org # needs adjustments for <=3D 7.4
Signed-off-by: Zhao Li <enderaoelyther@gmail.com>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
[ Conflict in hci_uart_flush(): 45e28b01e4d0 is not in this tree.
  Use the upstream result, so the port flush is skipped when
  HCI_UART_PROTO_READY is clear. ]
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Yun Wang <arsenova@a7snv.com>
---
 drivers/bluetooth/hci_serdev.c | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/drivers/bluetooth/hci_serdev.c b/drivers/bluetooth/hci_serdev.=
c
index 0c1ef51fac1a..b58724baa825 100644
--- a/drivers/bluetooth/hci_serdev.c
+++ b/drivers/bluetooth/hci_serdev.c
@@ -97,15 +97,26 @@ static int hci_uart_flush(struct hci_dev *hdev)
=20
 =09BT_DBG("hdev %p serdev %p", hdev, hu->serdev);
=20
+=09/* Stop write_work and hold SENDING so wakeups only set TX_WAKEUP. */
+=09disable_work_sync(&hu->write_work);
+=09set_bit(HCI_UART_SENDING, &hu->tx_state);
+
 =09if (hu->tx_skb) {
 =09=09kfree_skb(hu->tx_skb); hu->tx_skb =3D NULL;
 =09}
=20
-=09/* Flush any pending characters in the driver and discipline. */
-=09serdev_device_write_flush(hu->serdev);
+=09if (test_bit(HCI_UART_PROTO_READY, &hu->flags)) {
+=09=09/* Flush any pending characters in the driver and discipline. */
+=09=09serdev_device_write_flush(hu->serdev);
=20
-=09if (test_bit(HCI_UART_PROTO_READY, &hu->flags))
 =09=09hu->proto->flush(hu);
+=09}
+
+=09/* Resume TX and replay a wakeup recorded while it was stopped. */
+=09enable_work(&hu->write_work);
+=09clear_bit(HCI_UART_SENDING, &hu->tx_state);
+=09if (test_bit(HCI_UART_TX_WAKEUP, &hu->tx_state))
+=09=09hci_uart_tx_wakeup(hu);
=20
 =09return 0;
 }
--=20
2.98.0


