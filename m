Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796731474;
	b=PXxb6UDOC6WAsfcd8W5rKPNu2nNiP1H5zLXUhi1vxP3brpB9VhHFBYUpOdAThbP+V72N
	 KMaHCUZUF9dCEc5tvQqgxVA/bzx3Z231jE5PAuQYlFIdoWTHHwLv+1l28PR2A4kyJGpb3
	 H/m+bZ9a09lcyJDDpo559beGDWZELb0laZKzPtPU8Shpe+wPWyFOLeigljvQYwma2nxkX
	 VP/ifpxrWkFUjG1aTTVnHpZGoBieoggxeUeHitRHiZWI9oLicGSxv4mxjEKQqgb5Y/13p
	 fmZx6WUgiYmA/5TMHda7WD8vhSU40S6YJyAXQpiv4XDJAJsdjNMa5h9WnMMFUlgOLXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731474;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=+6tsbtEiAvzJ69Kn3+PEyR8k9V+9KE8ObQMaMSpXTkU=;
	b=zjZWmXKerrGUhbQ+H4hgHIaij+5eKD6gkuGhY4COntvKUuiQLk2rZBRVm5Hdl7e6jfUw
	 99g1mgD8W/g3YJ+OQkTmJhAhrjlgprZZZoSzYQkwZl4M6LMymkEd41u78sRgnLo4P+gE4
	 YKO6UMhfAiMuBQwZE/YfzECJb2+8USJ56uKtqLnN9dnAWeoCJUv9xeCVPBeICeFWnS6hM
	 8hpYEJZVyefGUEZ9gfBWJG7Y3pQ1Sk1DAnxv/kkfdJF29q/nGok9ytdPd2qGcMw7gMq9J
	 MAlQEiBU+cgaHqlpdjy/bnKdIn3MLEOpCIRDa1QIrkCWbsETekMK677U5a7SWEDMcJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="fvta+/fq";
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0844E606A32F
	for <regressions@lists.linux.dev>; Tue,  8 Dec 2026 12:04:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0844E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fvta+/fq
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso51354985e9.1
        for <regressions@lists.linux.dev>; Tue, 08 Dec 2026 04:04:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796731472; x=1797336272; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+6tsbtEiAvzJ69Kn3+PEyR8k9V+9KE8ObQMaMSpXTkU=;
        b=fvta+/fqMh6Jdi9VhIA6yNelYKyPKSaMkeG1h4Ii8irBU4wBh+SKzlgtNV28D1Cooh
         m8Bc4wgkn26vbHRhVfErSKTA3VF6EU5INFMLh5ddJZkD6cgrO4aIRYnvN8t2fdWphQ5y
         ft6j/7abpa/hUArGAP0Y9kL7H1Mx3KpTDQ6ZtGy2GXrO+Rz/XNVNXYb3I34PGkkV81V3
         TCBH0PR6WckXQ47jGVZeC3sUmZzECr5cJnaIMmLtgYvwm2Jn9te19gJNMUXZOxcA55E+
         onr7n4O/10W3lJK1mQFR6szWFZ+9/aBQYlLEUQNA2KtXa0e44cYayDA+LbFawSUeBhDa
         CH2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796731472; x=1797336272;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+6tsbtEiAvzJ69Kn3+PEyR8k9V+9KE8ObQMaMSpXTkU=;
        b=J6MFkZFYtqjD1uMb6M3hv3rZLAkph7pO+zApH3XFrSDq/vfxJMFY7gqRY1EIuPpgYi
         cjNaGnGoNKHciPFKw3J9v+2vgXAu1Je5vESGqFzw5aikmMF1t3osiN9A/L9o9MtySMD6
         mMGKkYIwxO1IGDFkI7hO19krDIzigzuRzjckDzeAPgrVF82g97q5rL8MkoKjciRH9nLX
         YU3DlK7DYHGa7aTuWaD04O2bJlEHdMMXUPCL2yh72c5xsTPIeBEKPz3NH2hl9iQ0OCe+
         1bgswNdTBDxpvZzhn7M2MwKEfut9MjexcZ357uROVU4fgsayUcmd/8te942tj/0G9MkO
         8Slg==
X-Forwarded-Encrypted: i=1; AL+hErE7lQAgLzxSdsk/he3cI4C8HyQq6M/lfua5kSUD9DAaHjKvxauVPBUuLbUsIY3XngFW/KiY64Dfqzn1xQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z/s1qHVv+ay+IbE0irWKhWr9kHsGM6buowDzwtunANoFE02SP+W
	tGnpM+nLF6EVARS2Pq9gIx33xNl6XWk4tNwgpzGwtong7FucHQ5e7cME
X-Gm-Gg: AZFdTZf+JsKiO+ZFourFcl68PoP4vib8ktojrevJzNVwSMEMZDEYMiMYYa3qJ3ZA92H
	4Ob0rk0XlYh0L1J5ERtDG+ezjxEL2rorwTwe+MYSqBZhkQSI67bUBobqBepU6hqXN5hLN3G2UxU
	0EiWRFAlaIvIgW9GoEsbQ8iRcQl9f6WGR2mAm4yq83cPRf2i8AFXrj6gpjAsFKLRVE5A1UqAdzL
	x2lRY2dCAF5KVMPHf+Vb7my6C1tUNYOqGDO8Ruu/ZTbrw+fwMH9TvyiQ6Y8mQnlMUEvxBfwserZ
	a3iOkduGdqoIDmRETGraKjyVrpujqObMIVCbDv5vY+j1YTd1y6vpHmEIwtNd3GX141YQwvhzIUv
	y07DGBQOcuGTbOarob7gRKAmRZBs8PXk6gZXS3+C2mJ/ICrcbKjfeWaynZ351ZPGWJx6/KKXPhV
	6M2lkrtrh/C/Ffidg4KrLT0Q+vhDZXTvCRGeEbO2JK/St/PqIcIsP9PpDWjKlTnhdr/5rc+zBAZ
	z21bZgM5+yuzqW27zMQTq6J708BJ0mNrAzQk284t0t79W/h//pE6sCrEzZRxe+gp5XiXeCJn07M
	+j1KyA5YzJNHvp/KgLk3cOCm9RKnPGihIiVcSwkswXvXWzWUyVhRyqeySM3yJQ+dBCGC
X-Received: by 2002:a05:600c:630a:b0:4a2:133:45e1 with SMTP id 5b1f17b1804b1-4bbeb8b91d1mr270732485e9.24.1796731472056;
        Tue, 08 Dec 2026 04:04:32 -0800 (PST)
Received: from lima-fedora ([185.184.13.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c3b1easm75008825e9.10.2026.12.08.04.04.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:04:31 -0800 (PST)
Date: Tue, 8 Dec 2026 13:04:29 +0100
From: Mihail Mihov <mihovmihailp@gmail.com>
To: K Prateek Nayak <kprateek.nayak@amd.com>
Cc: Peter Zijlstra <peterz@infradead.org>, 
	Thorsten Leemhuis <regressions@leemhuis.info>, mingo@kernel.org, longman@redhat.com, chenridong@huaweicloud.com, 
	juri.lelli@redhat.com, vincent.guittot@linaro.org, dietmar.eggemann@arm.com, 
	rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, 
	tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, cgroups@vger.kernel.org, 
	linux-kernel@vger.kernel.org, jstultz@google.com, qyousef@layalina.io, 
	regressions@lists.linux.dev
Subject: Re: [REGRESSION] core scheduling latency with idle load
Message-ID: <axfvE38cSESrMvtc@lima-fedora>
References: <20260605105513.354837583@infradead.org>
 <20260605124052.227463677@infradead.org>
 <avt_mdiPQ5gwAisa@lima-fedora>
 <add0d6ee-c28d-4274-b8d1-58638abac47a@amd.com>
 <741c53b8-b0bf-4d5f-9cbf-3a94fd5b6abe@leemhuis.info>
 <20261207144704.GR2668564@noisy.programming.kicks-ass.net>
 <62eceff0-a653-4511-b87a-6df547c78ef5@amd.com>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <62eceff0-a653-4511-b87a-6df547c78ef5@amd.com>

Hi Prateek,

On Tue, Dec 08, 2026 at 09:34:23AM +0530, K Prateek Nayak wrote:
>  /*
>   * se_fi_update - Update the cfs_rq->zero_vruntime_fi in a CFS hierarchy if needed.
>   */
> -static void se_fi_update(const struct sched_entity *se, unsigned int fi_seq,
> -			 bool forceidle)
> +static void cfs_rq_fi_update(struct cfs_rq *cfs_rq, unsigned int fi_seq, bool forceidle)

The comment above the function still uses the old name,
se_fi_update(), and "in a CFS hierarchy". In cfs_prio_less() the comment
also mentions se_fi_update().

Thanks,
Mihail
