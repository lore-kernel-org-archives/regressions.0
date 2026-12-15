Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.63.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797320641;
	b=IFM1hQF1SX0F4PrwyYChnfeODAFE3hy3ll1+09q0cyEvwSI1v4VMjzJxZg6dGtH/7g89
	 Zddf1BBOh01/OFJDZ2Jneu5+F/NdRKgnSMoHu8UIVujaeL+JMFkZ/MbTkLy+mBCh+5Lxq
	 biIRSMvVmim7uKXewmObXRcBoQaUH5ccLHF5oknM9XUV8vlNsbS/4JXKBO+Bo62iXf6Cu
	 N5zA8dIAPzEiDn/MqOSpxcdO7NDBqAL57gvnNENffOBqTRs80hJrKX6CJ30gI6MsWyMqX
	 rR5TVOO9FVT0v9UIi+0wn2e198rgq+kURHETXcJ8NALet9w1jTKEHxZ/wwGehHImZQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797320641;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:Cc:
	 References:From:Content-Language:To:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-Rspamd-Server:
	 X-Rspamd-Queue-Id:X-NC-CID;
	bh=fn1Xo3C1TYDdT2rP7Uea9r4FOUjYykSqs2Mz6+Vo790=;
	b=SCLpU9JP+UpwfHEJCOvQDrKJkdcAXC+2LYcaITq0hbYMFG6yK6uK7A/6OUPYT6LEfE05
	 pziLCoSEToPJXG3QSM/TwQiBZ5pn9OvH1cFw0QGx9oJEf3AS2TMpCeUKYFaDe5w2QHnEq
	 SJiRhtP34LwYCX/9H0wDymxU1MOXdkoFRYmtri8w8nmeDJrpiQZ2mVyWMYUh8UrexdtAJ
	 R5TO/vQP7wrDY/QNVApnDfwQH19brQqE39pwhdmG54ZdGFFzc+myI0Nskd6HrYd8MyaIB
	 kDWMDfW4YgVPrzqTCtRywt56qNjsmC7d5l5JTknChZ5ux+KzbpwKb6qhztraqhG++tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=PDj24fTI;
	arc=none smtp.remote-ip=188.68.63.174
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [188.68.63.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10D00606A31D
	for <regressions@lists.linux.dev>; Tue, 15 Dec 2026 07:43:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10D00606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=PDj24fTI
Received: from mors-relay8204.netcup.net (localhost [127.0.0.1])
	by mors-relay8204.netcup.net (Postfix) with ESMTPS id 4jpTZH6tplz8r4X;
	Tue, 15 Dec 2026 07:43:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1797320632;
	bh=WhmDuR5CZreMA9CS4g/oEKiO/h2+01mn5z4JmRWPSS8=;
	h=Date:Subject:Cc:References:From:To:In-Reply-To:From;
	b=PDj24fTI3uBrzUFWJe9zUXN3Y2DihbOirHg5CFG11f/jvM/SjUJnIeFNzqaEGSo1v
	 L3YHxCKSX5QM7DJX2E64qkjyaOZlcSO0FmalMj85+VJDw+vJdTiStN2BTXa20io8SL
	 ko6CKQgGVOaq3McrlwfUMODK7vV+P40wS+nbifpxfFxnBIUB37TjFJGOdbqGhJFf5A
	 e+Za3NMRfjYRid74NJEuzVAWu5gP7isy9YOTgtXHEBqOE8jiwZhcognPjBdj/s7MRP
	 4mvacKCT8Wf2yXYA9D74rdGzdKMxHZF6nVG4svtLmLppAwf4Wcz0nqEF7TxdHS6WIm
	 F82WK5YBvQtwQ==
Received: from policy02-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay8204.netcup.net (Postfix) with ESMTPS id 4jpTZH6BQSz8r4N;
	Tue, 15 Dec 2026 07:43:51 +0000 (UTC)
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy02-mors.netcup.net (Postfix) with ESMTPS id 4jpTZH23xmz8sb7;
	Tue, 15 Dec 2026 08:43:51 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id 750EB5F989;
	Tue, 15 Dec 2026 08:43:46 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <cc3493c0-53f4-4342-8952-90d487de0547@leemhuis.info>
Date: Tue, 15 Dec 2026 08:43:44 +0100
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [REGRESSION] Bluetooth: L2CAP: MTUsig (48-byte) check breaks
 Huawei FreeBuds 3
Cc: "regressions@lists.linux.dev" <regressions@lists.linux.dev>,
 "linux-bluetooth@vger.kernel.org" <linux-bluetooth@vger.kernel.org>,
 "luiz.dentz@gmail.com" <luiz.dentz@gmail.com>
References: 
 <TYCPR01MB1202199450BAB1E7DCC3E5578A0512@TYCPR01MB12021.jpnprd01.prod.outlook.com>
From: Thorsten Leemhuis <regressions@leemhuis.info>
Content-Language: de-DE, en-US
To: liao ken <lparam@live.com>, Pavel Statsenko <past80@gmail.com>
In-Reply-To: 
 <TYCPR01MB1202199450BAB1E7DCC3E5578A0512@TYCPR01MB12021.jpnprd01.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-PPP-Message-ID: 
 <179732062677.2615172.13436194828753699874@mxe9fb.netcup.net>
X-Rspamd-Server: rspamd-worker-8404
X-Rspamd-Queue-Id: 750EB5F989
X-NC-CID: deWsG6n77WmJvqE+ODmOS1WfEbQTyCGCllSCP8yG5tncwt6eQwA=

On 12/13/26 06:49, liao ken wrote:
> 
> After upgrading to a kernel containing the commit:
> 
>   Bluetooth: L2CAP: reject BR/EDR signaling packets over MTUsig
> 
> my Huawei FreeBuds 3 headphones can no longer stay connected and audio
> playback is completely broken (endless connect/disconnect loop).

Thx for the report. CCing Pavel Statsenko, who reported a similar
problem in October:
https://lore.kernel.org/all/CAO+L2eoKQOemBKE+DpT+a5CsREhrmW16kGamN0CgtaRAAXM_ug@mail.gmail.com/

The problem with both of your reports: they use heavily patched vendor
kernels that from a upstream perspective are ancient and EOL. You likely
need to test if vanilla 7.4-rc7 or later are still affected if you want
help from the Linux kernel developers.

Ciao, Thorsten

> Environment:
> - OS: Ubuntu 24.04.5 LTS, BlueZ 5.72, PipeWire 1.0.5
> - Adapter: Intel AX201 Bluetooth (8087:0026, ibt-1040-4150.sfi v60-48.23)
> - Last known good kernel: Ubuntu 6.8.0-142-generic (also 6.8.0-144-generic)
> - Broken kernels: Ubuntu 6.8.0-146-generic, Ubuntu HWE 7.0.0-44-generic (7.0.14)
> 
> Symptoms & HCI/L2CAP trace:
> Right after ACL authentication and encryption succeed (Encryption Change [v1]),
> the Huawei FreeBuds 3 sends an L2CAP Echo Request on CID 0x0001 with L2CAP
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
> 
> In bluetoothd logs, A2DP/AVCTP/HFP all fail with:
>   profiles/audio/a2dp.c:connect_cb() HUP or ERR on socket: Connection reset by peer (104)
>   profiles/audio/avctp.c:avctp_connect_cb() HUP or ERR on socket: Connection reset by peer (104)
> 
> Verification:
> I rebuilt bluetooth.ko for 7.0.0-44-generic with the following one-line
> workaround in net/bluetooth/l2cap_core.c (l2cap_sig_channel):
> 
> -	if (skb->len > L2CAP_SIG_MTU) {
> +	if (skb->len > L2CAP_SIG_MTU &&
> +	    !test_bit(HCI_CONN_ENCRYPT, &hcon->flags)) {
> 
> With this change, FreeBuds 3 connects immediately and A2DP audio works
> stably again, while unencrypted/unauthenticated oversized signaling
> packets are still rejected.
> 
> Would it make sense upstream to either restrict the 48-byte MTUsig check
> to unencrypted links, or raise the accepted BR/EDR signaling MTU above
> the 48-byte minimum so existing devices like Huawei FreeBuds 3 do not
> regress?
> 
> #regzbot introduced: Bluetooth: L2CAP: reject BR/EDR signaling packets over MTUsig
> 
> Thanks!

