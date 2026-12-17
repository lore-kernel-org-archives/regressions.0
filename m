Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534349;
	b=nJt7MjkLVOPsjzItqMk3WDhBJh2Eqgq+98dx5wSJ8eEi8EzBPkq18uMm6/V/G/lRD1NJ
	 nzMDEeDDOGeVw+T1B4j2zdubr+rwxqm6RGYiPVBjo/8+icXsesV8vfTDxFJHGFD13u1uk
	 en3LooZT4r3D+cDx/UxBDHHDDL3QQsPU2JTf8G+LnKC8r5x1MkF/vcrhzovPbZkGF7h/A
	 tnWkBzvDNcJOBp2OxCWSClm7N7JC+vhY/tCNAZPi1KI94PRLrclX4T/W0RBdi6Aof7e/W
	 gKXRgQiWxQMBZY0549mPxSm8NOoyIlVWR7lm20uT/PPBVPBnMGR8jA2W4PaJa91C/HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534349;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=N9DwBpHD7WnKAv/xHZOWXCynI5cv1BNqrKZKRZ0TpBs=;
	b=rJW93YqeiHMxGzUcW3l7D7A0fzqb38fA5I0IcRGEkfu5FcfmFvUacfR9Fg2cvfxadg8g
	 mzUjJE5Ki7EVa3ShELC3DukdWei+nHbJ4Idb8SIBGIX7umISteiTfJh53MLWQc8vKt5Ny
	 yxJLK6oDYVh+zBjiJqaaQjTHvwvsDDlJu4tdK4tyRdFgoqdlBDnYl6eWDl4XbNvznNmn6
	 QQ/ChKxw/I0sNk3Sw2i9cX3G4+qqmQZM+oJbjUxUVENYopjOC8MF2ivf8B9fqjCXILwbF
	 +rxR8Tq4KuMvDJRH/+/DieVHYeF8Tyul5uVLMJ99Bfb2bjhF2xNU1ay3Q6bqzhn7tdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=h2EGgLB3;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ABCD606A323
	for <regressions@lists.linux.dev>; Thu, 17 Dec 2026 19:05:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4ABCD606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=h2EGgLB3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797534349; x=1829070349;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=N9DwBpHD7WnKAv/xHZOWXCynI5cv1BNqrKZKRZ0TpBs=;
  b=h2EGgLB3NnRHHT+bJCphc4o1oVPHsAIdGo2X9fxKtVRviP0qKZ30Cg0r
   ArFDq4atYP2EB0mJ8iFgsUPGKmwWzahJdNcweCq3yEm9nXaSi+Nt+oRWS
   qXnpMwAa5Xf6GwQcn9Vg7Ql4oK73sobTPqQvVYBnQ+hY5wCp2qBz7053T
   r96lD1nnvPrYBt6+JIMWHjaiUs2mR2Ml5HpHdV/Az9lSnA66FV4f1tz90
   0uqf1GHg3zA8TqoF5aPzlKhgyLosmKrbF5d7nkJ4c6e8zU8oPpTwO6mPp
   2u+hgxzXwb2z5vjW9rfNsW5ZkTRs2QUKQFRwW3lUG3J4ESnIQ9lcYtxT7
   A==;
X-CSE-ConnectionGUID: Y1o6Go8oREi59jkifFiuxA==
X-CSE-MsgGUID: nURid/2gQbiP45UyTtnpUw==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6619531"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6619531"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 11:05:48 -0800
X-CSE-ConnectionGUID: OBour34cSuWiWLKSZTyFww==
X-CSE-MsgGUID: fP4zg3PqSXye/h5ovOUdbg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="19405760"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa012.fm.intel.com with ESMTP; 17 Dec 2026 11:05:45 -0800
Received: by black.igk.intel.com (Postfix, from userid 1008)
	id D5D2A9B; Thu, 17 Dec 2026 20:05:43 +0100 (CET)
Date: Thu, 17 Dec 2026 20:05:43 +0100
From: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Cc: Augusto Caringi <acaringi@redhat.com>, linux-acpi@vger.kernel.org,
	christian.poetzsch@kernkonzept.com, mika.westerberg@linux.intel.com,
	sashal@kernel.org, linux-pm@vger.kernel.org,
	linux-i2c@vger.kernel.org, stable@vger.kernel.org,
	regressions@lists.linux.dev,
	Brian Norris <briannorris@chromium.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Andi Shyti <andi.shyti@kernel.org>
Subject: Re: [REGRESSION] 6.12.119+: USB-A ports on ThinkPad T480 lose power,
 EC.PUBS power resource left off
Message-ID: <ayQyh-CFDAVJEjTz@black.igk.intel.com>
References: <CAJZ5v0htQdbmWBXgVsNeH3urtDsirtYVXxcn8CWxysz_0B+96Q@mail.gmail.com>
 <20261214035628.2306816-1-acaringi@redhat.com>
 <CAJZ5v0g5sZ9kL=k-QU2rJw6o=QM_WXE82mkopN=A0dYmOc88Gg@mail.gmail.com>
 <CAJZ5v0iTve0_1H4geQ=OkYdqKrAHX2Z1pDmYq-Rk0e79B9mf7Q@mail.gmail.com>
 <CAJZ5v0iF6e+3--mLy7xhfYQW0280cr+G-1EVB3BHYBBdMQeUwg@mail.gmail.com>
 <CAJZ5v0iHf2dpEuqLMVehiXv2p6woZJ3bLsztX8RxpyZjZrL6Tg@mail.gmail.com>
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
In-Reply-To: <CAJZ5v0iHf2dpEuqLMVehiXv2p6woZJ3bLsztX8RxpyZjZrL6Tg@mail.gmail.com>

On Thu, Dec 17, 2026 at 04:21:55PM +0100, Rafael J. Wysocki (Intel) wrote:
> On Wed, Dec 16, 2026 at 8:33 PM Rafael J. Wysocki (Intel)
> <rafael@kernel.org> wrote:
> >
> > On Wed, Dec 16, 2026 at 5:48 PM Rafael J. Wysocki (Intel)
> > <rafael@kernel.org> wrote:
> > >
> > > On Mon, Dec 14, 2026 at 1:56 PM Rafael J. Wysocki (Intel)
> > > <rafael@kernel.org> wrote:
> > > >
> > > > On Mon, Dec 14, 2026 at 4:56 AM Augusto Caringi <acaringi@redhat.com> wrote:
> > > > >
> > > > > On Mon, Dec 08, 2026, Rafael J. Wysocki wrote:
> > > > > > Can you please ask the reporter to simply revert 29f3bb41bb31 and retest?
> > > > >
> > > > > Following up on the SYNA3602 touchpad regression (BZ#2592640):
> > > > >
> > > > > The revert of 29f3bb41bb31 did not fix the issue as you expected.
> > > > > Further testing identified the actual culprit:
> > > > >
> > > > >   bb77d679bdf6 PM: runtime: Update last_busy in rpm_resume() for active devices
> > > > >                [ Upstream commit 55b2b8af704f ]
> > > > >
> > > > > A revert of this commit on 7.3.8 was tested by the reporter across
> > > > > 4 consecutive boots, with the touchpad working correctly every time and
> > > > > no "irq 27: nobody cared" events in any of the logs.
> > > > >
> > > > > Our analysis suggests the i2c_designware controller (LPSS I2C0) goes
> > > > > through a D3cold transition during initialization after this commit,
> > > > > at a point where i2c_dw_isr is already registered.
> > > >
> > > > So have you figured out why it did not happen before commit 55b2b8af704f?
> > > >
> > > > It is unclear to me why updating last_busy would cause an unwanted
> > > > suspend to occur.
> > > >
> > > > > The D3cold→D0 resume appears to generate a spurious interrupt that the driver cannot
> > > > > handle,
> > > >
> > > > Which indicates a driver problem.
> > > >
> > > > > resulting in IRQ 27 being permanently disabled and the
> > > > > subsequent touchpad probe failing with -ETIMEDOUT. The 1000ms
> > > > > autosuspend delay set by the driver and the ~1 second gap observed
> > > > > between LPSS initialization and the "nobody cared" event in the boot
> > > > > logs are consistent with this theory.
> > >
> > > Is the i2c_designware controller a platform device or a PCI device?
> >
> > I gather from the logs attached to
> > https://bugzilla.redhat.com/show_bug.cgi?id=2592640 that it is a
> > platform device.
> >
> > In that case, the reason why it works without commit bb77d679bdf6 is
> > probably because dw_i2c_plat_probe() doesn't update last_busy (and the
> > driver never updates last_busy directly at all AFAICS).  Since
> > last_busy is zero and the device is active to start with, the
> > PM_RUNTIME_ACQUIRE() in i2c_dw_probe() doesn't cause an autosuspend
> > timer to be started and the device remains active till the first
> > transfer.
> >
> > With that commit in place, PM_RUNTIME_ACQUIRE() itself updates
> > last_busy which allows an autosuspend timer to start, so the device
> > gets suspended and receives an interrupt while suspended.
> >
> > If I'm not mistaken, the attached (untested) patch should make the
> > symptom go away.
> >
> > The expectation in the driver seems to be that the device will not be
> > suspended if it was active to start with and last_busy was never
> > updated, but if user space flips power/control auto -> on -> auto in
> > the meantime, it will cause the device to suspend, so the expectation
> > has never been actually correct.
> >
> > If the driver wants the device to never suspend before the first
> > transfer, it needs to ensure that explicitly.
> 
> AFAICS, there's no proper synchronization between i2c_dw_isr_master()
> (in particular) and i2c_dw_runtime_suspend().  The
> pm_runtime_suspended() check in i2c_dw_isr_master() is racy and the
> driver uses autosuspend, which means that an autosuspend timer may
> trigger when interrupt processing is in progress.
> 
> I think that i2c_dw_probe() should just leave the device's runtime PM
> counter at 1 until the above is addressed properly.

I only started looking at this issue, so no answers yet, but git-blame
gives me a problematic commit beec6b0a30da ("i2c: designware: Use
PM_RUNTIME_ACQUIRE()/PM_RUNTIME_ACQUIRE_ERR()").

I don't yet know if it has any effect to this issue, maybe not, but it
changes the behaviour, and IMO should be just reverted.

Thanks,

-- 
heikki
