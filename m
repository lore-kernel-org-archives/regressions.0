Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797661793;
	b=kzOSqA8opt4VRVqtrMxqtGqWChqTV24RZrbEPliuVEphMU7Ptf4uVyPNT9CrAGr7t4KE
	 JKvBJ5xwjWnYLhL13PdkPehkh0w2R1Od/vD3qNupunA1xpF1iVtegVhQnoqoxTjhN+Ajh
	 DEehrLEx9aF5r/7CZmAyPbpZl3wpr6uNxKoVvt/9+mu7+9A+qgwnUS0oFp+11rW3yv1Cg
	 KKDlIto+ZPydW77RXF3gmNurRmOtgn+GOgaeIXyzBVpXkP2VsEJTGus509pfjGvKRpDWP
	 YznDFQXJLgduTb8TRRSLUGIDJTztn7QNbz2sz+mim4RMTIV1acho4qRpQrZnDGPPx2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797661793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=0ZWLZ8utAR6NuWMqFz9UTiB5JGyX9SrttLn6hZwK8kY=;
	b=Vus8tpPDTVW9bWNFvh0svUPhE3y7Km35YOm5lPBTYRKyrHdEXPU8j9n5v2UAETKT7qr/
	 daj2f2rMHu8cCcceghx7lmML2kS0OMPTgMzXb8N7hjmUS5hT2U0ApBeaKyQKp5CFps8az
	 k+ah0knSXwENV1h0pxSpZszcTPYgkOvbvXjPEe4JR9PZ+BYQadrOsCehkvgKBy36DgeTc
	 2IIghXUMfhogCgsvm8zOdvFUijVtwgAF2/BfMAFkBEgfAGf3VfISa+lFbosPvMLMK/gUc
	 4rkJQtjOc3oVrG3iBDE6Mj03BJlqgAQhWg5C480/HV/Ndlhju9MPMkOKRFZCW0Xan1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hyrVkbEU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C409C606A680
	for <regressions@lists.linux.dev>; Sat, 19 Dec 2026 06:29:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C409C606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hyrVkbEU
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-68093fbb824so2088760d50.3
        for <regressions@lists.linux.dev>; Fri, 18 Dec 2026 22:29:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797661792; cv=none;
        d=google.com; s=arc-20260327;
        b=Cq2JPVXdLjFbvSrZQmgeraTKg2NUGJ/uWOuMV/WqdJyl5WvckpKXi/cB2HiNHaQpMv
         Ey/DSpWuFjcXR4y/cHhOJJgIkFtb5H1JYjGwyESvwazytIACk2y2lPAhTr2hawBnXCXa
         GlmnrOGl90Fhe5ExMjS+oEHx+iN/M0pqgoUviTohXeFKtt7hLDx4AKAzdLkzshGkJJs4
         k02Veu8UA6qdTOQIRB1G2sewJxkjbwKV/cqoVwbP8Fz1XgjjHbYYGqVyjKeezlphY3re
         CLOIz2UurdY3CxqN2/H4Ge++KCnm4MoakzTY6gf0V2oFCR4r8BtFVUJULzI0A0eidBHM
         xfZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=0ZWLZ8utAR6NuWMqFz9UTiB5JGyX9SrttLn6hZwK8kY=;
        fh=aRCvp2c7XhhO9SNzys8vC/4yKo48TQeMI16JXC28r20=;
        b=gkfDKrbXIJJxBMcoC7xcfdj5Sx3Hz7cHUOLJnYjJukSj8YQBnYeWzRP+YTGxLXKaRi
         tXHL0iKUxuM7928MvbX7nUUSvENPXC3BRihoJbVejkYcER5c+BsZAWH99tsNKaEG0FJj
         xrXC2AsoYUVi3GB8CKMQSVouxxoSs65kOJIvf0FesQ6cNyqn0ppGAvj3TnxNjPS5XYAV
         tnty13FSIo4YPTrLW+vHkd2X4hYW3p7kwqsmr6GiI7q8HVTINNxbIHuJpvr4OG0bIdZ1
         q3k2MMh7yJYJuVwksLPfeAugVq3gQDXh+2y+ZPJ9y8CI0Q7LYkjOiuEDRqArK/sHsMu8
         spug==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797661792; x=1798266592; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0ZWLZ8utAR6NuWMqFz9UTiB5JGyX9SrttLn6hZwK8kY=;
        b=hyrVkbEUQCS6XnhvwyfqSu78CSEQ32GnBQ2KL4OHu9RdA8K4K6ejT7gATMwotAjeD1
         fUhIfJOgQZ54lgHG7KI7VQR6CSNOBN1PwlYWip/5eRi51t4qng9WwDUmKyC/90Nj3EqH
         A0VaDqCvCJ0t/6/hZRLcubCcUC0WRcyjaVduDqhJVFS9H/RCm0vD86T13VDL2aBGklsJ
         +iEkKREZzLli/ysORcVfWJKtChFIqB3JJgELht9dlvjvve2wThaBTFfsm6VT/2wv0omp
         5Hjkcfe44YhyIzer2crtb8v/wlzS43LyC69dqxbUhddq7WbzXNGhkLo9bTe9CviA4Xgk
         5zlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797661792; x=1798266592;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0ZWLZ8utAR6NuWMqFz9UTiB5JGyX9SrttLn6hZwK8kY=;
        b=nT4suyiULaZ8+Ug8habkRtgB+tw23VvvFehUezkVRre1ebzFupMxP7sN6P9DDVg8rf
         O6GwAAgwarlVXaP2rNynkWPi7gvsWGKQHsCOFYkloYysicWK+OnNqJhF2qr5nJSIaY1m
         sC9pVuYFLY36dlAUzw79AMpTndkRz0loKLqA5q5ajHH6hlgRMuWWWBs+bLWvuCKSarCP
         Ln06aXuANDXvLdrz4LeaJSV/T00QN1F5pxaxxOo1IEz/xjTxfynvA5RdbJcjTGUF6Jko
         RbK8H0LPlBfMjyfjlclgNhJWROa0ZuwJANWDfymaLVrb1DY0Xc+1274HpHFACkXJMvSA
         kNkw==
X-Forwarded-Encrypted: i=1; AL+hErE4y8L/olmJANEeIjjUGkcfXZ8tS2smJTWvnuACoCsuCwUmJxY3Uze55FlOCbzvZ5trVFLoSPVHmpkBLA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEFhT5mkG2j9vOA/ryuvSwVmYQju3eX384diVt+qGvmevYefvZZ
	uz3/QLhptOBsZuXvLE0ycCM7tA/+68qOcqRvMgxPqo6MsRMcBEMTHukkggv5ZgbkMoJXHvIEHGd
	XTpIeYH3JpOAyEjjKZphh511V5yyhqwQ=
X-Gm-Gg: AZFdTZdvDfi8sydq3vgbMtxg3H9gR31/kG7eUS6ggJPnpTu1F3iiqtNdejhKpb4ipZZ
	FRnEB2LxsWBQ4IRdl2mRM+VnMmAuTIWint6yMmQa4tTw75tKP1ITEFUhPeSHn5apmz8Fi2w3rsm
	HGMXJDKlwLFGtvMA5/TK+uX+E5RM2V4vzrAPtvAsh0fqxc6pDW93lMrEdlxVlcChyRJTZ/ykDQT
	nm0tsvKncdFptyHktTTLjI4FQxvKIdEkmFLCNigxN9x3XUnsPGRMbWR74o/94mbzdDu8GMc3SwP
	tBF+ABJzUCB4cFVLVV/5wSSsYt4AwkUW6t5FKLiM43TsYId9n/2TXYwwyJ2wfcXcb0Tv9pneCvv
	4RkvnJiFRHh+z9tTNlEcINWoojGebw/3QsPkw0+yok/zynvyPdqG8Gyhb
X-Received: by 2002:a05:690e:13cd:b0:67d:d80e:bd7 with SMTP id
 956f58d0204a3-681d9f96e41mr203461d50.95.1797661791798; Fri, 18 Dec 2026
 22:29:51 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261219023133.45-1-ndokutovich@gmail.com>
In-Reply-To: <20261219023133.45-1-ndokutovich@gmail.com>
From: Roman Rus <rus.roman@gmail.com>
Date: Sat, 19 Dec 2026 01:29:40 -0500
X-Gm-Features: Aa3M54rvEw5o0ujrnw5sbuxMguRBgsbGzFBAZkGuhATPBqNCRW5eB2WLCXrIRfg
Message-ID: <CABJonzb9P2sQ9gOPLV-A=bonpd2D+d1kRqNyh_9uR1J647DH1Q@mail.gmail.com>
Subject: Re: [PATCH] netfs: Retry atomic copy after source pages are reclaimed
To: Nikolai Dokutovich <ndokutovich@gmail.com>
Cc: David Howells <dhowells@redhat.com>, Paulo Alcantara <pc@manguebit.org>, netfs@lists.linux.dev, 
	linux-fsdevel@vger.kernel.org, linux-cifs@vger.kernel.org, 
	regressions@lists.linux.dev, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Nikolai,

Sorry, not a kernel dev here :)
Tried to run some repeat tests on my proxmox using the same
`7.4.0-rc5-cifslab` kernel, with and without your patch:

| Result | Unpatched | Patched |
| --- | --- | --- |
| Data written | 4.28 GiB | 4.30 GiB |
| `EFAULT` | Yes | **No** |
| Retry branch triggered | N/A | **36 times** |
| OOM killed | No | Yes |
| Full 10 GiB copy | Failed | Incomplete |

Will try to get more details, but Codex is refusing to do anything,
considers it cyberthreat

On Fri, 18 Dec 2026 at 21:31, Nikolai Dokutovich <ndokutovich@gmail.com> wrote:
>
> netfs_perform_write() faults in the source iov before grabbing the
> destination folio, then copies with copy_folio_from_iter_atomic().  The
> faulted-in pages are not pinned and can be reclaimed again between the
> fault-in and the atomic copy, for example while waiting for the folio or
> under memory pressure.  If that happens, the atomic copy can return zero
> and netfs_perform_write() returns -EFAULT when no bytes were written in
> the syscall, even though the source buffer is valid; retrying the write
> with the same buffer succeeds.
>
> This was reported for CIFS buffered writes under memory-cgroup pressure,
> where the write fails with -EFAULT after several GiB while the mapped
> source buffer remains readable afterwards.  The bug was introduced when
> netfs_perform_write() was added in v6.8 (c38f4e96e605); 9p has used this
> path since then, while CIFS only began routing buffered writes through it
> in v6.10 (3ee1a1fc3981, "cifs: Cut over to using netfslib"), which is when
> the regression appeared.  On the unpatched kernel the same race can also
> end the syscall as a short write.  The failure is reproducible on 9p with
> concurrent reclaim of the source pages: write() returns -EFAULT and a
> retry of the same buffer succeeds, so the same mechanism can explain the
> reported CIFS regression.
>
> Mirror generic_perform_write(): on a zero-byte atomic copy, unlock and
> drop the folio, reduce the chunk size if allowed, fault the source pages
> back in on the next iteration and retry the loop.  Only return -EFAULT
> if the source pages cannot be faulted in.
>
> At the minimum chunk size, retries continue until the source pages stay
> resident or the task is interrupted.  Each retry passes through
> balance_dirty_pages_ratelimited_flags(); when that does not return an
> error, cond_resched() allows the task to reschedule.  Signals are checked
> after acquiring the folio.  A genuinely unreadable source still returns
> -EFAULT at the loop-top prefault when no bytes were written, and partial
> progress is returned as a short write.  On the same base kernel with this
> patch applied, the 9p reproducer completes 2048 MiB without -EFAULT, with
> the invalid-buffer, resident-buffer, fsync and readback controls passing.
>
> Reported-by: Roman Rus <rus.roman@gmail.com>
> Closes: https://lore.kernel.org/regressions/CABJonzZYerAPD02qvdDUh+RJBYeL7ps9M6p+cBRcC_F671auYw@mail.gmail.com/
> Fixes: c38f4e96e605 ("netfs: Provide func to copy data to pagecache for buffered write")
> Cc: stable@vger.kernel.org
> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
> ---
>
> Roman, could you please test this patch against your original CIFS
> reproducer? I reproduced the same failure mode on 9p, but have not yet
> confirmed the fix with your CIFS workload.
>
>  fs/netfs/buffered_write.c | 16 ++++++++++++++--
>  1 file changed, 14 insertions(+), 2 deletions(-)
>
> diff --git a/fs/netfs/buffered_write.c b/fs/netfs/buffered_write.c
> index 42ca521fcad3..cab03444b9d5 100644
> --- a/fs/netfs/buffered_write.c
> +++ b/fs/netfs/buffered_write.c
> @@ -368,6 +368,20 @@ ssize_t netfs_perform_write(struct kiocb *iocb, struct iov_iter *iter,
>                         break;
>
>                 cond_resched();
> +               continue;
> +
> +copy_failed:
> +               /*
> +                * The source pages can be reclaimed after the fault-in above,
> +                * e.g. under memory pressure, in which case the atomic copy
> +                * above can return zero.  Drop the folio, fault the source back
> +                * in on the next iteration and retry instead of returning
> +                * -EFAULT.
> +                */
> +               folio_unlock(folio);
> +               if (max_chunk > PAGE_SIZE)
> +                       max_chunk /= 2;
> +               goto retry;
>         } while (iov_iter_count(iter));
>
>  out:
> @@ -384,8 +398,6 @@ ssize_t netfs_perform_write(struct kiocb *iocb, struct iov_iter *iter,
>         _leave(" = %zd [%zd]", written, ret);
>         return written ? written : ret;
>
> -copy_failed:
> -       ret = -EFAULT;
>  error_folio_unlock:
>         folio_unlock(folio);
>         folio_put(folio);
> --
> 2.43.0
>
