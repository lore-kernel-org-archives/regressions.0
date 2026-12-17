Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797490443;
	b=LZbi+IuoUzMGo3IIQHjd/gra8IP0SHfNjnTSmA4gyuP/Cx6ilQszdFJwNgFhHXYIRvu7
	 VUWVJ6bAcsG7GMSV6mJ2FYQibfFdc3t9dtd3465KU+GtlmtKMbo+OKDIVH3L/VNESPUvp
	 bx2+bXOqqX46+qpw/GDf2MwIDnWKTKRE61G69Z+EhhaDuc1lgglyTuue6ZKPAqTTwpECR
	 ynIJCaYB+OF+O4nYPtLQ2RHXe7IdOAgzpXGm99z2kJVUgUSK2TZ96fYZnokb7pBu4V3Bm
	 wBClK5O277yRzi1ZkDHdYq3yA1rw1C/Feq8DEBpFYm5Qh2DzHSLxCSV8NujKhD9d2YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797490443;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:Date:Message-ID;
	bh=9aD6mIPpIAqocVAirsjkZn/wgWIk9RPrKd5ipY0Lxvg=;
	b=EjRPqAnr5v+NKPoecJv3MqlIBlHN/SiR4df3Tb9gNu5cEDEQv7oRIAJmgtq9XlsKMfm/
	 FvT0OybNpJBhLnFQxw7HHeLqeWpUiv/2OxnasjExlqle8O7ueS+ly8jHceDOxHRmncWfE
	 bwJuPQy3WjainQG4MguoKkAUnSttFTjvW67yZ+SpYvnZedAzaYlQlHjWmbAB9tewwE6OD
	 VQxUpRjkbmGGYoovEr2KZE4PIo4gGhkxvOpoiOkhK/VvrwxcwMGSKvOUHEkyhZsY47XKb
	 jx6/U6QmJ8IQoar6bCYyBVk2E8Z3NmksXwh9IXErlAqt0ocF/6YgBYs4C1rAa0jktOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dJR+kk3a;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id A6B62606A327
	for <regressions@lists.linux.dev>; Thu, 17 Dec 2026 06:54:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6B62606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dJR+kk3a
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f06ff94acfso2660515ad.0
        for <regressions@lists.linux.dev>; Wed, 16 Dec 2026 22:54:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797490442; x=1798095242; darn=lists.linux.dev;
        h=message-id:date:mime-version:content-transfer-encoding:content-type
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9aD6mIPpIAqocVAirsjkZn/wgWIk9RPrKd5ipY0Lxvg=;
        b=dJR+kk3aTkaPgkrwjRg2KF22q2eDObqGdcdlP0UUDsyQgO4vl/1jM65nfQR1xA37m6
         rfOn7tVQ9QR0XripsR4uNSvNi6naXXAtWVAorNPhDhkL5OR7rFjYHTTUjR8LSp93Vsex
         2hAkuRb17uii2c5kc/9JACHtREeYajZUcqu9qi0Spva5Se75V12HcKXIuzxkTTgDTYlu
         Z4muYk9YV0sv2gOWSEWJf31s/NCi7KTQ5Ht//un1fuoKB8ZZYLCpndUec2mNqBRc+hWz
         xafcDvAq0a7JoqMNIbestleRzZqVwKtrMLgW3PtLQfqUiz2Ug/u4wNfOYgxdksaE/El7
         Z2Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797490442; x=1798095242;
        h=message-id:date:mime-version:content-transfer-encoding:content-type
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9aD6mIPpIAqocVAirsjkZn/wgWIk9RPrKd5ipY0Lxvg=;
        b=qhnwJNF0AyO4M7LYEqAKB8/cu3+Rb8l2/vdFpEjKHxFcp57+9h7V4CCTQvUDk2BWi7
         uAcs+fQ8JjZXJgGj/0096vWCRGQaXCsiG4X30R90Rys0vavOX2UQxxlXYMR9NRel3hXx
         fgUTF4mzIrd1Amp1mN6AyZH22zQ5VlbUYRlCjXAW2tR6wzXUf/4U5zd3IUXbcxYy1X79
         HnILPBw6FGh9cbfe/syH6uOeSmsgJ2BhMf76PM5PJtvJkLu9A/qPrE9btbptkoa9hx89
         OqQVh5INHC/YKg+6le/4AtJ/sv6ikjGIsTI1w1mgbo+Vvz0rLGRaXKGqNxuoE3NU9Glb
         0jBw==
X-Forwarded-Encrypted: i=1; AL+hErElv38gYFlDPsetAvxtrKwVzSXTqY6rbl0H24i0Vv2NzGECVDcixeMixXclZqJqwxFjG7HRdDKOBcWNWg==@lists.linux.dev
X-Gm-Message-State: AB4q+uH2nLqCyqz/tCUJTsgP2SYtaAYycdTyL1bKtgpqEY50gNOog00a
	Qh+zHr0K4ICm1CjwtTfxOGC5tK7BbNlQNBg0pczQthpfSvhjOg7H1IjF
X-Gm-Gg: AZFdTZc6vPXdRNG5mtWikv0FxO0MIxK8oqvmt6oq6C5jP7cIMvXxA0uwP3IQ7pasl3V
	MKKQ7iQ94lTGdXxohwCVcR3UOi0axgL0SioFFtL/Yw0a1s1pv4kxHSfYLVXVWvXFGk4Si7f773G
	FuYQ6jTRkfYd+69P24bar/FkKLunwxctp9wyOxeRXrF12KBK+GraMDwzJ8wD86Lv+ma2vDOMwFG
	j+M7xmrLmIZYWlshgkt0G2Unbw72jgzzdOxFT7ORvxYDjaU67PzVSnt7M3soHQA+zBtSViJ8sBX
	OW8rkAKRxS6R92nm+V0NtmXA1CcaXh2jLte9ZGzqnISkEnPG5hpBnxOOIHwJ1NFvk2RdnlxlA+d
	EKAeVNDWDGmpOufskW6MKX7lw0i+PWrutC0yagjOOiukJEopfvo8YG5C9q/QZXthYrMrFrkprCm
	FmyOeMahrGvfgzoJQBzxDn8PR0vdK0W2sArIa2tVEwiJ2v/Jm80w0/wJ+E5mnRhDa1QNXhWBwfy
	tQsj7cYb9Ic7+2IP76F6yZlJxzS8jFFZ1af67eqoDIFxU9sZUKyz5qlsi/gawDHwCGgmZ45KzIZ
	SlmLxRijvV5BOIu23wK+RLv61aSq4mtBRCuUebH3IbOqhogWc4jSxlEcqR2m7Jn9sR2TvvS4UBv
	rezaK7h+GDCjktH18mJyv9w90r55KTUJZacwytw==
X-Received: by 2002:a17:90b:53c8:b0:3b7:e5d2:6378 with SMTP id 98e67ed59e1d1-3b97023e2edmr731280a91.29.1797490441777;
        Wed, 16 Dec 2026 22:54:01 -0800 (PST)
Received: from [127.0.0.1] (151.240.142.34.bc.googleusercontent.com. [34.142.240.151])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b9351edd5csm14598024a91.8.2026.12.16.22.53.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:54:01 -0800 (PST)
From: Ng Tian Xun <luckilystar08@gmail.com>
To: =?unknown-8bit?q?Fr=C3=A9d=C3=A9ric?= Nass <frederic.nass@clyso.com>,
 Ming Lei <tom.leiming@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, "Darrick J. Wong" <djwong@kernel.org>,
 Christoph Hellwig <hch@lst.de>, linux-block@vger.kernel.org,
 regressions@lists.linux.dev, Théophile Bastian <contact@tobast.fr>
Subject: Re: [REGRESSION] block: lseek()+read() on one block device is
 serialized across processes since c0e473a0d226
In-Reply-To: <ayIa_Vy0kAsRujRX@fedora-laptop>
References:
 <CAFgQXt9Z6DJ6mrkhDwbeu3Qaj7F2e2oDOre8cecNbDGjeBCmmQ@mail.gmail.com>
 <ayIa_Vy0kAsRujRX@fedora-laptop>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 06:51:21 +0000
Message-ID: <179749028162.97412.6182481918615916230@gmail.com>

I reproduced this on x86-64 and arm64 and confirmed that Frédéric's
change restores parallel buffered reads. I built mainline db76e4b3b62c
and the same tree with the proposed blkdev_llseek() change.

Each test used a four-vCPU guest and a memory-backed null_blk device
with a 100 ms completion delay. Each worker independently opened the
device, requested POSIX_FADV_RANDOM and read sixteen disjoint 4 KiB
offsets. Median wall times over three trials were

                                    x86-64 (KVM)          arm64 (HVF)
                                    before   after        before   after
  one buffered lseek()+read()        1.663    1.663         1.647   1.645 s
  four buffered lseek()+read()       3.744    1.664         6.501   1.652 s
  four buffered pread()              1.663    1.663         1.647   1.650 s
  four direct lseek()+read()          1.663    1.663         1.651   1.647 s

All builds passed the supported seek modes, out-of-range and EOF
checks, 40,000 relative seeks on a shared file description, and
SEEK_END after growing and shrinking a loop device.

The x86-64 builds ran with CONFIG_PROVE_LOCKING and
CONFIG_DEBUG_ATOMIC_SLEEP. Both runs completed without kernel warnings.

Ng Tian Xun
Work contact: tianxun.ng@bytedance.com
