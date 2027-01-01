Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798821824;
	b=JLwJXQ09qQom+Xmxy+cnSh8n+NZIqdPeRuJChuNeqtqijWXffO4tbCaQ8BKGoWSD++2l
	 mUyyYSaQlec+3kIJUYQV9L2BnGHTcebmSR7d79OYVkjBLN224AJN0rqPdg9boIChzjURh
	 /N1Xt10GIWcg2cL2IRqrgo+40m8kzHgxH+Cz370zHF7acDRG4uFemFczMfQE46eM9KgAb
	 dtuXLrPQ9L/qnNn7SvPkefXBihnVyRaBjAhtmZkHcsYqSl8SBGQhM2p+hxDvWkhAz/zmq
	 F6ykolG8eRvuR3sRxXFQf5fFdad1NywnQoWKdJe0lTVVChsZF8Q9f7bFQmx4dB6H/SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798821824;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=O8lacNLk2V46a6keQvyOV930R8LILO1HzR3ywGD3UwM=;
	b=4D8cSkmFNyDhFwC2OVfVAHZQr7xbEnm+arWPHY4YJxX9Ly3yqM43SiqVsA6fxXPwpaQO
	 vVKMwQlA7j6IfUy+pf7Lq2ah0YodxSwYc+qXXhvWQPECs37YAlXdYvlElZtF11cnHgk07
	 wfmdm9BF1iWBES6svF/iawcffIB8SxzRTYBNXs/P3qWpBVcMQEZEoxgkONIG1Yg49tdzv
	 hGJX5TD0qFAAZFZrhwO4Vke3EEw+cJEDW1p7hPECFHZkJOlKEo1PIeoGsQ7/30G4gnH3l
	 c/2yd42aubTDHYyXaiSQpwuNlxFFi+IifM53EZdjICG+KXcCkSMBKx4Qj4QLYfvYINA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gubTzjVF;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68C61606A689
	for <regressions@lists.linux.dev>; Fri,  1 Jan 2027 16:43:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68C61606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gubTzjVF
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4f1507310a7so4044832f8f.0
        for <regressions@lists.linux.dev>; Fri, 01 Jan 2027 08:43:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798821823; x=1799426623; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O8lacNLk2V46a6keQvyOV930R8LILO1HzR3ywGD3UwM=;
        b=gubTzjVFBd+ATjdpTiyf3BGvd77bhFp2gph0oxZaUs1clq22Spr/Ew2Nj1dmrXCxwv
         hcD+A/POlvYJegjvthyfObU0eAM/hJIZPUZnbc+GzZG2IV2ynp+TYtVeVPNbw1al+m6B
         7cVXmcoUQseKkmHdb9lbx+MuRObuE15SJeQEnHOTxBxAgigiwXNqLCm0+Bl+hk7jsPTR
         EUzyJKgSgTWbHin5an72xA0lFVtCM846UylU7KsiXqofKaPglwXwady+fLOfK97r4RcZ
         7lsnxcnSgFJo77Ayr1Bmr8BFU7QYXyVpNTXC+AokmY0UVWsjnuVy6GhWaid8BY9M0whJ
         6H5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798821823; x=1799426623;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O8lacNLk2V46a6keQvyOV930R8LILO1HzR3ywGD3UwM=;
        b=fDDuuArjQzCL+VsdXchMDm5bZUIvHKCRue0l+rRSiOabv2zHopz51oiC6aFZSYW3w2
         Ys7m6ABkKnm5RdBaHEvDfn7fgbz6+ldwbM9XI5fjXzbgfZRuAlPY9THpYfqpykoBrSiy
         IVT4H9HXf4CPJecBGnrFITOZSnrR5ugHtRCO+UcIof1Z6dNNIHuopMHbw218GFmSL7fM
         g7Pkc1FbhY4CD9jxFb5PK83VUm0Ah5jY+fwT7AhRBnByjJ3Sjan5BgPSs3oIDBIIqXbc
         zB0tQEMNUUxZKDmXap7/Lujak4k394gHAD8HU64dWpSkpOCGpEWVP/inILpdeAFx+E1s
         nnWA==
X-Forwarded-Encrypted: i=1; AL+hErFJFL47vEt6lDbYhRvIhGpxHCD6pkvmbCuCGWAt9FSSq5JsbdixvVuQPvhnTQdnDc74qdegOVO36nNckw==@lists.linux.dev
X-Gm-Message-State: AB4q+uG/kRCpzlWagOnUzmNW9hcuhrjcjDkA0T4iHntI43M5poRdSfX1
	R307gOqj+3IgctRHP+k5uXaxHLvTyqJyfuOP2Us34zIRl0kqWyTDGvTVTp80kHLZR0A=
X-Gm-Gg: AZFdTZdV/LAoT/R9aSj5pqQhVRSHGTE8sgiA8+T3Z0fQZ0tqDxnPptiBO1zEgSoDfMg
	+VTSnJF1H1q5mXqQMWAQmk/VdOLiyAqgukQZVEpSlRsXZ41KyMWBJgm2ELb0Njl8Yc1OauKnhmu
	uyAhXoI67scPze9hSIc4P5Ga2fH+hj8OW5tD4pduChEXgiES7MaFRDYRDis0iW0hIR2tQksNxHE
	u0xwev28U+dVMjntWTUj90+fPkS7vA1yZrIauyS2iQVa9pc+NclgWGwjmbqRy0/WhukVGuIrTHm
	l+a/6hcBoeyzo1lR5WqQOwN+ePBbxjjyfvqPOLSRRZtjDgY0TWX5V+gDBQg4lGRqGGwL/3cuLiR
	SV7q3+dSPJW4nVyP2aY9HvNStv1oq1Fu+GvJrUtF/FVbB7VvFrP0s4xrqPUVJL9F1bXaDA5lY+i
	z/9ooe033E1sFdl91z68uTwHo8an7Uo6/bTB6jh7/PlVsKKUmh7XwyNvtWV5EtW55BohIV54P1P
	ZZrTlC48uxaD6WXSua0sZLq0bInn3zTSnlvRxzHug3+CLyIi8D8zNUxT66ZStpfd7dFMoY2TXkM
	VcBN+FFk/8LwgPt1fC54NUzn3knaXS9BrT+cZ6jQMhcxj59lSq8FGu4H2nFdk0w=
X-Received: by 2002:a5d:5c03:0:b0:4f1:43f3:7956 with SMTP id ffacd0b85a97d-4f143f379f5mr44992379f8f.16.1798821822799;
        Fri, 01 Jan 2027 08:43:42 -0800 (PST)
Received: from LENOVO.localdomain ([185.81.140.122])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef02241455sm80906173f8f.23.2027.01.01.08.43.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 08:43:42 -0800 (PST)
From: Karim Al Houssam al Jobeily <karimjobeily@gmail.com>
To: Hengyu Liang <hengyul@cs.unc.edu>
Cc: Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>,
	linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [f2fs-dev] [PATCH] f2fs: fix data loss when zeroing post-EOF data of a compressed file
Date: Fri,  1 Jan 2027 18:43:39 +0200
Message-ID: <20270101164339.472348-1-karimjobeily@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261117023917.1583819-1-hengyul@cs.unc.edu>
References: <20261117023917.1583819-1-hengyul@cs.unc.edu>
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

Hi Hengyu, Jaegeuk, Chao,

I ran into the same corruption independently and found this patch when I
went to report it. Three things that may help it along:

1. It is now in mainline with default mount options. fda0c0dcefc2 ("f2fs:
   do f2fs_zero_post_eof_page for all the time") came in with the
   f2fs-for-7.5-rc1 pull (merge 29cdc8230e13), so on f69035c81d74 a
   compressed file loses data on extension without fsync_mode=strict:

     mkfs.f2fs -q -f -O extra_attr,compression /dev/vdb
     mount -o compress_extension=txt /dev/vdb /mnt
     yes | head -c 16000 > /mnt/a.txt
     umount /mnt; mount -o compress_extension=txt /dev/vdb /mnt
     md5sum < /mnt/a.txt; echo end >> /mnt/a.txt
     head -c 16000 /mnt/a.txt | md5sum          # differs

   5eced87b7d19 itself is in v7.3 and v7.4 and was also picked up by
   6.6.y, 6.12.y and 6.18.y (6882d458d2e4, 32c7f11a2426, 91ec55ddc097),
   where fsync_mode=strict is still needed to hit it.

2. The damage is not always zeros. fill_zero() reads the block the slot
   points to. When the old EOF is in the last block of a cluster and that
   slot holds one of the cluster's compressed blocks (easy to get with
   lz4), the page is filled with those raw compressed bytes and written
   back as file data. When the slot is NULL_ADDR it is zeros, as in your
   report. fsck.f2fs finds nothing wrong in either case.

3. The patch no longer applies to mainline, but only because of context:
   "index" is now "bidx" in do_zero_post_eof_page(). With that renamed it
   builds without warnings. (I also wrote sbi->log_blocksize instead of
   PAGE_SHIFT for the cluster start; same value on my 4k setup, your
   call which is right.)

Tested the rebased patch on f69035c81d74 (User Mode Linux, x86-64, 4k
blocks, lz4 and zstd):

 - 37 scripted sequences that extend a compressed file by write,
   O_DIRECT write, truncate and fallocate, with cached and uncached
   tails, each followed by a full compare: 19 fail before, 0 fail
   after, the same with lz4 and with zstd.
 - a randomized single-file exerciser that compares every read with an
   in-memory model (buffered, direct and mmap I/O, truncate, fallocate
   modes, remounts): 75 runs of 2500 operations, lz4 and zstd, no
   mismatch. One of 40 runs fails without the patch.

Not tested: real hardware, xfstests, the stable trees.

Tested-by: Karim Al Houssam al Jobeily <karimjobeily@gmail.com>

For transparency: I used an AI coding assistant (Claude) to write the
test programs and to analyse the failures. The results above are from
runs made with it on my machine, and I can share the test programs.

#regzbot ^introduced: 5eced87b7d19

Thanks,
Karim
