Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=64.215.233.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796671330;
	b=dhSb5VrKlxGs5tmw/S4enxLY87VvoMQxPuPbdGrhlyvbC580Hn6GADvuZKltRMdJOJyG
	 4HJUo0zNTFN2LAmJitOspIqnaGPKm//nkXzxL1xJvko64BulEJbfTbt3a5KqZsEG+DM08
	 gpv+YWkShZOkhZAYbfNlaOjLGcrepD2Pn0Tpp6WCFZAZAvvXx/Qj0MHsFMHlvWdg77j+e
	 njx6gwuZcoliY8nr9TfwaOKDOudA0kjn5fyrXH8PrHlhjsxBv2AyNNoq14xFffYiA6bMS
	 Th15M5aOHeUUCj8plSwiLRBmrFZms1TXV9KuqTVlZa+xJ4E9LoYdgefHioIGGaWciwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671330;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=VW+8PxVTq4aPg4xO2Sm+CKRs3RKR/wzQGmaghvt5FOQ=;
	b=ZMeR9j9DT/2NIZdlrx2MeH/HX9uTAgEaD+DyOxfIFvjbfx82eNT/ZRg4A/5slk50MTco
	 xLxGolpwnN1z2Bj2FKutWMD6ohm4GL9QxjWBQSJkhhfxJa6QJNqD7nmSUYz6Ph18uCNbB
	 bX5qq8o3+edt4ftFVm1qjLfcs8mDXBTz5uArFcNz7gy81dCMxuAla0wSYl6NwheZyRrCu
	 mHed/NHr0p6G44B4plT+q9fe9nQXgc0Dy7kjSeQHbxkM6+o2irWMBpd23b4sdHm6PzhDe
	 8EiTrHIr9mz5aLMLTJxKuy7fjHI1ttc7STzff2QquW87/nXr5b6xgQ9NoZdFKEVL1TQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=janestreet.com;
	spf=pass smtp.mailfrom=janestreet.com;
	dkim=pass header.d=janestreet.com header.i=@janestreet.com header.a=rsa-sha256 header.s=waixah header.b=y+ZBs8DO;
	dkim=pass header.d=janestreet.com header.i=@janestreet.com header.a=rsa-sha256 header.s=google header.b=jRdvEXtP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=64.215.233.18
Received: from mxout5.mail.janestreet.com (mxout5.mail.janestreet.com [64.215.233.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33003606A32D
	for <regressions@lists.linux.dev>; Mon,  7 Dec 2026 19:22:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33003606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=janestreet.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=janestreet.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=janestreet.com header.i=@janestreet.com header.a=rsa-sha256 header.s=waixah header.b=y+ZBs8DO;
	dkim=pass (1024-bit key) header.d=janestreet.com header.i=@janestreet.com header.a=rsa-sha256 header.s=google header.b=jRdvEXtP
Received: from mail-ej1-f70.google.com ([209.85.218.70])
 	by mxgoog2.mail.janestreet.com with esmtps (TLS1.3:TLS_AES_128_GCM_SHA256:128)
 	(Exim 4.100.3)
 	id 1xaeHj-00000006L8g-0DNV
 	for regressions@lists.linux.dev;
 	Mon, 07 Dec 2026 14:22:03 -0500
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c5499e2b4a4so155362066b.3
         for <regressions@lists.linux.dev>; Mon, 07 Dec 2026 11:22:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796671322; cv=none;
         d=google.com; s=arc-20260327;
         b=dS4QiWKhEjXRXU0PGDn7Hw6P4//A3punHnQa9lXIHgIcIExu/8IcnjLa0d2NoMJFi6
          sJJvhkrxQXt15fHiYFCGaWke2ihNehRWnKA447L4gjeRT1fhcDbcHLXgntnaywF/RpUX
          sLgkwLFAC95J5Th56bvBY8sW+KiNjIAnMihCjZhJGCmCGV1I2ffSnp+4HKksCX0pSdEJ
          dCiAYLxSTOHmw4qN1GxLv4mBoOsuTNsiDvvjI173AYbC7H/IPqjJcArjei61Wj5q1uKr
          iFMmWe9LYmSy7+nO4BLm+S6uDHL38GPlz26WJTMx4nC6IbzI278iYi3cWXd4vhIoAEkU
          fgrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
         h=content-transfer-encoding:cc:to:subject:message-id:date:from
          :in-reply-to:references:mime-version:dkim-signature;
         bh=VW+8PxVTq4aPg4xO2Sm+CKRs3RKR/wzQGmaghvt5FOQ=;
         fh=U22ui5kIZPT+G/Pw56ur7cjHKChYXNtxlCi4aiM1zKU=;
         b=jZbMgUo5m60TONhT0FVCy5s6f/Cq4vpMuJsTk0xpz8JQTPMm9rqyB3z6tfM6AE9qnk
          OYm0dhWisNJ9gXd1nKamqIAQBAZkB2FOsXVFgfgKT29zfvEyBBuuiDC76fY6lfV9jd6s
          1wMBPqZkXCMy57ZCsPIpXuT9gBVnA951D0ac0nppucPEfunjtuyveSJST57lYPxazGuN
          K7kCvrnk9cbs50miQC4trNrWVc1GTEIcu0eRDbqC8ogU0yVzbPcQGC3Z7qEGnHxHVNcV
          9/3q5QGEGjpndHGHGpZeITNzNpDIl39VOzX4BaH6ailSWwc7NpzdNQNxGVAGeuQw3Od9
          8Y9Q==;
         darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=janestreet.com;
  s=waixah; t=1796671323;
  bh=VW+8PxVTq4aPg4xO2Sm+CKRs3RKR/wzQGmaghvt5FOQ=;
  h=References:In-Reply-To:From:Date:Subject:To:Cc;
  b=y+ZBs8DO3NWm0WMxBPdrk8lCwJcXPz67UNMMcZzkdFnTJD3xtk2T53oBwgBF/ra5z
  i3w9x9HhIXmlOVEZkXDq+wQo1X2U8Fjkwrhyf6o3aA5+prv0VU7zpaIPqo4S2yAh8F
  hndrnOqjN8RrIMuHUGm5pXRb4iv5zLsZRy8e64yrj7aHW6OWEX9PtBotcO8uNNBkeo
  J+B7xU7iIX//cCSTGlgKtCLXuSDMX6iOlzpr9ziBrIH6M185/NWTKBaJKacl3nICFW
  QEf1TalB26kUly7JWD9j6DKO1TwKLScP4zvUYjn6RNWh1Ra9T5rNzwtQsQTJ8F1qT7
  Twg8I+hBUYSMg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
         d=janestreet.com; s=google; t=1796671322; x=1797276122; darn=lists.linux.dev;
         h=content-transfer-encoding:content-type:cc:to:subject:message-id
          :date:from:in-reply-to:references:mime-version:from:to:cc:subject
          :date:message-id:reply-to:content-type;
         bh=VW+8PxVTq4aPg4xO2Sm+CKRs3RKR/wzQGmaghvt5FOQ=;
         b=jRdvEXtPOvRmQAu23TjT6epRHbx/P7HqDpfn+dvXLXusIWY8G9Lh+6ZeZfWyoJAPlx
          YVIdaOtcwRabeMDuXAFLb/Apt3GJuCl4WK5iCoGC8tzdP/OltllpQcPp5xtsjxgOkidY
          aQkohR2Sfl7b8+eIV4imGCadntFzBwk1hW1/A=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
         d=1e100.net; s=20260707; t=1796671322; x=1797276122;
         h=content-transfer-encoding:content-type:cc:to:subject:message-id
          :date:from:in-reply-to:references:mime-version:x-gm-gg
          :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
          :content-type;
         bh=VW+8PxVTq4aPg4xO2Sm+CKRs3RKR/wzQGmaghvt5FOQ=;
         b=vbBfqLLOmT10fURHregx79n9KE6lpZ7QFRR6lWwc5Ev0vJ2SGFDnOKLdmvoAh5obpU
          wGbDeDeAJ7FGK/21Emg0mDtZzI5CeCSwIltzsj2lCFOd1+9LzNM6/CcWNLma1NPWNRM5
          R7HdKntSZyV9vMhtZLZTZ7IpFHkeJvLMjL2RGdVCqe4h/U0QzRsXjNvSxXAFYlAXPCKc
          nAArocNwumj9OxjV+gcrCdNriCjqBuQZt+hw+Ckkqft7ZmMhZqocl8/P4EVWPtu7tnzn
          W4S0+cR5/+sXao29v5bbAYcVwX+1ie+sFRoC+D6D/yfCdbxtfBqoBo743hYkn/dpiYjS
          ODfA==
X-Forwarded-Encrypted: i=1; AL+hErHdDXD1h4l1nfLAcw3q9jQVtuphzafDUG1r54CLlKPFnUnpQ46pHqu1IADMBzAqLlRatcYi0/vLYuqJLA==@lists.linux.dev
X-Gm-Message-State: APuU4Z+RnbdGVXK+GXXqb9MqE5N+/LFuneIs35Sr18Tmk3x+N/P197Du
 	0xMbFA6kiQD1kPkvzRUoQnkWr7uWukpc5D20JQfwqJcFbxjbw5kOlp41jJbPxZUxoVbH/wXjdw3
 	eEvLPxTyy8wy4SpluC6x4fsZ+IAN5+ARcyKSaswjDM+Ez4PnJZVE4PqBNOSQ52iyuKt2agUOhWh
 	KBrYaxNx7XRsHfwybDsvhNuMQ/x4o0+99A4m8hig==
X-Gm-Gg: AZFdTZcA8oOuR2M9SEDkTUEtLY44sYz/sLdgQ3SewptnWYg93kvbsUXH90BivD0d772
 	rePX9bJmEy1V1/qoQWiVfGkdD/HrtPWEiyycJQnrmLXXCilKL2+e55TwS0ZrjRBdsXWFkXW9CQx
 	NVD5Z5lX41yUkF4LWQAwVHw9IkI+u56JdG8xxFBdUfyZgzCza2NPFmMvv6
X-Received: by 2002:a17:907:7289:b0:c4d:28ba:f221 with SMTP id a640c23a62f3a-c52624d20a6mr728675766b.42.1796671322134;
         Mon, 07 Dec 2026 11:22:02 -0800 (PST)
X-Received: by 2002:a17:907:7289:b0:c4d:28ba:f221 with SMTP id
  a640c23a62f3a-c52624d20a6mr728675066b.42.1796671321855; Mon, 07 Dec 2026
  11:22:01 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261130193139.1401044-1-ehagberg@janestreet.com> <9831f184-7a57-4c99-8871-79f555389f24@leemhuis.info>
In-Reply-To: <9831f184-7a57-4c99-8871-79f555389f24@leemhuis.info>
From: Eric Hagberg <ehagberg@janestreet.com>
Date: Mon, 7 Dec 2026 14:21:50 -0500
X-Gm-Features: Aa3M54o42sBIIQy7LiFJVS7gaL-u_qKl2jECDciqXuEDzDSjyXvWFVyReymu51Q
Message-ID: <CAAH4uRDndufn49akadOF7Mx_NyOUM5N_WFMTnW+s6St-Oe0WDQ@mail.gmail.com>
Subject: Re: [REGRESSION] md/raid10: far-layout member left with stale data
  after bitmap re-add (6.11+, 6.12.y, 6.18.y)
To: Thorsten Leemhuis <regressions@leemhuis.info>
Cc: linux-raid@vger.kernel.org, Song Liu <song@kernel.org>, Yu Kuai <yukuai@fygo.io>, 
 	Li Nan <magiclinan@didiglobal.com>, Xiao Ni <xiao@kernel.org>, stable@vger.kernel.org, 
 	regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 4:35=E2=80=AFAM Thorsten Leemhuis
<regressions@leemhuis.info> wrote:
> Usually the stable team prefers to stay close to mainline, so they
> likely prefer "backporting 7435b73f05fb together with the patches it
> depends on". But note the "usually" and "likely": if that would mean
> huge changes then the other option will likely be preferred.

Thanks, Thorsten.

That is what we plan. While testing the backport we found that
7435b73f05fb alone makes interrupted recovery worse on 6.12.y and
6.18.y, and that mainline has related bugs. We posted three mainline
fixes, written by Jason Chu, on Friday:

https://lore.kernel.org/linux-raid/20261204174621.3475573-1-ehagberg@janest=
reet.com/

Once they are merged we will send 6.12.y and 6.18.y backports of
7435b73f05fb together with them. Both are tested on bare metal.

Thanks,
-Eric
