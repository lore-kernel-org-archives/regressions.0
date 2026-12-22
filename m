Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797923474;
	b=IT0GYq4ETlBJjwz6tnFcpipw4bkastYPoPb8JQUYjXR6nPDcpfANCiuh95LB1DNmr7Fq
	 cWQqeJuMezDMILLbOBvUGX4LwFMA1Gm8spxBx5W0m1a3nq47rk3yeQaV4cSio3pjKPsg+
	 LjVrVVSxdWF9MTNT6plJUP6Srg0FKPWZleN2c1QUCNf2HQCgf1WmhVKYY5HrkRo026QEu
	 fIFCQN2xRgBLost3wBUHWmY3v5jVbg9geiUc8xaIY9PsquLUcPdGcGZBU74//Ey8eqJIF
	 dvyCePnonjjzrPs7guZUmQRcqpnT5aLc+W8UuCJ4c2K9y4J8xIdT+UCV18oh5WJGMyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797923474;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R/Qf6mL8vxZ9oN1hZtaJf28flPschXQxvK4pylfgVcw=;
	b=QVm0BOfPwS/KnPuaGdAZL13MItpYU5lU3/EEn41BWwS58tNJe0mnRNztnsrsCAk2Tmzu
	 MRmzuPrM8NfJLxYoGb5iHyl8bFVnOr5X2D6cCTSOBqd/dfwYOdejym2DGm4BuhtzyhphV
	 LCmYa/mtkv6L9uR2Sj+lkschXbEuoZpGGrzLcppqEvWRaaeaDEGIxw17nEpEElyh0qxPB
	 d4iX/E08KVuyhobSV3Fg0qHHZZ62WFqkRelUECj3OChuRsmsno4aEPyqpkCaXHlkw0n9W
	 3fwqPLOIJthPTenQFNEDgDzUOP07zKF2uPxM0ukEWOQvOI4CqQjrobIQcxKj518399Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kFRyTi6K;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BE2B606A682
	for <regressions@lists.linux.dev>; Tue, 22 Dec 2026 07:11:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BE2B606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kFRyTi6K
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38a2a394335so650592eec.1
        for <regressions@lists.linux.dev>; Mon, 21 Dec 2026 23:11:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797923473; x=1798528273; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R/Qf6mL8vxZ9oN1hZtaJf28flPschXQxvK4pylfgVcw=;
        b=kFRyTi6K9nNkuzwyb/6hgWYlf6VJUktf7+BsrIhKG7XGVBFNeTaxL2XovenQB2aq64
         xx/2bxkAnulAoiWfqT/Ewvq61EKko7WtCsw7hnf9m+CqG1ZB2CVnVwx3vD0Zwb3wZ43q
         /+kfvAZG9IKmkKW4Ymr+Ekso1BvRi1aH/tj+roGoPNC4hz8XeCmzbI20gogThTPbZEWx
         4lkvDwCiH10uyN4fpy5KNShUQnyn5CBpZYOWrB7nyikCQRT/57+m0grB/OHiD22m/sVc
         S9cGpRhtZxXflqoaJieaUZTd+KtU8jO/7vyGcMZwxg800RrQPC7ioHQcgpVbaGEDgxiD
         LG5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797923473; x=1798528273;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R/Qf6mL8vxZ9oN1hZtaJf28flPschXQxvK4pylfgVcw=;
        b=AjbTIkiy2IooMQMi7AphpvQlu6CpA9lnoDb2GSOSmph6q3tZs+8bfWj/FDhXniizqL
         iEMxyTg5M5tqX6MXrBEqUiTOZTImIk0GbLZYY3iTXxstN3s1RUoFHi2fFvRY0+O8eK6k
         HUSEGIuPUfp+k3K9Ee2l/6EKNrqwFs2egMWiS8jew1nBexp23xFbd9GvWxCkBVJVpccN
         TNOoUB23iqK5ZocJpJfuZmQY13YGGFwZgNlbIT6igrwj/iqGpWwLbe6b9esQ6eRrNiSD
         VqR4d3pOR85RuaJg1eDvgKtE+35b+GPzmso1hfqOEfW79iWy31VXf8J/htUW0JCHrepV
         7w6w==
X-Forwarded-Encrypted: i=1; AL+hErEgWaKuj4PafkJ5CH9T6UYICr78pch9xp1JIbPnnQz/m4PbgY/fT9lWPa0xFc/AIk2n2dMmSfNVFDUKFQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGjtW4EPg1gpVTPOZbZY6dON3mYiKAlZ57NiBppFjV6tPKFTsZY
	n395RqJ1pvOkm2xuZUcqx7ZwPHjpPJMiJiraDsih3m0p1Kg/oa99+2F4
X-Gm-Gg: AZFdTZfG6s5p3jbzv4TOoUnbPK0FG5RMgKDn35uajScQBYCv5dG0iRGjD33DUMzp0LT
	VVL/MYQhRGi6qdhJjPZO94hHhROr7G7j8kQXHam5GcdoKZ99Kqnlms2DYGBO6qzlaaHJHo0q65C
	j5JPXl/gW4MtRKl3C+O09OPL6wgEAQV54z26pDKQd85tD3iURKBMFyeijjwwh1NUWmLizWL/cZ6
	zaKVUThNcspBt75hQYWScE5+yExaeUp5hyAiOuYScwP/1lVjnnwe8JS1wzVMX4EmnHuh7RQ3Gy5
	8MPV1+8n8N1bgB3MSDQhByO2tuCFWaDLedZr29zZ5oXTfCbSwyppDq6Ky0XTjYyOUIKSRywdJgO
	0Ng2ghxa5jyomGUkZnAJP6GMISNZlFAqSQOfNNOb/3KA+NOJHKQUCyx9DaSEkbsK5n5JtUUDXyx
	R0LRrfrwaYRxD7yT+XVmIfGMyEmI4bnCLkE7AnsPZjt1iWWXtrBhQvZNMHcnx0MvpO4PzJ5Ii/6
	0kIJZJA6gMl2hM8g4ELgBvEe1jP2mm1aeVyBmmVnXGucEltHFrBx/sNbQe5WkjKsaahMBa9QGPj
	LCSfyEemHe2c0dLKpmkaUMvmXpPcj7nu9VHcgF54Tp9uXkKidpHOXGPux5S7MBV5OAG+VTcMEyY
	83ZeYk26YP3zpmpoF6RQB2p53CqqV9dcHn9L/p36aFMHFJhaddbDaXo953+E7hMlrniD7uiXu
X-Received: by 2002:a05:7300:504:b0:379:f7aa:1013 with SMTP id 5a478bee46e88-38b182a901cmr1628175eec.15.1797923472985;
        Mon, 21 Dec 2026 23:11:12 -0800 (PST)
Received: from Developer ([102.70.111.57])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm36000863c88.11.2026.12.21.23.11.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 23:11:12 -0800 (PST)
From: Seke Kazuru <kazuruuni@gmail.com>
To: Mike Rapoport <rppt@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Alexander Graf <graf@amazon.com>,
	Chen Pei <cp0613@linux.alibaba.com>,
	kexec@lists.infradead.org,
	linux-mm@kvack.org,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] kho: restore the linux,kho-scratch device tree property name
Date: Tue, 22 Dec 2026 09:10:54 +0200
Message-ID: <20261222071055.597-1-kazuruuni@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.1
In-Reply-To: <ayesLWYsZz_OB3H1@kernel.org>
References: <20261216102159.1434-1-kazuruuni@gmail.com> <CAL_Jsq+3MBrU14r+Zr1XvvqHc_0nSR-+sAPWCQ0q-7xree9L2w@mail.gmail.com> <CAJATrkyeXgE3Ghqv381xzv-Sj846pB9eet=b7YF_m0eyB0Pf9A@mail.gmail.com> <ayesLWYsZz_OB3H1@kernel.org>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Mike,

On Sun, Dec 20, 2026 at 12:21:33PM +0200, Mike Rapoport wrote:
> Please don't top-post on the Linux kernel mailing lists.

Sorry about that.

> https://lore.kernel.org/kexec/20260811162642.3504565-1-pratyush@kernel.org/

Thanks.

> The renaming series should have bumped compatibility string, that's the
> only fix required.

Agreed that the string should change. One thing on arm64: the
compatible check is in kho_populate(), and early_init_dt_check_kho()
returns before calling it when linux,kho-bootmem is missing. So with
"kho-v5", an update from v7.3 on arm64 would still drop the handover
with no message. On x86 the receiver would print "incompatible with
'kho-v5'".

Would a two-patch v2 be acceptable: bump KHO_FDT_COMPATIBLE to "kho-v5",
and add a pr_warn() in early_init_dt_check_kho() when linux,kho-fdt is
present without linux,kho-bootmem?

Thanks,
Seke
