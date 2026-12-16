Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797397254;
	b=U6Q8Z/GcgUwYRVRIN/DKuL/43u4eNhmA6zz+sbKWaaAnZYQn+9DVQGGpmeu05kJo5bDx
	 r+AmSkbT6vksDnbuov3oiqafnhJB3XxUBjz656oL/zltrVz5NExvu7EkK74CjwNLweHO1
	 Qck+PpxFjuylQ2ro5zcawvi3hYJZzNsl1cmTRgJ/e3R0hpJYlZhPTP9rlsxGsE47rU19X
	 fH0/wvXuu7OTb8Rc+3DqrHNiA3w5hMm2ow/xvTi810/UoyZY2fEvyrNJP0q8kNnc+BOs8
	 m4Fx/VKqXbuz2ug86/US2ye17KMOYcNyJAo0XdXUzB5Gib8bLflRZvDzs9FvJTeBK3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797397254;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=k4HZjRyodAGEJHw+SVCysK0H/u3N9CeYy2o2o+N64JE=;
	b=0IWG8IR0aKk4dC9MF+gAg8YQD83OayLufDp8192dzLNb57ogJep1K4X+1UAhMl5SGSQ4
	 vm0jYNaPK1h6ISE2mwd4yXSnGUCUN/bCSEzF9+wrsCcWUMH7RNI7i4tWPe1UMMTB6a9Ad
	 QglzzOdvMzQYs2GmJnsxLo/293yMyp1JzshHCLM+5oELrt8t4FD71dlkUFZ9WiT6/BmR7
	 YljVBC17ynqlfHZHwccMNXE2dVaZofCCWk6STfzOJINIixyOfiJFbAfepzc0f+83l5VTP
	 czMjMoneJ3ufWZUbuWG4AGn9LlPrB/St2a00NeUNsz9uAFyyppTF9rVKFyQ78WPL6fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z8KxdiRg;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E18F9606A31F
	for <regressions@lists.linux.dev>; Wed, 16 Dec 2026 05:00:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E18F9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z8KxdiRg
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-843b6f8e2c7so1085764a34.1
        for <regressions@lists.linux.dev>; Tue, 15 Dec 2026 21:00:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797397253; x=1798002053; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=k4HZjRyodAGEJHw+SVCysK0H/u3N9CeYy2o2o+N64JE=;
        b=z8KxdiRgEXwC1nZBMz+ngzpccPdkWIpXvJU/Z/mOls9ruD3hAeGBEMnkMyzKwwbzSl
         h7Z/hNo4PbZLJ2Z1jUnV502cN751PrZrAFt23s8MBsLw8Jsm+ko0VM0Vfds43m7wtmIE
         mbSabArdzE82z1GKdqZymAjD0k2lAQ0Kuu10b2JMVbS+6iUHfCpmKZ4r7vnvMcSXjzxh
         oxF+zFlDVJUQmpFezjqsO6LFWd3qUCqcgszU1jbWb4Y/oPKOzQ1l9/Opb170dHVlR0cu
         JrkoeC71iQwDSnIlqUvImr+0JlkIh4U9IV/LXyq48hT/zaxKLQYaT9RwGTfBWRAbuACY
         sylA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797397253; x=1798002053;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=k4HZjRyodAGEJHw+SVCysK0H/u3N9CeYy2o2o+N64JE=;
        b=eWp+xIi/3lXsvJm+IR3QKtMk5IukRG06x+NW/Oq8mBrmQnIWMOIn4KhkyPXxXnW7SN
         F7eVw/fXjOgrNE0DJsg33lTRnKvAvWCq7AcInctKS+wjpUFw2YzJf3xp1unpdlAmKywc
         Lbr1kkkI390aCmMCKiv9KFG0VqnBoBCnJ0oL4IffPb/XWpam07bVYf5S25XGgcevl9Mv
         UFpA2btv607lOH5il4bJLCrw/TV7SqpFQQIaRNhhXl0XhH1Y67MyaNCJi010o6Xt+007
         k8LQJdv0yVY7JJ+pOkdt+ncMFn4fCu4cXZXLTAqrDWfj8D7Po4PXVM3f9jCrI4gzcWlW
         eFVw==
X-Forwarded-Encrypted: i=1; AL+hErF7o7WohW8Niax0ezxr2Qek4Op7lw/vtt68jFb6LNO9mASdRzBwCKg1WJbA2XG+cC3yuTMjhBFmfSp1mA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFFWOcnlWpPZcU7e76EJJKwO0moJt5Yy4/DijqvDjtjfE1GaPMP
	/ObGlUrI8v0J1gCt9iAZpjEEeu6uN9Fknvrz03Kaz2Ld4JU8ayxNKw86
X-Gm-Gg: AZFdTZfA3ZzDN1Uzsku0iVuf4qj6KnU1j6gUSAVHFizYy71KhyxwiQ7pJAD59UkgYgc
	rbbZ+lQ1Xj57TOT/XP3cnDGMovdiezYSgHXKj7uvUF0cYFhSQY8ZtM5nNEiEdkVKNMXMMQtFwF0
	DiEmgAFSyYWR7CxW4Bl/CCC6u+FRMm7Cj3eVUiDZbPUzX4d5ME3pWfw3B1OtdxZKA+kUFggaX6p
	bAdnNM+dO77z2xPkMUAFl8VddnvaTWNqhr1KhWkd4fq/RCUUMIYovUsFRXivK1MeiVfG2W0Lv7F
	/VW44uvPsp0OoO+kpMaBeAqzog2V33S0KoRJPGb10PIzt1gZRKcalzvy+6nxt9M0qtNmZfB1kK8
	BhnpEyOWnOzhyUUA08a5/RUgIu7RUbrtcjR1Ehmnz0x3woLSCvQwWFhDdV1vv3+k2SparTEQjwl
	cCZOYOelDAq+LSAC/fbx3wAL/8gfZTLdsVVdQUjwzgGusacfzHdRK5IInlo/8ba6P5OFnIFe5nw
	RUBlA6LyLGM+0G74JeZXqH3X7AA/844rxDkayn1pK0hu1/Hc8DsQkfJ1Fy1wLJiQQL07bRj/uZu
	bgm+NWzZi/fGtlB2rvnWz/QkY5yG9T7i739AON9yF6FoH7xG8ac7QqIe9/AVsp2rffb1SJ0PplZ
	q2q1/sWwN7La5Pj9OiUK0VDO+UXLqmTw/ABlt2ZF6oUg7X4/Eb6cE7Cz1hYPOatYHac94i/feDs
	eqDS95lLARDOxMEHFSQ4TrpvEQWttBmYuVFHDm
X-Received: by 2002:a05:6830:3483:b0:866:146c:ff85 with SMTP id 46e09a7af769-8661cf85450mr801942a34.25.1797397252831;
        Tue, 15 Dec 2026 21:00:52 -0800 (PST)
Received: from fedora-laptop ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e0fadsm4405286a34.22.2026.12.15.21.00.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:00:52 -0800 (PST)
Date: Wed, 16 Dec 2026 06:00:45 +0100
From: Ming Lei <tom.leiming@gmail.com>
To: =?iso-8859-1?Q?Fr=E9d=E9ric?= Nass <frederic.nass@clyso.com>
Cc: Jens Axboe <axboe@kernel.dk>, "Darrick J. Wong" <djwong@kernel.org>,
	linux-block@vger.kernel.org, regressions@lists.linux.dev,
	stable@vger.kernel.org, Christoph Hellwig <hch@lst.de>,
	Luis Chamberlain <mcgrof@kernel.org>,
	Tal Zussman <tz2294@columbia.edu>,
	Ilya Dryomov <idryomov@gmail.com>, ceph-devel@vger.kernel.org,
	=?iso-8859-1?Q?Th=E9ophile?= Bastian <contact@tobast.fr>
Subject: Re: [REGRESSION] block: lseek()+read() on one block device is
 serialized across processes since c0e473a0d226
Message-ID: <ayIa_Vy0kAsRujRX@fedora-laptop>
References: <CAFgQXt9Z6DJ6mrkhDwbeu3Qaj7F2e2oDOre8cecNbDGjeBCmmQ@mail.gmail.com>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAFgQXt9Z6DJ6mrkhDwbeu3Qaj7F2e2oDOre8cecNbDGjeBCmmQ@mail.gmail.com>

Hi Frédéric,

On Tue, Dec 15, 2026 at 11:40:08AM +0100, Frédéric Nass wrote:
> The lock looks like a leftover from the time block_llseek() open coded
> the f_pos update under i_mutex (before v3.11).

Yes, 5d48f3a2de56 ("block_dev: switch to fixed_size_llseek()") kept the
mutex when it removed the open coded update. I can reproduce the
regression on v7.4-rc6, and your diff fixes it.

The lock is not needed:

- the bdev inode size is written under bd_size_lock, and
  blkdev_read_iter() already reads it without i_rwsem
- generic_file_llseek_size() takes f_lock for SEEK_CUR, because bdev
  files have no FMODE_ATOMIC_POS
- llseek touches nothing that set_blocksize() changes

generic_file_llseek(), ext4, xfs and btrfs take no inode lock for
SEEK_SET/SEEK_CUR/SEEK_END either, and neither do the other
fixed_size_llseek() callers.

Please send it as a formal patch, following
Documentation/process/submitting-patches.rst:

- use git send-email or b4: the diff in this mail has its tabs replaced
  by spaces and does not apply
- add your Signed-off-by, Fixes: c0e473a0d226, Cc: stable, and
  Reported-by: for Théophile
- Cc Darrick and Christoph

With that:

Reviewed-by: Ming Lei <tom.leiming@gmail.com>

Thanks,
Ming

