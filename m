Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602421;
	b=Cw1+Y1FFC6hGQK5sNQ0VQi4063a4ME/Ak7HP4sSiqx5qdySCRQqWP6MporgUxZM+CuZs
	 skn1RQhzTh8p5G92xd8bEDepsZIPWIODunYZVb8wkaW2JqE33KFHZsGJO72Hb2Tmdupo8
	 Kc5npCv78W5Cjo6r4URdjJB+FUN5vL00UpsI9PyXowIpsro6yLWGCcEQzpj3LfxrImtJF
	 ttGMlLIwm0gNrqB7JO863v0upMvzzSBFdOhujP7ClfSBHujlsQpYtFrJX73ShctlcFGAb
	 OT8qvkhe0QZIhA6XTlZpWiQIC5UliWpFw96tagVJg+joyBkoSwwauoVcjvrNtPYmp3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602421;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:Subject:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=HOpjtId/AuxdEiql6ulREaRQV1iyxHsuFmqYZhMOS8s=;
	b=UEpAqUPQj5kBvsI2GOAqbooym7oT3WuFNWR9wHVzcMlqkOT4D40UWEuwLzejpMg/tY6R
	 b3RzJKGuiNV5IvAClIdyyBQ7M+oi72A+bdVMZPNsjMkUXIoVsFNxM+PTbfAimLJzO5Z/7
	 i2EKEkfVSMKqnGVyZykPzt4tbF2o0cRj6ePyuywJYtxyiHkViSMlZKJmDmSey5+sRDcIm
	 b3mXPvmfFBJ5oSdOs9UYpfY89xjzJY+gyIL7WuAUcckoGxxWStf5J8T541nsf/vaV1rmm
	 vvgIbcKvDy2qor8KZ42f5zRlU8XU98t+5eigCQ/LJdI0zSgVJJAUYNckcVhnZ+6Psiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=LTzllJ2s;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FFB1606A33D
	for <regressions@lists.linux.dev>; Fri, 18 Dec 2026 14:00:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FFB1606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=LTzllJ2s
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3869f03af6aso821479eec.1
        for <regressions@lists.linux.dev>; Fri, 18 Dec 2026 06:00:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797602420; x=1798207220; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HOpjtId/AuxdEiql6ulREaRQV1iyxHsuFmqYZhMOS8s=;
        b=LTzllJ2skuy05wXQ8RkSG7rQcUrpqEy1ZHdBkd5fVEgrZbe4aqYWXBP1803LcpviaW
         NjOBNQh8yZQUfO6UX1AW4hm2Qr2E+dCSvDAk83fyy3TfprWOHvfJzusT7VKCalY4FLS0
         qZN3CKu5kDNi37osZ6P6kXqt6Sf/RHM4vsmsa3C+qsYkqcJvzWEav6frItU+/61lT6ui
         RCOww5dD/CY0jO1pBgm5EWockEAsqJyzC9FdO5hl6LqjOUrSxVDz3wv79RZ+fwaVxJ/+
         h3gbCPprovslewnl1M5EjH3IQ1tytsEN4wCtG30y67pehBJHf6vHGYwagYNJZP8ejBX/
         CtRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602420; x=1798207220;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HOpjtId/AuxdEiql6ulREaRQV1iyxHsuFmqYZhMOS8s=;
        b=d/5dGNiDIwf0jY4rr7QZ9qnPkh5D5qaywOHjaV7vsUw29GM7D6nHy+Xb+gmaSj7M+R
         8WlAzGFkUQBxRE2KIqxWtG0ReuPaFvSSWWPmb4CQqrfAlNnX7/IOYE7+wKR3udz8peKd
         dIYkFIbjcV38PPMGVbv301wC6I9pdIG72cUu8U7RDlsjnRB0gtxz277lC+zvKwPrX/S7
         s65Cp/DXQmuTf2nJ8Mst/TgxyvyDPq3gIykpTtyGiJAG4QLS3cur1u/z+DDYE1zz4f7V
         UnpPdxeZzR2sBhAFIceCf7VMwYDCSWqMFRkKjkNAQEUePt8Bb5Ff9HYyTKmIJmD2Ciw3
         OD/g==
X-Forwarded-Encrypted: i=1; AL+hErG7LfxTwcwbwsvT6mxIsxZJqvc+6v8Jt46xrl/PP2awFrwXL5TMFTZUgLJ7VO9pwj3Lthm5x08xoGE4tw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFslYsRg0YUyd6W/sSsGu3FlpE9SO5zB26emscZCIvFL0mwMHJ+
	4pGmNcemBC51cTmvTlm66ubR3OfcZCoI98T0C9ztDab6oBeZE/G7VnWZp4sJ8iW3vYMUs0neVwd
	BCy0h7xo=
X-Gm-Gg: AZFdTZcl2BLrqKRh+NulFOB8QEjHHmCnvukrgLexqqSoFhEXsfjBXm9vUMhEJfPAV0t
	9rVj1KFmYE1vHjZIdC95b6Govd5RwZe6UJB0S3xnuEdB3pkITxKr6QCz6Vt+S3+OEBp9QgL4bJa
	tuUEyfH3h3CV7L313KUtD9r2b3IXb+mGuCiPrZjzV7IG80JGBt0dxuO8vMXO6Mit7tmO4N6a1mC
	Zikwr7OpM/RiOurOQHtYoz1rqbtvb57RpkU8DFbaI/Acup2Lytr2ZC40Ltfph36/gFUif+DUzvE
	0Jr2YNfGocKKla880P8jDFUDsr7nQqQn3uGf+EXlXklsN+g6nKXl5BKwvNaSFXWPkMrnb3vpiES
	kwVdtwqQsbkCrtyK9q198YHONSqdoDRUVdGW/4oV9bZaeVVjiNE/gKEQ9CylF2pla7HsEMt80sB
	h4N8doK4vyJxIe9QEn6ecQd6SZ1+dH6/a2xKtjk2BU339568K7vgHtBaKnjumVYW7j/9lkUcqHK
	oVl2WW8OhYy9QNi6gxGoY0WWgi/udB6YJ6mY7iY7mjksw86ppEB5KxrA4aR7sVdI8Tn2EVneAz1
	q9WhSyArW1GebS8S4yah9d4mbU6xDK1fJE5uL9L1pjZH/NAoxTTTdIeSJut+5fck3g8BWHjIW1Y
	4byGHoaavvl63EksLjg7CTyaL5OC1tDVnV7F2T0pRnyR4m2vV79TM6JPSMyigN/Ze+z9sJhY=
X-Received: by 2002:a05:7300:1485:b0:38a:2582:f241 with SMTP id 5a478bee46e88-38a658dff0emr10036874eec.8.1797602420234;
        Fri, 18 Dec 2026 06:00:20 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a414b0710sm28610306eec.0.2026.12.18.06.00.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 06:00:19 -0800 (PST)
Message-ID: <6e9428cf-632c-4546-ad13-d2c4f2ce3ae5@kernel.dk>
Date: Fri, 18 Dec 2026 07:00:18 -0700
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
To: frederic.nass@clyso.com
Cc: linux-block@vger.kernel.org, tom.leiming@gmail.com, djwong@kernel.org,
 hch@lst.de, mcgrof@kernel.org, tz2294@columbia.edu, luckilystar08@gmail.com,
 contact@tobast.fr, idryomov@gmail.com, ceph-devel@vger.kernel.org,
 regressions@lists.linux.dev, stable@vger.kernel.org
References: <20261218080359.19123-1-frederic.nass@clyso.com>
Subject: Re: [PATCH] block: don't take i_rwsem in blkdev_llseek()
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261218080359.19123-1-frederic.nass@clyso.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

What follows below is an LLM review of the patch.

> blkdev_llseek() does not need the lock.  It only passes the device size
> to fixed_size_llseek().  i_size_read() is safe without i_rwsem, and the
> size of a block device is updated under bd_size_lock rather than
> i_rwsem, so the lock never made the size stable in the first place.
> The file position is handled by generic_file_llseek_size(), which takes
> f_lock for SEEK_CUR where needed.

The last sentence doesn't hold for block devices on current kernels.
Since da06e3c51794 ("fs: don't needlessly acquire f_lock", v6.15),
generic_file_llseek_size() only takes f_lock when
file_seek_cur_needs_f_lock() says so:

	bool file_seek_cur_needs_f_lock(struct file *file)
	{
		if (!(file->f_mode & FMODE_ATOMIC_POS) &&
		    !file->f_op->iterate_shared)
			return false;
		...
		return true;
	}

A block device file has neither FMODE_ATOMIC_POS (do_dentry_open() sets
it for regular files and directories only) nor ->iterate_shared, so
SEEK_CUR does

	return vfs_setpos(file, file->f_pos + offset, maxsize);

with no lock at all, and fdget_pos() doesn't take f_pos_lock for it
either.  Until now i_rwsem was the only thing that made concurrent
lseek(fd, n, SEEK_CUR) calls on a shared file description atomic
against each other for a block device.

> -	inode_lock(bd_inode);
> -	retval = fixed_size_llseek(file, offset, whence, i_size_read(bd_inode));
> -	inode_unlock(bd_inode);
> -	return retval;
> +	return fixed_size_llseek(file, offset, whence, i_size_read(bd_inode));

So with this applied, relative seeks from threads sharing one fd can
lose updates.  8 threads each doing 1,000,000 lseek(fd, 1, SEEK_CUR)
on one fd of a null_blk device, starting from offset 0, three runs
each:

	before: final offset 8000000, 8000000, 8000000
	after:  final offset 7981144, 7995894, 7989816

This is the same as what every other non-regular file using
generic_file_llseek_size() gets since v6.15, and read()/write() on a
shared block device fd never updated f_pos under a lock either, so it
may well be acceptable.  But it is a change in behaviour and not what
the commit message says.  Can the commit message say what actually
happens, and that the SEEK_CUR serialization goes away?  Trees without
da06e3c51794 (6.1.y, 6.6.y, 6.12.y) still take f_lock unconditionally
there, so the sentence is right for those and they keep the old
behaviour.

If the serialization should be kept, taking file->f_lock around the
SEEK_CUR update in blkdev_llseek() would do it without waiting for
I/O.

The rest looks right to me: i_size_read() doesn't need i_rwsem, the
bdev size is written under bd_size_lock, and nothing llseek touches is
changed by set_blocksize().  The Fixes: tag is correct.


-- 
Jens Axboe

