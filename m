Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797212791;
	b=E1B3JnQ4kdQTVsv0sNNsStnwZdCDzAXhIK6PZnWj0wZbgtTySer4CZBliM/ZFFcaonEE
	 VbZ3Tz4JoPdEZdAqD/zPLLvqeMDmUAsjvwvpfCr3GIWh1oLef4Ts1T2vxMwBN79b8TAXQ
	 rqa/2QE1OEYRrxxbxaSUzIapA6/ro+UMC+1/HKKctWPY9qD9nBs/GKiCLx/yIQpO4v76b
	 C7JYKDHSKnk8hmnKylH0/alj+T2c5OqDEpZR55T2Uv9ylu0ZiK3heyFmBIE00hg6Re7Af
	 yB9lfSkdbEKHEi/r0qZo7FsVQhMoPmrkGE/8EdzAFFnGzqDAnjdC9kvw261DNVRwV4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797212791;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=er4m4E3F3rvQU/XK0GA5QfoP5oro+0RBBbawzdwfhJM=;
	b=DE3jLg6XhLyrGyuxrMzCE9VMsSUXT4yfj91dKbVSgM/ZsUFxCuJ8Yfz6nJ5jIk1TTYRt
	 ZLMoAQlnaWY4rnV+Y+ssTbzOFYsoxr+OOkh81OI0O7KtXnzVlvu5xdA/kG5Pp7Bsx57Sv
	 V+CkBu/0tQBCflVfQBUrmrmuC5ifwGUP+TJDydgzn5F1P9IRZosg44C1ns+Hn4syVe3X0
	 cYzjkbaBB7Ex89uQejInBUU4yO4vtjky0iKUJ2Lv4EBq6OhRjUcvCJDNfyBGdPYy+2iQt
	 3eKFvG+mYRNffYhdYck5pyuIcsii01YGU9VAN3sI3ssP4cZ+M/3rD6n5wZHey3rktag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=QVCDq+05;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F96B606A327;
	Mon, 14 Dec 2026 01:46:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F96B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=QVCDq+05
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BE1kJxvD2699232, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1797212779; bh=er4m4E3F3rvQU/XK0GA5QfoP5oro+0RBBbawzdwfhJM=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=QVCDq+05jTfW3uTEjuz2QQIxBEgGBa53XucT7EOfuzty4PqLHdRITFqT9HLjkoTWL
	 BcvEUPgXh67ivh5+uzYDC7hSW66jOav+5SSMPUyrebzD6KsU+xTnvHdlBLcuL0lfQR
	 wUA+yOEsDRPVl7NwhLfUDEz6BCMoAbXRoPymSNY/r1atjAPPGmSjiXRwyP8Zlj4FQb
	 2RwF/MNxtb6l48+9q4omuWNzaIzD2vRtRxjmIavC6TcHs6JH62t5TP6BlL9dj7xwY9
	 kNkYlJHG+7kUbvwqtY3VqWDrDAFdF7NFSUXIOkis7Y+mBVQZRo0GbT3ysHbpPWqoe4
	 /MH+q7EOusEXw==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BE1kJxvD2699232
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 14 Dec 2026 09:46:19 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 09:46:19 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS05.realtek.com.tw (10.21.1.55) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 09:46:19 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Mon, 14 Dec 2026 09:46:19 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Sviatoslav Savynskyi <sviatoslavsvii@gmail.com>,
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
CC: DeanKu <ku920601@realtek.com>, "regressions@lists.linux.dev"
	<regressions@lists.linux.dev>
Subject: RE: [PATCH rtw v3] wifi: rtw89: fix firmware offload masked write
 values
Thread-Topic: [PATCH rtw v3] wifi: rtw89: fix firmware offload masked write
 values
Thread-Index: AQHdi2mjuTeo+lwDs0ecIzx17ba7hLdbwnIw
Date: Mon, 14 Dec 2026 01:46:18 +0000
Message-ID: <843379b898094f739d7b93e06efaa5a2@realtek.com>
References: <20261214012227.41953-1-sviatoslavsvii@gmail.com>
In-Reply-To: <20261214012227.41953-1-sviatoslavsvii@gmail.com>
Accept-Language: en-US, zh-TW
Content-Language: zh-TW
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Sviatoslav Savynskyi <sviatoslavsvii@gmail.com> wrote:
> During packed MAC initialization, the masked I/O wrappers position
> data within the register mask before dispatch, but firmware offload
> expects field-relative values.
>=20
> Move the shift into the raw masked write callbacks and pass the
> unshifted value to firmware. Convert the offloaded set helpers'
> bitmasks to field-relative values, including noncontiguous masks.
>=20
> Codex GPT-6.3 Astra identified the defect. ChatGPT GPT-6.2 implemented
> the reviewer-suggested revision and ran callback and build tests.
>=20
> Fixes: 6c095c657b31 ("wifi: rtw89: coex: batch PTA init with masked IO of=
fload")
> Closes: https://lore.kernel.org/all/20261212205245.2691988-1-Sviatoslavsv=
ii@gmail.com/
> Signed-off-by: Sviatoslav Savynskyi <sviatoslavsvii@gmail.com>

Acked-by: Ping-Ke Shih <pkshih@realtek.com>




