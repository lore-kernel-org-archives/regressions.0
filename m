Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608566;
	b=0uaxxX+yBUWaT+2FUZgtgKCQM1lbklUW2u/zZO7It0pDU/y4+j3u2gY1+on+3LEr9Rl9
	 LW2lm8nxsRsq4BqavZJCI4nWhFF7xvURLnOjgCd6cdmNT8U7PX31xngS1dg0Cy9yx20Wo
	 zYJNcIVHOnxtIkFGivj1t2WA3zFPP0uY1KtVXB6AhLyCoPpEJ+1ifIU5k+hu0NOk5eUM3
	 C0Q6umzLpwpyibz8bdsHuaJCw+DBTjs+1y1Ub8he9b2bqs4UFGdDflViZICG5+T7cGY9h
	 EX+9T/jHzwn+2x9YSEVHA8SX+yBzOjvOTFbmmzZs0sJQsBHn/B7pMDliXBuiuUaRJ4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608566;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=Cqm6n3i/17C7ogbSf4SpVaj3atXRd2lSuR4sptuJfxk=;
	b=OrsE8yDi3LgKu9eZ2ZyiO/Z76h0behG2aSpK8ez1IR9l5i+RvTdumk2TO43aow/ZxlY2
	 GZ5z4MFMzs1b29LaQiCegRVZUkKqQAPAxPLVrc/1dajMXGp0YtGjCNqaRdZTpYFIRBJPr
	 eH9YBTZ5ok85sph84mqKLeMeyvND4UHC2p9Jr9c9yNnfhtICpvClU8hVszbfLR7Gu0XXJ
	 X+0usnjzrPWv3yv6Iwe7WcHqS7hUKmkESCEglmd3/bOdaWkFbNR8vqSGp60r5UL2MkjoQ
	 KpWZRR189YIXnS5ZEEpXZd9E/JQHB25TUzt3Kjq0rnp7uV77C0kv1k58LoQbOQtJZUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=kAwktF7v;
	arc=none smtp.remote-ip=209.85.160.41
Received: from mail-oa1-f41.google.com (mail-oa1-f41.google.com [209.85.160.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B75A2606A32F
	for <regressions@lists.linux.dev>; Fri, 18 Dec 2026 15:42:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B75A2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=kAwktF7v
Received: by mail-oa1-f41.google.com with SMTP id 586e51a60fabf-46556b9e02cso626689fac.1
        for <regressions@lists.linux.dev>; Fri, 18 Dec 2026 07:42:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797608565; x=1798213365; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cqm6n3i/17C7ogbSf4SpVaj3atXRd2lSuR4sptuJfxk=;
        b=kAwktF7vrZ7Ig/TLCTbX1YL/RWv1ahK1jroboqAgc+nLhycyzqMBsx8M0C37LVrMsY
         QcpdqAfBd0y/yFvrJHi4JCXmisaFDMNdBWe8bpgWypckbvFoIEtrjhGmNn2iIn9TG3sB
         nFyP2ua3VPn2XBFxCMBwQHTXVZre4sisORT6gym0XCwClVH4/CEVB+QmDQzRKukIo/DK
         KMfUN6P5BXWxxptCxhCdSPdNaNZPOijjdHPj+BeVw1qx4I+CHI1WpnS8v3ZICra7PDhY
         y5hI2y0QIyq9FoRyhsvIrDlJsT+wBrGQ9wXrd9Y69JQmThRfy6+/tR2M0YvAQ9p8aLdA
         pRIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797608565; x=1798213365;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cqm6n3i/17C7ogbSf4SpVaj3atXRd2lSuR4sptuJfxk=;
        b=mNva76GAsl5WWx1hp5CXAmYkt+y5HNARaUmOAk0nwSbUTj7ut6WMwG920meD8UBitJ
         cKDcSx33jKJUb8afSK6/DRsyP4L57K6KVej7/StuRA+q76Vey2WrOsz280GFmNCQTXpZ
         WbCgEM8iLCt0zbhPml9D8uUld2cxPQjGf80ZZM02MR/K8GFdODG5ypRuReiSV6/OcJvF
         UGBYdkjFp5IugAFaTmi/fkPccfF7tP5C5BodJx/MH0aG95l7MhHQPPZCh77Ve5PlsFNH
         T/KTte/1AVJy5RGqVea70wmaIZVU8fbiDEoHNDA6WKFfskrvtbkP1+9Ugp4J3EAj2AGq
         jH2Q==
X-Forwarded-Encrypted: i=1; AL+hErGsIx73HaOUvva1Ka11gYIYWjjB2EgNf5n/fjEzt2nHifF+dvQBdxqGbbK8l/Y8HGYjmVozhtvCUNTjkA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGD3Ma65q6LYLeoNpAYkXgAdNvcQGzI9R6jdIjhdollHXvcFWAv
	RsDCGh5UBMFR4oAhe4b0n2Xn6iAPP31wORD5igzGvyMCJNFMSHV6PqrGDMW+YiA1hRq8+MQtaFu
	ZeH4h0pY=
X-Gm-Gg: AZFdTZcqZX9/JoZLdk9e7H7cAdFHVj5J8ANF3nJ1+wydwkQ5DYtEI0f/iamB1N7pw6J
	UZINvMMR9QAsVDNmXcPODVtU7Z+9ca3oTWNuAXs5KKaBvF5nBCdwoeouj3YAtJEQDrlEJi7RCVd
	67tdVMzd4lOQ8Kx6Ye8xnPLdToK8FwEgBtB0JifL2WdvYXHqTNREzoZVC7YJ/fLVPuJqr0lHdox
	Vx6UAlV61/iMwYVjDdEGLDWLueBm46jYrAjcLYoXkmojeWWGYh/ZfZncXmmAY7jTBfMXJjfdu7+
	sXHdDUb2GapEHmqpboCiXmmA8i81hkzPeJeuVllKTwdQxMtGogUYnsr29ZMJo5fl5dT7xMLKAKq
	T6stsPCvJfOCKWRDO7cM602fyyoK8aoH5QUcNy5OUhAsDZDviiy9NOQTwg7VoSm5F+nBtR8Ig5O
	aAm8iCpowFsSQoGTmD3Cy77brXwYAOXIQcBpc825qeP4eptNXJh6tyAwnqDrKa3DG7SqAO2+x02
	n2j93Lfbqv53y2Nl8cfuclCnXExT4ZUEQ9Zbp+vhHIaTWl9mI3sy86Yx9m8fdpwL5ZVxAtFAk2K
	MwXkh2rzk7cM+Y6nk1u5XsUqrxgKPB2gIimV+aVVcsJKpLiLcG7JpDbOv/OAQCFwDhN4RN+JNDB
	KbFlM2IZXxzqDV1f7qcCh86lq2kDVAZDzvqKcUL+gCInIp2qpZOY1QLrfTVBhP6v5wN+8
X-Received: by 2002:a05:6871:7516:b0:4a8:15a:b062 with SMTP id 586e51a60fabf-51112181cd9mr177787fac.25.1797608564708;
        Fri, 18 Dec 2026 07:42:44 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-50caec809cfsm4572035fac.2.2026.12.18.07.42.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:42:44 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: =?utf-8?q?Fr=C3=A9d=C3=A9ric_Nass?= <frederic.nass@clyso.com>
Cc: linux-block@vger.kernel.org, Ming Lei <tom.leiming@gmail.com>, 
 "Darrick J. Wong" <djwong@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 Luis Chamberlain <mcgrof@kernel.org>, Tal Zussman <tz2294@columbia.edu>, 
 Ng Tian Xun <luckilystar08@gmail.com>, 
 =?utf-8?q?Th=C3=A9ophile_Bastian?= <contact@tobast.fr>, 
 Ilya Dryomov <idryomov@gmail.com>, ceph-devel@vger.kernel.org, 
 regressions@lists.linux.dev, stable@vger.kernel.org
In-Reply-To: <20261218150519.74965-1-frederic.nass@clyso.com>
References: <20261218150519.74965-1-frederic.nass@clyso.com>
Subject: Re: [PATCH v2] block: don't take i_rwsem in blkdev_llseek()
Message-Id: <179760856315.23777.7479217075289481430.b4-ty@b4>
Date: Fri, 18 Dec 2026 08:42:43 -0700
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.15.2


On Fri, 18 Dec 2026 16:05:19 +0100, Frédéric Nass wrote:
> Since commit c0e473a0d226 ("block: fix race between set_blocksize and
> read paths"), buffered reads and writes on a block device hold the bdev
> inode's i_rwsem in shared mode across the whole I/O, while
> blkdev_llseek() takes it in exclusive mode.  lseek() on a block device
> therefore has to wait for the buffered reads in flight on that device
> to complete, and readers arriving behind a waiting lseek() have to wait
> in turn.  Processes doing lseek() + read() on the same block device end
> up running one at a time.
> 
> [...]

Applied, thanks!

[1/1] block: don't take i_rwsem in blkdev_llseek()
      commit: 755f95521055dd79e3092b5c72ca5729d99ea791

Best regards,
-- 
Jens Axboe



