Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797762101;
	b=bRwbKY755G/8dztGv8hcIJvWXCrAb7W07NJROhanNpZOBZ3fi57TwTMWDn9xAT+FpH6f
	 Hyowjw8yCxnkwFA0+8f9Ja3tDY2NLY8Ka58hxVUnbq5IH7wVSD1GNM125+3Isdhc0EJEf
	 U5P5iSSp54Knb4ZILvWnRw+Jk1miPDp40SKx8MPKepemJV913S2Ek8Cd9JtiPkVA63ofI
	 OP0GT9dAomk0mMW3lfISv/WFkXpqy0i1oJDkhrwwgaJLJRXyUcPvnfoOP/8pWoLgTY61x
	 TFXD/FggfiUY/xT8/g9OTiK7aPtvN8QVQZ2fgk5YjEm6AubTbWuf3OAV0jjRixmGT/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797762101;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=mp6m9LdBQGQqsqwXPKNHZF2Pfw6CxuuXCmdwIHQTIdI=;
	b=CaTU5ZDUT3QVMIKa2h4oZU2lRqDUK7mqLtPovpIbR4TKH1d5TguWzrPD/rg+adEvhUXB
	 Nui7QasB+0AWHlsXOMibdFA7/2EtESA3p9eyeRDION1Cw3ZIssPsFswK1jerDaku0rrMQ
	 JmG2+ahAp4ukk47OdbvPkPIYgFMzhlMqR6MhI/pV8qVOxUzZFQ4s+PXpwvtQyHVFd5eow
	 PkhWsV7cwZhIqCG+65QO0IpEhI5U8VbajGhv5ozUbBw0QnHtVA+B6Y/pExbe4naLmgORF
	 zMLcJXkw9Zxfe7b3WUru/H6LToA8+VhTs1c5wRpcpZcaU/sp9A755cWLI9ZCPNC7C6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bakEi0Sr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B078D606A685;
	Sun, 20 Dec 2026 10:21:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bakEi0Sr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6433C1F000D9;
	Sun, 20 Dec 2026 10:21:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797762101;
	bh=mp6m9LdBQGQqsqwXPKNHZF2Pfw6CxuuXCmdwIHQTIdI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bakEi0SrylymUjDw55gTuGAelePERpmku6CBdADi3jRqINujcw3KnlVSSgNPo95Kb
	 Ih45lHy/4QzgrBf/fuIxSTvYm+6TRc9twviP1wNdOdBg4+pKjbIBtv2TnoYOUWkwdp
	 7yLQDImP9VKsZZYS5cRdPNHO1p61O2gTVjdC464/JXTashT3f8Rww9ykOUAoPhrW2n
	 MB4H9KvkqRPC9P4r26SHj17pr4l/2vZ2WfSiJzpvzt6S20d7bX0MsRvQPUzK8ycbG7
	 DqL7vxl463lde5hOKP6QllaZ7CpRZInfbMV3OycQ+TU3juE1TuHehtMIbu5ubjASbq
	 Ki6pnqyNwLDMg==
Date: Sun, 20 Dec 2026 12:21:33 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Seke Kazuru <kazuruuni@gmail.com>
Cc: Rob Herring <robh@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Alexander Graf <graf@amazon.com>,
	Chen Pei <cp0613@linux.alibaba.com>, kexec@lists.infradead.org,
	linux-mm@kvack.org, devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org, regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] kho: restore the linux,kho-scratch device tree property
 name
Message-ID: <ayesLWYsZz_OB3H1@kernel.org>
References: <20261216102159.1434-1-kazuruuni@gmail.com>
 <CAL_Jsq+3MBrU14r+Zr1XvvqHc_0nSR-+sAPWCQ0q-7xree9L2w@mail.gmail.com>
 <CAJATrkyeXgE3Ghqv381xzv-Sj846pB9eet=b7YF_m0eyB0Pf9A@mail.gmail.com>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAJATrkyeXgE3Ghqv381xzv-Sj846pB9eet=b7YF_m0eyB0Pf9A@mail.gmail.com>

Hi,

On Sat, Dec 19, 2026 at 12:28:57PM +0200, Seke Kazuru wrote:
> Hi Rob,
> 
> Thanks for the reply.
 
Please don't top-post on the Linux kernel mailing lists.

> No. I do not know of production users, and I missed that part of the
> review. Could you point me to it?

https://lore.kernel.org/kexec/20260811162642.3504565-1-pratyush@kernel.org/ 

> What I would still raise is that the failure is silent. The new kernel
> finds linux,kho-fdt, does not find the range, and returns from
> early_init_dt_check_kho() with no message, so the preserved state is
> gone and nothing in the log says why. When the KHO compatible strings
> differ, KHO does say so ("handover FDT ... is incompatible") and
> disables revival.
> 
> If compatibility is not wanted, would a v2 that keeps the new name and
> only adds a pr_warn() for linux,kho-fdt without linux,kho-bootmem be
> acceptable?

The renaming series should have bumped compatibility string, that's the
only fix required.
 
> Thanks,
> Seke
> 
> On Thu, Dec 17, 2026 at 5:02 PM Rob Herring <robh@kernel.org> wrote:
> >
> > On Wed, Dec 16, 2026 at 4:22 AM Seke Kazuru <kazuruuni@gmail.com> wrote:
> > >
> > > Commit 8ebd2eb87f50 ("kho: rename KHO scratch to KHO bootmem") also
> > > renamed the /chosen property that carries the KHO boot memory range,
> > > from "linux,kho-scratch" to "linux,kho-bootmem". The writer
> > > (drivers/of/kexec.c) and the reader (drivers/of/fdt.c) were changed
> > > together, so a kernel only finds the range when the previous kernel
> > > uses the same name.
> > >
> > > The property is part of the handover between two different kernels.
> > > A v7.3 kernel writes "linux,kho-scratch". v7.4-rc7 looks only for
> > > "linux,kho-bootmem", does not find it, and early_init_dt_check_kho()
> > > returns without calling kho_populate(). The new kernel then boots as
> > > if from a cold boot, and the preserved state is lost without a
> > > message. A kexec from v7.4-rc7 back to v7.3 fails in the same way.
> > > The KHO and LUO compatible strings are equal in both kernels, so
> > > nothing refuses the pair. x86 is not affected, since it passes the
> > > range in setup_data.
> > >
> > > The /chosen binding in dt-schema documents "linux,kho-scratch", and
> > > no released kernel writes "linux,kho-bootmem". Restore the old name in
> > > both places, with a comment so that the name is not changed again. The
> > > rest of the rename stays.
> > >
> > > Tested on QEMU arm64 (virt) with the liveupdate selftest
> > > luo_kexec_simple: with this patch the preserved session is retrieved
> > > after a kexec from v7.3.8 into v7.4-rc7 and back; without it, neither
> > > direction retrieves it.
> > >
> > > The fault was found with a cross-version live update test harness
> > > written for an ongoing study. The harness, this patch and its
> > > changelog were prepared with an AI coding assistant (Claude Code,
> > > Anthropic) and reviewed by the submitter.
> >
> > The incompatibility was discussed during review of the rename and it
> > was a conscious decision that compatibility was not needed. Are you
> > saying that was wrong and there's real users in production?
> >
> > Rob

-- 
Sincerely yours,
Mike.
