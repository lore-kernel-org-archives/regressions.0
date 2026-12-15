Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797343145;
	b=xxohStMh+Np9ElYFw4sUDI51WV5tw8wXS+mHVoEJATgAcCjBA46WWLCS17mbIzcspI/H
	 an4pssYZzi3K76L/B3mp6R1u/VGoOzXKMN7Ljy+dxcJdSvL6vSOt6qCQZWYDjI1Y4AeaM
	 x+6O9tKM5U3ZIAT1hZsrvp//4tMdePQqrFwUSlohsPJxjy0hjMzTKKmGT7+5aBl26Z182
	 6+kk2QLjhFp4OXOoyNz/3eQG+TFiJxPOATZXjT+CTRfHQ7Kdeb+Svhol+RWfJOOZAPV8t
	 Pzr6k6pM3/4Lsar9403NCHpTZZmLp/wPlxFxea70xx1q2xZyTw5fk8vFWjtaeLHCQsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343145;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=T0/PhlZlAR7pZYKXfGtdXY0fkvdJKhLLdKEzZyCZ1ko=;
	b=Gs63pi3L0B29OcYxWU66F0PJDnxqjKqKv3oACOgCAXDFaw0xJlFp2ryeCabR3noMj1F1
	 C9XZyKAugm038YBOGGpOlifiFANJ7HdmX8XEdpzOcnRQGjshowe1Pruo7AyJoTB9kcCBo
	 +sSUMd2o8rCzOuetMKvPnNTWkExKt/zIbBH2tPFUmdivyZxE1inkuT7eK+uKt2AsItEG0
	 gLHFSjz/qCIyld7LxEIssEv8UDiDqBiL7RfmDISi8as4020rQ5TU8407MrHBck3dMrOUa
	 cE7Y75DdPMLTDN5DhxOHzGfroylzwnBsGq2nCq29X2ioQbablvB5DeaKW0ZhhiUtAyA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="gUdpPc/5";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 883AF606A31D
	for <regressions@lists.linux.dev>; Tue, 15 Dec 2026 13:59:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 883AF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gUdpPc/5
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-67be9601f31so711620d50.3
        for <regressions@lists.linux.dev>; Tue, 15 Dec 2026 05:59:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797343144; cv=none;
        d=google.com; s=arc-20260327;
        b=l0BDl7DE5dweboHgoT/nrHaUBqI92CBxizqFypFLtBUyAk4C55XhQMIdmGdoqy20BZ
         znS56HB+wpKRVQXqIPssBwWwxkPlutZi/5f/2Ou/nYgZ3nTpCumpdeG5uTPo86NSFihl
         j6V4v4j23hSk+fyCkHaJ8hPNJfCO0558dC+qpNwruqjnjIaD2OL7Nnq6HbpLyMz7jadl
         tCzy6y1AGyKTf9OYOanZNnFDevsGzeSXPpUPL3krLl32K1vPy/LAcOXYccvdMK7JGNvE
         zRdA0o9d+R7yFJXQd/aokGKJVcZx7c24WqX8gasSVmlvLnXhx4cYiz5IL3ig/SdDcbw0
         leFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=T0/PhlZlAR7pZYKXfGtdXY0fkvdJKhLLdKEzZyCZ1ko=;
        fh=LlETGP6YfKy7ZkqfJtWMpDS27JILMokfgIF5T5+UXco=;
        b=rsWo1QaqEDcFq3NbqqmVexGXQ403q9FAATCkbG80WI9O3rj24VqmXAR5eQavTtLnPw
         QguujhRyklvrojemsHyvv8zpDXc9PO+uauwfcmNJ/85kMtL5ez3F7scTMu+o/As6vmSH
         CkMAB71guPJUzbWaoSWhtet8eub4wfhgr5JjewiTnsIVOaC4BBjvGVpXx/4hkpFky1/w
         02abX957QDw1yDNsdddD1KDUucTPno0YkGdC9frl3D70n3oLWzqiQ2yIk1nlMvYrHliH
         oM8aZOoXaX9Nc7IZszjdiP84DvdKlOKuHGkRmfv9V7+pydTkzL0TU6DwjsCobjOIE/9l
         kN8w==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797343144; x=1797947944; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=T0/PhlZlAR7pZYKXfGtdXY0fkvdJKhLLdKEzZyCZ1ko=;
        b=gUdpPc/5oiDHDNCgvBmv+bPDzdFCY04R1VDZzsgwRrvpcF5NyAskSWMqo/Sq9FSoZx
         5k8m6Bc+wv5Ls26MjyzQnyMkAbxAjNevD0OJ4cnSawrP/PQhEoVQrlIOKzeCdsvYPnrU
         fCtJ5BjgRe+yYn1JbB97a2OxBb8QrHIaW2zJLgkFFJwG/DDFV0n0a0GGtqlFvKpvT3+h
         EVY5Jvb4W4eRECD0wDJWDNLqUKuiq9CoXwN9T+4xrB3KsWSf4/ryhuvh6OxqBtFWboap
         QQVbZGTDLYK0IuklWJj41xMvhDB4ihUkqOMf4pIGhMppOglW8Lujhc9nKxaZEJQhjkt7
         W6AA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343144; x=1797947944;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T0/PhlZlAR7pZYKXfGtdXY0fkvdJKhLLdKEzZyCZ1ko=;
        b=Ag9bmAfNxyOYPeSJc4rXlXjOObM165G1bV/cZ6PVtzgOtiG6NiXAUnuguri7tDA07S
         qOaTT0bwS+D97CCJgNgOex2vjKml8gIFyydzk6ZmhAuoiyus4yR5x36RwcK20ltF3/iX
         y8Y9QhMIpHNo85gQ49yRPwmG6HkGKYxWURcXOVMQ0rVBBTcfYc2ippnD6ULZDeA9rpAu
         2+KpkN7GYLkSL/Z8N7ocP8fpIO1p8hv5VKbvnX9aH0KagbEp5zaVMFEkm8C/OFzUeAG7
         BuYj/Kfvz0sxwOF7VxU9OC/isrnktMkrf/3blTxQNFaZVuVRfgj1VCG5zORiCBUSVE8m
         bAdg==
X-Forwarded-Encrypted: i=1; AL+hErGG8hx+2K2YV8Lc4S3PxzkKBKkUJTC293nrHv20cWbLp6JaHwuglH5eAFBY7gIAKoACAAOo7i9u5/EOIA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGsVzYGo7yH6GdDrg+YF7qYiBYpGLzfcEDcfD8jaG0xIfpjpplc
	WWVN/YrhJaeCaD+ebGf+l8lHJ5gV53QFvLjQl41f+X62B2Sv1+sTU2HGtJsgPtCJ3fY8mhByG02
	OaWHXrUkR/GKb8YVGQb0Q08INQ8kaf6Q=
X-Gm-Gg: AZFdTZfm0gR13qcYST4uXPGIocQIeLSjfR0bAPSmZuHf0C9l/mVdfYydpAYaeUvfwcO
	AFn9ctKh1zpM7rTFe7JhZQlwcdW324FR1OcKJFs/7p0/zRN4M1g8zU3pLTbPe+YRpQTHXaF5uKJ
	OSGMFbLN4tNVS6wKveddwPQ1GkNAgkNgH6mybuGRoz2QZTEymWe+QnSNQ5/TbD2OLPk66wMPyYW
	7UYHbXEJMhMK8kz2+u2wVogzSW5rT9REF/zZxpD0FsDZB3uEg6qMnA6T2mXvuU9mYJSGvtX8XOa
	pOf/2cXC+txE0RUQ9yxOibV01KBVxKdEUZ7M2luH249qB5YMyqAhU9sug+1dFQW4XQ7ev7mLNAS
	RDQs95hORcnGhgvng/41K+MlI8yDDAWd0pQ3eodlM9kl1lfKD5L7JXJ3pPaYLV8pgT7m4LfECSI
	rCC3Rb7IgyV8CwelpAoksondiHpVelkQoomGX9HetS6weJyTRGEJNbNfZc
X-Received: by 2002:a05:690c:c4fa:b0:8b4:dd47:151f with SMTP id
 00721157ae682-8b77751dd45mr37954407b3.43.1797343144495; Tue, 15 Dec 2026
 05:59:04 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <TYCPR01MB1202199450BAB1E7DCC3E5578A0512@TYCPR01MB12021.jpnprd01.prod.outlook.com>
In-Reply-To: <TYCPR01MB1202199450BAB1E7DCC3E5578A0512@TYCPR01MB12021.jpnprd01.prod.outlook.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Tue, 15 Dec 2026 08:58:52 -0500
X-Gm-Features: Aa3M54qKzBp2KqnEHIJ3A9-PdXa1PsmCra2NMaA8JcMyZDSq6aynGvXy6h3k2Iw
Message-ID: <CABBYNZKbzqm7T8foUdT6ZM5ct0edff6Kd-S+Cq3+ExugiP_wEg@mail.gmail.com>
Subject: Re: [REGRESSION] Bluetooth: L2CAP: MTUsig (48-byte) check breaks
 Huawei FreeBuds 3
To: liao ken <lparam@live.com>
Cc: "linux-bluetooth@vger.kernel.org" <linux-bluetooth@vger.kernel.org>, 
	"regressions@lists.linux.dev" <regressions@lists.linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Sun, Dec 13, 2026 at 12:49=E2=80=AFAM liao ken <lparam@live.com> wrote:
>
> Hi,
>
> After upgrading to a kernel containing the commit:
>
>   Bluetooth: L2CAP: reject BR/EDR signaling packets over MTUsig
>
> my Huawei FreeBuds 3 headphones can no longer stay connected and audio
> playback is completely broken (endless connect/disconnect loop).
>
> Environment:
> - OS: Ubuntu 24.04.5 LTS, BlueZ 5.72, PipeWire 1.0.5
> - Adapter: Intel AX201 Bluetooth (8087:0026, ibt-1040-4150.sfi v60-48.23)
> - Last known good kernel: Ubuntu 6.8.0-142-generic (also 6.8.0-144-generi=
c)
> - Broken kernels: Ubuntu 6.8.0-146-generic, Ubuntu HWE 7.0.0-44-generic (=
7.0.14)
>
> Symptoms & HCI/L2CAP trace:
> Right after ACL authentication and encryption succeed (Encryption Change =
[v1]),
> the Huawei FreeBuds 3 sends an L2CAP Echo Request on CID 0x0001 with L2CA=
P
> length 68 bytes (command payload 64 bytes):
>
>   1. FreeBuds 3 -> Host:
>      L2CAP Signaling Channel (0x0001), Length: 68
>      Echo Request (0x08), Identifier: 0x81, Command Length: 64
>
>   2. Host -> FreeBuds 3:
>      L2CAP Signaling Channel (0x0001), Length: 8
>      Command Reject (0x01), Identifier: 0x81
>      Reason: Signaling MTU exceeded (0x0001), Maximum Signalling MTU: 48
>
>   3. ~230 ms later:
>      HCI Disconnect Complete (0x05)
>      Reason: Remote User Terminated Connection (0x13)

Device seems unable to process that the MTU is 48 even though we
inform it when rejecting. This might be because it doesn't understand
Reason 0x01 or something. We could raise the MTU to match 68 octets,
but other devices might require even higher MTUs.

> In bluetoothd logs, A2DP/AVCTP/HFP all fail with:
>   profiles/audio/a2dp.c:connect_cb() HUP or ERR on socket: Connection res=
et by peer (104)
>   profiles/audio/avctp.c:avctp_connect_cb() HUP or ERR on socket: Connect=
ion reset by peer (104)
>
> Verification:
> I rebuilt bluetooth.ko for 7.0.0-44-generic with the following one-line
> workaround in net/bluetooth/l2cap_core.c (l2cap_sig_channel):
>
> -       if (skb->len > L2CAP_SIG_MTU) {
> +       if (skb->len > L2CAP_SIG_MTU &&
> +           !test_bit(HCI_CONN_ENCRYPT, &hcon->flags)) {

Ok, so the reasoning for this change is that if the device is paired,
we can trust it won't nest commands? Afaik, the original problem that
the commit "Bluetooth: L2CAP: reject BR/EDR signaling packets over
MTUsig" tried to fix was the latency buildup from processing multiple
commands in a single command, which is allowed in BR/EDR. Therefore, a
bigger MTU allows more commands to be nested. Is this suggesting
different MTUs for encrypted versus unencrypted links?

> With this change, FreeBuds 3 connects immediately and A2DP audio works
> stably again, while unencrypted/unauthenticated oversized signaling
> packets are still rejected.
>
> Would it make sense upstream to either restrict the 48-byte MTUsig check
> to unencrypted links, or raise the accepted BR/EDR signaling MTU above
> the 48-byte minimum so existing devices like Huawei FreeBuds 3 do not
> regress?
>
> #regzbot introduced: Bluetooth: L2CAP: reject BR/EDR signaling packets ov=
er MTUsig
>
> Thanks!



--=20
Luiz Augusto von Dentz
