Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.61.103
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046667;
	b=T6bVzBlhzgihiwk0CGbqQ0s9EU8Lmp6lcKoNBrg62CRCxYF4HcufMu+oNdSc/Zul6Wbv
	 5bJ1AYKj4FQFxj9sbR44U9ROBx4940L+Nb5U2TBoR2Jv+jP5AR1awi+eBSWKw2W04cQhB
	 YUs+EG+grrjv9ZC2eZeSqZ3c/moFpiAIeJc/2nh/bcinwoOsdDECNhzDDX9Rsl0Bw4adL
	 P9qkRyGCDgBgI8c/82b8J4v6cuYQMyq0LX2SzeaRTC9QPQ7RLQkOUiyi7V6UdOLCAoF3f
	 9BoKIEwwuxC5u2Sl9pfr/DghDH/a3m04UbYvpA7+qZCDe9nEbmX+l99YP3BRdbj23Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046667;
	h=DMARC-Filter:Received:DKIM-Signature:Received:X-Virus-Scanned:
	 X-Spam-Flag:X-Spam-Score:X-Spam-Level:X-Spam-Status:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:To:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-Rspamd-Server:
	 X-Rspamd-Queue-Id:X-NC-CID;
	bh=vObciTTefEPLMGDQV/oWTFY/Eo+RbOAhx3/+J7dTzpo=;
	b=5G05BKBJbL3g0wRgt+V0xTdqwKdm0vziHwdzosC/hKszV7io3sOSGUetkY8KPUWynsP+
	 z8I2qnrs8N0FvRtgqL+biVsX+p38XXEgrFOppTu4QuPtnxw3q3V+8bmV3FG/e9Py65orl
	 6xGTirjdkMvT9c+chkI8n55Uo4qh3rvDv6iLeLtg7V1XePknrMJ2EORqg9sTSmwkiHMNS
	 FJS+64jXL1Bchn9s+YFJfPVxQ3CIWOyPk7QQeDoHbz9bM/ilw5bU/n2Ccpsgk8x12VMQO
	 MK2d6HtJrHTQa82NyWsvuc44WpBr7wTeBu60gEvuJxsSjkh1ntWqqUM2NoQ7u0WzbAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=R+MPa00W;
	arc=none smtp.remote-ip=188.68.61.103
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [188.68.61.103])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47EE7606A31C
	for <regressions@lists.linux.dev>; Mon, 30 Nov 2026 13:51:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47EE7606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=R+MPa00W
Received: from mors-relay-8403.netcup.net (localhost [127.0.0.1])
	by mors-relay-8403.netcup.net (Postfix) with ESMTPS id 4jdQQJ0tMgz8PHd;
	Mon, 30 Nov 2026 14:50:32 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1796046632;
	bh=F+2GTk4B8sjKO22LFxkPDUQqB8OGshkiAz+RvPrWGuU=;
	h=Date:Subject:To:References:From:In-Reply-To:From;
	b=R+MPa00WGi+AWdqT2IKOoKSzczdzauvAUbV6LxXq9NZ2KK+WXARbhd+TnY9zUqLv7
	 DxAyn8z9sOhUicGIlGlHcSx7sqT8ycqrLQl+1maKszabU9giR6lMuIYz+e41KHyk69
	 W03cTMCqOXjNnsbIlUO1XDZ+QM/9xksT1cfZ0nIe18VQPGw7rbke7W0l3xF16IItCL
	 mTFXYr6URkpFW9wLh/lLFXtDlEpMSzt9B8BIFb+v98m2GEfH21xPcqWKPa1+PnKdwA
	 XtpwKfUDQwcaIDgdh5elrKcEDLZtFxFW4S4cYmTplmawqxGdH3I6rwX0bpi2Amy9gs
	 S3V1J+MCOtLzA==
Received: from policy01-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-8403.netcup.net (Postfix) with ESMTPS id 4jdQQJ06sdz8PHJ;
	Mon, 30 Nov 2026 14:50:32 +0100 (CET)
X-Virus-Scanned: Debian amavisd-new at policy01-mors.netcup.net
X-Spam-Flag: NO
X-Spam-Score: -2.901
X-Spam-Level: 
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy01-mors.netcup.net (Postfix) with ESMTPS id 4jdQQB1vJ4z8v5R;
	Mon, 30 Nov 2026 14:50:26 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id BCAA85F957;
	Mon, 30 Nov 2026 14:50:18 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <13220e37-2d36-434b-8cc3-e2033b165f6f@leemhuis.info>
Date: Mon, 30 Nov 2026 14:50:18 +0100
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
Subject: Re: [REGRESSION] linux 7.3.6 adds +8.03s stall before start_kernel()
 / first printk on MSI Modern 15 H AI C1MG (worked in 7.3.5)
To: V SS KARTHIK <vsskartheek@gmail.com>, Greg KH
 <gregkh@linuxfoundation.org>, stable@vger.kernel.org, x86@kernel.org,
 linux-efi@vger.kernel.org, regressions@lists.linux.dev
References: 
 <CAGyO31tYkSetfYtH3pcziC3=jM6mxVYEsw1BieUxv9G_theY0g@mail.gmail.com>
 <2026113026-doctrine-freefall-1d53@gregkh>
 <CAGyO31vHaQWpg_LEg4u4u33RNnCz3DJxiMZy7WfykgoX1cuyDQ@mail.gmail.com>
 <CAGyO31sFLM8eGXneNSmsV31AjBxu2HuDF7AhHx3R4bgrk0F+qA@mail.gmail.com>
 <CAGyO31sRCoq3LXVAM2fMbQR5HUv5X0_g+NMW3poOEVqc2h9=4g@mail.gmail.com>
From: Thorsten Leemhuis <regressions@leemhuis.info>
Content-Language: de-DE, en-US
In-Reply-To: 
 <CAGyO31sRCoq3LXVAM2fMbQR5HUv5X0_g+NMW3poOEVqc2h9=4g@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-PPP-Message-ID: <179604661912.1128242.4194126844615956895@mxe9fb.netcup.net>
X-Rspamd-Server: rspamd-worker-8404
X-Rspamd-Queue-Id: BCAA85F957
X-NC-CID: aXbDO/0bBTvb4vNjjuiGyPzxcDyfLubgmUSeJIC1wgxVLWj0LLI=

On 11/30/26 13:07, V SS KARTHIK wrote:>
> Reporting a boot-time regression in stable 7.3.6 (details also sent
> to Greg earlier). git bisect between v7.3.5 and v7.3.6 points to:
> 
>   d201427d0319 ("ACPI: scan: Stop calling acpi_bus_init_power() early")
>   (upstream 2f4ddf2bd1ba)
> 
> Kernel time as reported by systemd-analyze is ~0.55s on the parent
> and ~8.5s with this commit, reproducible across rebuilds.
> 
> Confirmed by reverting only this commit on top of v7.3.6: kernel
> time drops back to 584ms.
> 
> First kernel message timestamp in the attached logs:
>   7.3.5-arch1-1: 0.71s
>   7.3.6-arch1-1: 8.74s
> There is no large gap inside either log; the delay is before the
> first printk.
> 
> Hardware: MSI Modern 15H AI C1MG-045IN, BIOS E15H5IMS.110
> I have not tested mainline.
> 
> Attached: bisect.log, dmesg-7_3_5-good-redacted.log,
> dmesg-7_3_6-bad-redacted.log (MAC addresses, hostname and
> machine-id redacted). I can test patches or collect more data if
> that helps.

A fix[1] for the culprit will be in the next 7.3.y release. Just a lucky
guess, as this is not my area of expertise, but might be worth trying:
https://lore.kernel.org/all/20261127142238.1260712-1-gyokhan@amazon.de/

Ciao, Thorsten

[1] b91ad39f29ce ("ACPI: PM: Avoid initializing power management for
absent devices")


> On Mon, Nov 30, 2026 at 5:27 PM V SS KARTHIK <vsskartheek@gmail.com> wrote:
>>
>> Hi Greg,
>>
>> git bisect between v7.3.5 and v7.3.6 points to:
>>
>>   d201427d0319 ("ACPI: scan: Stop calling acpi_bus_init_power() early")
>>   (upstream 2f4ddf2bd1ba)
>>
>> Kernel time as reported by systemd-analyze is ~0.55s on the parent
>> and ~8.5s with this commit, reproducible across rebuilds.
>>
>> Confirmed by reverting only this commit on top of v7.3.6: kernel
>> time drops back to 584ms.
>>
>> First kernel message timestamp in journalctl -b -k -o short-monotonic
>> on the distro kernels:
>>   7.3.5-arch1-1: 0.717s
>>   7.3.6-arch1-1: 8.688s
>> There is no large gap inside either log; the delay is before the
>> first printk.
>>
>> Hardware: MSI Modern 15H AI C1MG-045IN, BIOS <version>.
>> I have not tested mainline.
>>
>> Attached: bisect.log, dmesg-7.3.5-good.txt, dmesg-7.3.6-bad.txt.
>> I can test patches or collect more data if that helps.
>>
>> Thanks,
>> Karthik

