Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.188
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797627534;
	b=nkhciyEpSEH4hGTwQgi6uCHQJofter8klKihWP2j+pWWufFDJZvWNlUufGwI3kB89JeW
	 7L2ONEn/BSzRm55dm8nT9IUbRUZM02sayeKhRsYm4bGtzKX/NYdi9YOjcUHfFOzvS2h6+
	 KgyExvtQaZ8Qhs/poQPyB2OJsylxLpbCYUITzEgl2hwvDITkAh+OpX8isT+dvWCBh5g/G
	 u7jMQWH+laYUo7YkN4Z6rc4EZd1+zb65dn/YBWjBHznEBLjoKOJ1iwIePASlSsMRGZfhn
	 RcoLDmE245mWeTkUT5/CN+pyLodn694mrCWDFyowsxhwscd9YinNmB7xo301htMLDYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797627534;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Content-Language:From:To:Cc:Subject:Content-Type:
	 Content-Transfer-Encoding;
	bh=8aVmyps7lFKImpRMgy1JpJzch5heTvYBis9o6OiA72A=;
	b=GXx7P4JLoAI775TJocgEe8RuApufuHH2M6adPrUdyMNsoZMqatujJlVRlu7wcVxPAq3R
	 awJcq7wCTVf7POo9YKNMz2nJ/KOLHngagfbxnbKnNd1g3YymlME2ShaT7cikBt1pFaXu/
	 mbciei2rhuiB8exoKJKiagFXBSgl2vnlLLOi/sjUkFD6toETyszxsUJ20tR0u2945cLyZ
	 kP58QjHjjUyfRkhyFkueSY4ZnwlQyNkOVB+PW+V7JuZYC6Yh8k4PFMX1DkqmHesaExRV9
	 HqaMOcG0pK4ANnrmp9GhPIG8dt5ZFlXou8baiGE2Xg89KWhecfIeWsJOidN50HSdLLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vtimofeenko.com;
	spf=pass smtp.mailfrom=vtimofeenko.com;
	dkim=pass header.d=vtimofeenko.com header.i=@vtimofeenko.com header.a=rsa-sha256 header.s=key1 header.b=Jytdx3eT;
	arc=none smtp.remote-ip=95.215.58.188
Received: from mta1.migadu.com (out-188.mta1.migadu.com [95.215.58.188])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4359606A32D
	for <regressions@lists.linux.dev>; Fri, 18 Dec 2026 20:58:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4359606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=vtimofeenko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vtimofeenko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtimofeenko.com header.i=@vtimofeenko.com header.a=rsa-sha256 header.s=key1 header.b=Jytdx3eT
X-Envelope-To: regressions@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=3ihBa+4Ihy+oyfyFue1t95f4YwaxaGmA9ex/E+f8Wb4=;
 c=simple/simple; d=vtimofeenko.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797627530; v=1; x=1798232330;
 b=Jytdx3eTTfzkOZBxC2Gjv8AIMUCRKOlBQPn5sHKh7fO/s4LCDCVN6bi0Y+9dOZ7xLTd3flXS
 jrkA+iX7akHqnfWvNakQhSzllOTum6X7ghyMCtLJWua8/kcg/WR0XjT/aj2Lw8kw8wZ5W8/nLss
 GmL9D9+KBSqwa8NwHE0YnJjA6oNFQtC16PgeLcqNNhaGz3UdbsiplePMNczDqWwnLXTP69nmPjU
 FEG8V0FERJcoldQDLAuPCu2oAeKYgi7l9YUk/KHjdbudRIKquOIMZ2keTl9QUlj2aYg3MxkzkuY
 BJ2yadgf1Et4tWzgbHy+kI8v2ny1LV/vwAuTsUkE92Omw==
X-Envelope-To: regressions@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id e8c7dd1dd5def179;
	Fri, 18 Dec 2026 20:58:50 +0000
X-Mizu-Trace-ID: e8c7dd1dd5def179
X-Migadu-Flow: FLOW_OUT
Message-ID: <7069e172-9bbb-4043-9474-fabb27681101@vtimofeenko.com>
Date: Fri, 18 Dec 2026 12:58:44 -0800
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
Content-Language: en-US
From: Vladimir Timofeenko <vladimir@vtimofeenko.com>
To: Linmao Li <lilinmao@kylinos.cn>, Hayes Wang <hayeswang@realtek.com>
Cc: netdev@vger.kernel.org, linux-usb@vger.kernel.org,
 Paolo Abeni <pabeni@redhat.com>, nic_swsd@realtek.com,
 stable@vger.kernel.org, regressions@lists.linux.dev
Subject: [REGRESSION] r8152: RTL8156B never gets carrier after "r8152: Use
 BMSR to detect the link state"
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi,

After the stable backport of commit 85b4bc79dde7 (6.18.y: f8cd83f7b7ea,
"r8152: Use BMSR to detect the link state"), an RTL8156B 2.5G USB-C
adapter never reports carrier. The link partner sees the link (port LED
on the switch is lit), but the interface stays NO-CARRIER and DHCP never
completes.

Hardware: Framework Laptop 13 (11th gen Intel) with Framework Ethernet
Expansion Card (2.5G, RTL8156B)

   usb 2-1: New USB device found, idVendor=0bda, idProduct=8156, bcdDevice=31.04
   usb 2-1: Product: USB 10/100/1G/2.5G LAN
   on a 2.5G-capable switch port

Good: 6.18.60
Bad:  6.18.68 (backport landed in 6.18.63; also present in 7.3.4+, not
tested there)

Reverting only 85b4bc79dde7 on top of 6.18.68 (built as an out-of-tree
r8152.ko, everything else stock) brings the link back: carrier ~4s after
link up, 2.5Gbps, DHCP works.

Boot log, bad kernel (same on 5 consecutive boots of 6.18.68, "carrier
on" never appears):

   r8152-cfgselector 2-1: reset SuperSpeed USB device number 2 using xhci_hcd
   r8152 2-1:1.0: Direct firmware load for rtl_nic/rtl8156b-2.fw failed with error -2
   r8152 2-1:1.0: unable to load firmware patch rtl_nic/rtl8156b-2.fw (-2)
   r8152 2-1:1.0 eth0: v1.12.13
   r8152 2-1:1.0 phy-lan: renamed from eth0
   phy-lan: Link UP                                  (systemd-networkd)

Boot log, good kernel (6.18.60, same hardware/cable/port, right after):

   r8152 2-1:1.0: Direct firmware load for rtl_nic/rtl8156b-2.fw failed with error -2
   r8152 2-1:1.0: unable to load firmware patch rtl_nic/rtl8156b-2.fw (-2)
   r8152 2-1:1.0 eth0: v1.12.13
   r8152 2-1:1.0 phy-lan: renamed from eth0
   phy-lan: Link UP
   r8152 2-1:1.0 phy-lan: carrier on                 (+3.6s)

On the bad kernel:

   $ ip -br link show phy-lan
   phy-lan  DOWN  9c:bf:0d:00:51:03 <NO-CARRIER,BROADCAST,MULTICAST,UP>

   $ ethtool phy-lan
   Speed: 2500Mb/s
   Auto-negotiation: off
   Link detected: no

   $ ethtool -i phy-lan
   driver: r8152
   version: v1.12.13
   bus-info: usb-0000:00:0d.0-1

Changing the cable and the switch port didn't help. "ethtool -s phy-lan
speed 1000 duplex full autoneg on" had no effect, and --set-eee returned
EINVAL.

On the good kernel, ethtool reports the same Speed: 2500Mb/s, Duplex:
Half, Auto-negotiation: off, but Link detected: yes.

Note: rtl8156b-2.fw is not installed on this system with either kernel.
I haven't tested whether the firmware patch changes the BMSR behaviour.

The commit message says it was tested on an RTL8153B only.

#regzbot introduced: 85b4bc79dde7

-- 

With best regards,
Vladimir Timofeenko

