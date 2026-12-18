Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.3.242.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594963;
	b=0ReBC6MSkFyZlLZ3OPa0gTSNyWTlJEMq2HRT9CrvQs2kwmvt5IWcz0yQeWnR9OZHluFD
	 lVpKkdy6Xd/JR6UwX3lQ8RLn0FudKDMDAQ6XWQvhqlJ96oLLWwMXyz1Gs/jOmOPwNX+bQ
	 a1E0g9oJib+5raliddQT8znVSz4aZjm709pi6g/xYXYUnqXVlyS6wbdnk1NTl0wyPyNS1
	 RMnSt7w4443ggB98ALKB/3XuMShU/Oh6BjT6frp820RHD1eVFlNOvbGvH6A2fBGP8mcW9
	 u/jGze6Rzw6lUcb5a2aLmlrxHiiD77r7o/FWEdEq+fX+IP/uXaQkhDGAdUzJpNpp2qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594963;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Content-Language:To:Cc:From:Subject:
	 Content-Type:Content-Transfer-Encoding:X-CO-INDEX;
	bh=qMoAxiy7EEyUOXnT3Dl/gzJMJhWFjhpjOwNDPZ2AlfI=;
	b=san55rhco2XWcOLJmNAxTFdPQkrLYHZFxJCfPYq4XhE5/yzZiv5yMw5+B6y8fV/JyA7q
	 +rtzIk1qTsMopiyc4iHBrW1OqpFN6v/vrwTEpdNGKXO1HjFXAM7+qDbbOzYpc5ixOdGTr
	 gqFxTvuKj6bNCHUasoPRmU2hCjlsYMMHWNcg6rgah84qjAGaFqkx30/E4QBQUjYHrXK5n
	 2vo5ojbviUeKqt8+GNz1T/wc2eI7OZ16Y5188sMrjdWblpZxyFedEvE0SOaisfLJlHYIv
	 ol4QbKeL5bfaDcxCNyMFDFs020g/Xvop2VcQx7ksaqXru+N8FA2oPpDWe1fKJvmcDvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=krc.cc;
	spf=pass smtp.mailfrom=krc.cc;
	dkim=pass header.d=krc.cc header.i=christoph@krc.cc header.a=rsa-sha256 header.s=20250425-j9c1 header.b=LC2QiR2P;
	arc=none smtp.remote-ip=212.3.242.97
Received: from mailout-l3b-97.contactoffice.com (mailout-l3b-97.contactoffice.com [212.3.242.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FEBE606A6BB
	for <regressions@lists.linux.dev>; Fri, 18 Dec 2026 11:56:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FEBE606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=krc.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=krc.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=krc.cc header.i=christoph@krc.cc header.a=rsa-sha256 header.s=20250425-j9c1 header.b=LC2QiR2P
Received: from smtpauth1.co-bxl (smtpauth1.co-bxl [10.2.0.15])
	by mailout-l3b-97.contactoffice.com (Postfix) with ESMTP id DC87DD75;
	Fri, 18 Dec 2026 12:55:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; t=1797594950;
	s=20250425-j9c1; d=krc.cc; i=christoph@krc.cc;
	h=Content-Transfer-Encoding:Content-Type:Subject:From:Cc:To:MIME-Version:Date:Message-ID;
	bh=qMoAxiy7EEyUOXnT3Dl/gzJMJhWFjhpjOwNDPZ2AlfI=;
	b=LC2QiR2P/MX/9tuMpnYmeP0qiOcnPsgNXAx4kRBYpXi8hU5KxIZcj8PbSY745lD0
	jnNUXwaGt5QL0imuLIrZOZ20rLYF1Y/gOHlz6a9veFD1+bjM+rjHfonLVpNo29rHFOR
	sDmiTuk4jOg6KJB/U5Gvxn+fWOQwXkN5SDzhh5Za8yS185BQKLUA6WDp0kPJoxdxudL
	SEQm3O52sh6F1yC5FaeFX1ecpNek6z4w0UeoYjeDuLoRbwoy/wUHbWG3l5oGu9g5vfJ
	rdC8Pw4JJD7rWtX5PrgmlMbtVyEoCbOI4CLfhuu5ZOVanQVeR0gzBiMsolI9hGL8BPo
	M6hj60AsCQ==
Received: by smtp.mailfence.com with ESMTPSA ; Fri, 18 Dec 2026 12:55:49 +0100 (CET)
Message-ID: <caba4f94-7995-4e11-898a-f282c76cda21@krc.cc>
Date: Fri, 18 Dec 2026 12:55:50 +0100 (CET)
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
To: linux-usb@vger.kernel.org, regressions@lists.linux.dev
Cc: Rishabh Jain <rishabh.jain1198@gmail.com>,
 Mathias Nyman <mathias.nyman@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
From: Christoph Krc <christoph@krc.cc>
Subject: [REGRESSION] xhci: UVC webcam broken on AMD 800-series chipset since
 "usb: pci-quirks: always assert xHCI OS ownership"
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CO-INDEX: ovEb4rsAiQEUdpCQcx8SwnAvPKIaSuiGnsVHvAu9sN8=

Hi,

commit 5550405351199fe78f4a3cd606c07f5ad7220e1b ("usb: pci-quirks: always
assert xHCI OS ownership") breaks USB 3 UVC webcam streaming on AMD
800-series chipset xHCI [1022:43fd] (ASUS X870E-E, Logitech BRIO).
Fedora 7.3.6 works, 7.3.7+ fails with "ep 2 status 13 not part of TD".
USBLEGSUP goes from 0x00000801 (7.3.6) to 0x01000801 (7.3.9).
Same report from other users: 
https://github.com/CachyOS/linux-cachyos/issues/1159

#regzbot introduced: 5550405351199fe78f4a3cd606c07f5ad7220e1b

BR
Christoph Krc
