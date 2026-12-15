Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.158.144.192
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797362632;
	b=1Ri2xYx7lBjMkQ2A/rcKjM8j/atzs5/bDZuOLk8s7gVXYFtaKp7KubsGABbI8ODgscPP
	 NubsWdSmPDc27+sgKvAybIblslVPKzZmjcutLBJcNf8tJqTvj1HqhvXZY/qcxuuhKoo62
	 wmrOv8AsbqXVDdTAsagmpwotE0ukvFm7WHTPnLbzOlXb7F60/uH1OLPwZGuda4BgQItII
	 Whuq8dFRmVol16ktcuLMRRZL9fhZZmq5nIh8x64V99pj9GITPsFkyK/ZLvzj9pfbPs+Cp
	 0VAVHUzvP9rgWKgSG7E4bFZ0q5g0KMQ6F/uNaaBtVqg77pjFZL2iGXMEgJdftqXyewA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797362632;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Virus-Scanned:X-Virus-Status;
	bh=JzTlzXXZ5sEvCpBaL7GeH6qToE5dI8HKaUtsGHClVO0=;
	b=X3CmyqVz8jwoeGt+WAk9YrooGW810evZDgZoG+xdnzDn4DD0a7JhIFf8NqahXopMI2kw
	 jUJzEtFyZnJa+WnjsdEmXLlP42UU7IH3p6drS05pk0W6V/vFC1QkLFkwX5JTiu5MSwfx+
	 H2o+N3dBrmJzyCI35GKYYiOJxdQm43imUrRkNtolNeL23E2OWcpYSbgXWg0pD4CF/NQon
	 ljOPdDbbEmFJ2isKJ9xOAvqgP4vrTIOCK2/h6V3y9XLCyfanL13mwvkM98HgxJ7Et2mPI
	 oau47scA3C954CvwLs2i/oOp3SesxaxfaQQQB2DrZeWhAN4uxGXcpfPsPgpxNc7ZdXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=begault.net;
	spf=pass smtp.mailfrom=begault.net;
	dkim=pass header.d=begault.net header.i=@begault.net header.a=rsa-sha256 header.s=amsx header.b=JSfPe9Jk;
	arc=none smtp.remote-ip=51.158.144.192
Received: from amsx.begault.net (amsx.begault.net [51.158.144.192])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 38F06606A684
	for <regressions@lists.linux.dev>; Tue, 15 Dec 2026 19:23:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38F06606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=begault.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=begault.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=begault.net header.i=@begault.net header.a=rsa-sha256 header.s=amsx header.b=JSfPe9Jk
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=begault.net; s=amsx;
	t=1797362619; bh=g8UzGnAqd9irlANNr4HbNfcuxVY1EBjEJLIL2CaFrmM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=JSfPe9JkVuUtcWv7tCN8UDcC3I4U5ARR25GEJ91sfskKgTD4r8Y+NdLr3lnWQyYw7
	 pf/iwc9ZMIEV4K0TfwUFjpX1IjqcsPEPmj0Tr3fdFjhAAm5R6D3CAF819ni8lNEYZL
	 T90SFciLqqcLXzWChz/ka8u/KZzgowNvKIL+WKzMT0p8CoczWsrAgF1bIWE/pLWA5w
	 EXLEEiKAeloOtaZ49xMNNEgUxc53v/R/dLm/lSQkrJ7P+IXxQUt2a2DSG0kLAxNoxL
	 kslRhh6IiN32Izt8MfpJVr31MMx4tB4JFLJsBcRSPix/eyJkZgN6lynxMPHWSmaTfh
	 lARGCgb5sa4IQ==
Received: from masterng.begault.net (unknown [IPv6:2a01:e0a:1011:7970::2])
	by amsx.begault.net (Postfix) with ESMTPS id 1B11676CDE;
	Tue, 15 Dec 2026 20:23:39 +0100 (CET)
Received: from [IPV6:2a01:e0a:1011:7971:726d:4cae:67b2:2898] (unknown [IPv6:2a01:e0a:1011:7971:726d:4cae:67b2:2898])
	by masterng.begault.net (Postfix) with ESMTPSA id DBC13116AB9D;
	Tue, 15 Dec 2026 20:23:37 +0100 (CET)
Message-ID: <cca2b4cf-0ceb-41e1-8f5f-844707584ddf@begault.net>
Date: Tue, 15 Dec 2026 20:23:35 +0100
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
Subject: Re: [PATCH v2 0/2] Bluetooth: btusb: Fix broken HFP over HCI data
 path for Intel controllers
To: Zijun Hu <zijun.hu@oss.qualcomm.com>,
 Marcel Holtmann <marcel@holtmann.org>,
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Zijun Hu <zijun_hu@icloud.com>,
 Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
 linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, regressions@lists.linux.dev,
 Kiran K <kiran.k@intel.com>,
 Thomas Zeitlhofer <thomas.zeitlhofer+lkml@ze-it.at>,
 Marton Toth <marton@martontoth.dev>, Jens <kessmeier@t-online.de>,
 1157570@bugs.debian.org, Salvatore Bonaccorso <carnil@debian.org>
References: <20261213-fix_hfp-v2-0-2c796cdbe391@oss.qualcomm.com>
Content-Language: en-US
From: Luc Begault <luc@begault.net>
In-Reply-To: <20261213-fix_hfp-v2-0-2c796cdbe391@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Virus-Scanned: clamav-milter 1.4.6 at masterng
X-Virus-Status: Clean

Tested-by: Luc Bégault <luc@begault.net>

Tested on 7.3.7 with Intel 8087:0a2b : HFP works

Le 14/12/2026 à  04:59 , Zijun Hu a écrit :
> This patch series fixes the regression that HFP over HCI data path is
> broken for the Intel btusb controllers with the VID:PID below:
> 
>    8087:0aa7
>    8087:0a2b
> 
> Fix by introducing HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE and applying
> it to these Intel controllers.
> 
> Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
> ---
> Changes in v2:
> - Only set the quirk for the reported Intel controllers (Luiz)
> - Link to v1: https://patch.msgid.link/20261210-fix_hfp-v1-0-b1abf827d314@oss.qualcomm.com
> 
> ---
> Zijun Hu (2):
>        Bluetooth: hci_conn: Introduce HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE
>        Bluetooth: btusb: Fix broken HFP over HCI data path for Intel controllers
> 
>   drivers/bluetooth/btusb_main.c |  8 +++++++-
>   include/net/bluetooth/hci.h    | 12 ++++++++++++
>   net/bluetooth/hci_conn.c       | 10 +++++++---
>   3 files changed, 26 insertions(+), 4 deletions(-)
> ---
> base-commit: 683a8aa7362c3f582dae07ffc7ffe2cfe8c6c845
> change-id: 20261209-fix_hfp-d94dbcd06d81
> 
> Best regards,
> --
> Zijun Hu <zijun.hu@oss.qualcomm.com>
> 
> 
Thanks a lot everyone.
Luc.
