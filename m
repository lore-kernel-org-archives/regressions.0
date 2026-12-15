Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797363398;
	b=20VVfeN0Y2LDADmAWiEHF+IYP0K11vTSXjl4RC2hS4TQg9MRVw/V8MyovqtCfEor+HlT
	 fiJSWoRq6y0lrYDzLs183Yr/b+G2/Jn2mN169EwTE/N+d5xjqHZumIh0QxM+4W95K2oZ+
	 lJ+2ruVkXukxJ89C9tsauejGnjDfGr7/bZ6JHpL9MDjRf4sypNSCWptxxEqGAxcji0/4A
	 OyszNHNroWerKCEKOnQoaAB55QG6msuTlI9dKRDnS8YxuPeypzvXLnWSExx1756Mp6JRI
	 KNrV03cdoQpM4YLA8IGnHB+dCAyoZN63/0zB0ddWV9cJ1Lt1nJeDQXvk57T0XktSHbg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1CInlw7FFCOEqTxDw6NBTOnlH1x/U+8x0CjAEjpyUqU=;
	b=NetMEJ4C+fsrZIm3UCZiUunAjVxjvVhkQNXAtPXV8CRyCn87ZENxjlzlD+vchFM3Rz31
	 q+dzAxJZP6zExOtFQvpJb9w4xq8MvUrRaC7Zqkpe1m3xkWIguHlUOkaUKQZG37vlMd8uA
	 wQKKp75eIFSJd/U3DDoBMdI59//m2fdSl44xcB7+pQQfaoqiev4pTqLB3he5EUMrYh/Ip
	 CbGGtKzPN3txCsD17rdB9JS+GubLkziQOsF1Z6zp52n9gFWSr6X7cgde33+Dv+r/GAAa9
	 WqoWwM0fay2QTSmAiU5hPzxURjiLd/DcAaSMxTT71dIQvTXWJ1sFb3WJwLCWrCHa1eQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gyy3LnL5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 215D3606A321
	for <regressions@lists.linux.dev>; Tue, 15 Dec 2026 19:36:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 215D3606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gyy3LnL5
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so819765f8f.3
        for <regressions@lists.linux.dev>; Tue, 15 Dec 2026 11:36:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797363396; cv=none;
        d=google.com; s=arc-20260327;
        b=a84wG8sDJlohwlOx3bk1cKnMmY6mRmSO+viXlWO9la1VZZcVjcclGLF/8vhIQhYKeh
         GyDyBFNeDBkNIyX0A60gcci9sviMvB4Q8A9WbqU02Y6SgGFd+u8iFKG1ebipN2BZCmHg
         Z20j9P3cdAVfPGAfq4EOy7suCqoTqrOjrw+bmYqeZ9/EHKT8r4hQ2x/XhiU4WUfBSvNW
         vuBMELo7TuWHkvj3OjZ+a+3/7zkS048UUkCwSr8iwwnvklist2H6/6AVtjXLB/PO3R9p
         nnrE2vgtXRP3o3U1XRZWdGIcTBRHEoDctt2A40+Y8jO4ZJ23hyJYOArM3ncNQkHSel3+
         d6Dg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1CInlw7FFCOEqTxDw6NBTOnlH1x/U+8x0CjAEjpyUqU=;
        fh=+sUGkGdWsgzraNuXV0q+nrnsXfwpkZHlp91oJ/YM9Es=;
        b=ItP/3s5shxBddhteis2oY/cssO/Wqb2g6wfDN4flgliztca3Kp4CGg4VrfNlXWMk/B
         7eG6GPJZ5nEdVrdA81i3uKQEp9OnC36NQiqUeehNY5/eh4Aszj1RKu1gUo4TUEF9v/tG
         WWfqhEmOdrlewJS0mnPcYCeAyHGhLi9RyeP6Z48A2m83NRDeZ2uvC96IfkClNz9Fyz6s
         Vq2YSsFSQHAK2Byu7NBzcQzhsezXQRJhcMLm+uPZ6KhmP1kQMdPsTN02fiAU5/Fz0Jdn
         sROnqCCjPxWMoG5J4don7gXP8K2eItLh0e3rGaHRl5AvI+Cz4Z3/w2GDouqmlBxDr+LD
         8DlQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797363396; x=1797968196; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1CInlw7FFCOEqTxDw6NBTOnlH1x/U+8x0CjAEjpyUqU=;
        b=Gyy3LnL5sDdcmFGvHicNDkWhGvuVJYKMi2a+7WzHKADGzLT3M3zQLcZy/dHdHsmdoI
         XVtHozfsTAUb1i4catKob//37gVbOfdbwPqIgHUl5QfHbd6SvA+HmAWTJ/WQmx3kJ+tm
         cVLd5QrA6TvMCsTNTjSjafAYiww1npI63W/xZOosrVgIlI3HA+b6KLUF39nd5fumpBWo
         mXfDPQw2mZyQ2/CcMkMFVxkoC8lwKHK22mnjep8NgoBw0CendVBG/WiCDrbRXWZJug+p
         0UvjgtT8bkFdQo4IXw6Rd8xpETSKiUALZC935aoDHpRktPCrzmYrEeHPApGTJ2/DrJTj
         JrLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363396; x=1797968196;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1CInlw7FFCOEqTxDw6NBTOnlH1x/U+8x0CjAEjpyUqU=;
        b=WaRjAjnVibZ7G/Kh7HMIMPjqTMdjEWYQnOrLjYTCu7tk3fWv8cHFVPuHOQEtz5wqqx
         3U7yh0KIOOE93U9cezCpFwoYGCPi27OqxCSLXT3Kiy1ChJrD2D/S0N45lK7v9SP8/k9l
         R+BHTxXeTsnK5Qpz9nzibw23euyxhiWQn46KbKT2WFLIFCNOpuke7eTqH2/6infydRbG
         0gQqddh2LI2z/YYc27N0Tis1oQ/YkwqTpZJ8bJZrE8rOPvCKaZKLUOD1ocm/oaCeQg5H
         9R0QSogwdCXwFBgVVT7ukdLDDoQ9vE7Tf6iwUthaLmtKdfmdi2w4Vg+SfXA8PDHHN0uB
         D6TA==
X-Forwarded-Encrypted: i=1; AL+hErEQQUNK5lgBoevb36Wuuw5UThiO7OyD0BAgfxL87NalQ2XJGYTsQPvHTjmyum154ty7h7UDf4Zwp0bFbA==@lists.linux.dev
X-Gm-Message-State: AB4q+uECW1Owk+lDxlGtRJKBfOBYyRBoN15xBt39L2VWwY0Wp5eKPwoy
	ws31HKQtStn5xjihcfC5XG7K3a0Q3mXFzrhRIx2B/mI3kHEIU4pGSfi+r/wUICskHlyHAakQntq
	jTH2YjTyPFZ8OcrTa2dO5OyHcMUZU4no=
X-Gm-Gg: AZFdTZdFTyKBTu7DxIEn03RWdq2yvabIcNqxu4sPsDMfducLpNxadGE4hJjrff2rjv8
	SCjC6d3wqAgC2zKUnsb8wGIGfmeS3tkWRxtBo6E9EOXAtsp/5h5RGCRXzn2E5JFgCSdaWmHHBp/
	G8nHu7RuSxeRpFvuYypVknJ6bRPCa3sABOMnZB+S4MF+WP93aAhexbAYkQ7XsaxtOF6pZ9+jdaY
	Z77hE/BpSfwoGHxIANFgGn8eP+4/yRBm48ZIeC8RfNUv2CDSxgMWVKeO4Uknni02ZNHTR6FzAnM
	pS02pFZ6Ge16Z0AYz5bXWOiBt2lLT8T47UnI53C0SXNKvGAgqc0/WyJ5Z+8kwbfoPzj5d/x/VpR
	awzxIAewkhm5/jVu72oHOrAM2WJhhqKUDJG8ynQ5VvPfhljisXyikf+ybO8tQCKRrrgojDUXLeQ
	eFyjhDiOw4fO7D27Nmbz62mn8BpT7hCypiH80RgFjp
X-Received: by 2002:a05:6000:2482:b0:4e9:23ed:9400 with SMTP id
 ffacd0b85a97d-4ea59f8a012mr573574f8f.6.1797363396324; Tue, 15 Dec 2026
 11:36:36 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261201100323.2958149-1-kurath0307@icloud.com> <20261201101031.2981145-1-kurath0307@icloud.com>
In-Reply-To: <20261201101031.2981145-1-kurath0307@icloud.com>
From: Joanne Koong <joannelkoong@gmail.com>
Date: Tue, 15 Dec 2026 11:36:24 -0800
X-Gm-Features: Aa3M54pSrQ_Ki1tl9-sKNkSRCgxekkP1Oho5_xZLa28kTXBI769q4tgfYKVBkic
Message-ID: <CAJnrk1YRibb0Rkyej=-2v4Cop+pp+C+mrKJZd+WTvUdzztKEAQ@mail.gmail.com>
Subject: Re: [PATCH] fuse: keep a write-back error of the data for fsync and
 close in setattr
To: "Yuxiang (Kurath) Ji" <kurath0307@icloud.com>
Cc: miklos@szeredi.hu, fuse-devel@lists.linux.dev, regressions@lists.linux.dev, 
	linux-kernel@vger.kernel.org, jlayton@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 2:10=E2=80=AFAM Yuxiang (Kurath) Ji
<kurath0307@icloud.com> wrote:
>
> Before a SETATTR that does not truncate, fuse_do_setattr() writes the
> inode out.  Since commit 0c58a97f919c ("fuse: remove tmp folio for
> writebacks and internal rb tree") the write-back of a page ends only
> when the server has answered, so that write-out returns a failure of
> the data and clears the mapping's error flag, which fuse_flush()
> checks: the call that sets times or mode reports the failure, and the
> close() after it returns 0.  A program that treats a failure to set
> times as cosmetic, such as mv across file systems, then takes its data
> for stored and removes the source.
>
> When the write-out fails and the mapping recorded a write-back error,
> leave the error on the mapping and go on with the change, so that
> fsync() and close() report it, as they did before that commit.  NFS

fsync() should already report this without the patch, since it uses
errseq (see file_check_and_advance_wb_err() in fuse_fsync()). Could
you confirm with your test?

> made the same choice for getattr in commit d19e0183a883 ("NFS: Do not
> report writeback errors in nfs_getattr()").
>
> Found with a test FUSE file system that fails write-back requests, and
> reproduced with fuse-overlayfs over a full upper directory: since 6.16
> mv across file systems warns about the times, exits 0 and removes the
> source.  Building the commit above and its parent showed the change.
> Assisted by Claude Code.
>
> Tested on v7.4-rc5 in an x86_64 KVM guest with fuse-overlayfs 1.16:
> futimens() and fchmod() return 0 and the close() after them returns
> ENOSPC; mv reports the failed close, exits 1 and keeps its source; and
> the writer's fsync() still returns ENOSPC after a duplicate's close, a
> child's close or a child's exit that follows the attribute call.
>
> Fixes: 0c58a97f919c ("fuse: remove tmp folio for writebacks and internal =
rb tree")

I think this was already possible before commit 0c58a97f919c (eg mv
writes out a large file, background writeback sends it to the server
and the server fails some of the writes, then the write-out in
futimens() consumes the err, close() returns 0 and mv removes the
source). THe commit didn't introduce the data loss but it made it much
easier to hit.

> Signed-off-by: Yuxiang (Kurath) Ji <kurath0307@icloud.com>
> ---
>  fs/fuse/dir.c | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
>
> diff --git a/fs/fuse/dir.c b/fs/fuse/dir.c
> index a04d93d5f..895cd0e0a 100644
> --- a/fs/fuse/dir.c
> +++ b/fs/fuse/dir.c
> @@ -2212,7 +2212,19 @@ int fuse_do_setattr(const struct mnt_idmap *idmap,=
 struct dentry *dentry,
>             attr->ia_valid &
>                         (ATTR_MODE | ATTR_UID | ATTR_GID | ATTR_MTIME_SET=
 |
>                          ATTR_TIMES_SET)) {
> +               errseq_t since =3D filemap_sample_wb_err(inode->i_mapping=
);
> +
>                 err =3D write_inode_now(inode, true);
> +               if (err && filemap_check_wb_err(inode->i_mapping, since))=
 {
> +                       /*
> +                        * The data failed to reach the server. That fail=
ure
> +                        * belongs to the file's data, not to this change=
 of its
> +                        * attributes: leave it on the mapping for fsync(=
) and
> +                        * close() to report, and go on with the change.
> +                        */
> +                       mapping_set_error(inode->i_mapping, err);
> +                       err =3D 0;
> +               }
>                 if (err)
>                         goto unlock;
>

Could you check the file's errseq in fuse_flush() instead, eg

           err =3D filemap_check_errors(file->f_mapping);
           if (file->f_mode & FMODE_WRITE)
                   err =3D filemap_check_wb_err(file->f_mapping,
                                              READ_ONCE(file->f_wb_err)) ?:=
 err;

that way close() reports the error no matter who consumed the AS_*
flags, which also covers the background writeback case mentioned
above.

Thanks,
Joanne
