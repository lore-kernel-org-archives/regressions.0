Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798567314;
	b=z9n0pb/NAbgWseLbPa0lQohH6CEKU2NHsxKdf+/fAT7hm8yC6VNO2oLV89l1idx8SaE/
	 pO81BOwsNio2r7kjPNQeGeuWf6lC6XYDSNAW22rPlDTv+1Q1H9FSKWdn9ZTfw2miOE12h
	 QM4NHIq0kYZUnmqEzTI/Y/LLYqKVRSeUvczLEeJzRk8sLiAU5/gnKscs1X2Spe7FLe7Pl
	 FboT7mxC54uNr86Ncf9B/tgH/T+xjA7Krr/wNu3GTH7Qjc9stnWHW2zVyovGVNbvZK75H
	 80NoluQO4Akw6eSDb/GN/o3v1vMILRv31XZDx9aaYNFETh4Ntzl4TnqLGSgIm0bX4PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798567314;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=JLP6Kasut2stZbQsdvZ7WKiOGAkV7Lna8kdsU0YdKso=;
	b=s7aBkzB6jf5djPgOk1XI8U91aNZ34T83YBi9C7fAfLGN7/MRcNZ9jf3VKAi+RJqzwlIl
	 yV+qzuBueFfyjYSwXSt8Uo+248B7M4R7MX/ToFTpmD3g6gSqLIvS6aLEhqz/C5odVKZXD
	 SSQH2SoR1fw4AUnpFt9hxAXIF9xKol0+itW+eTSXzZKDhzRSU4YsiKyE2WYWEB2QGX5zR
	 sstneKweZ47Dy0+8m8kh8Jy8Rxi2KuXUkoAZfPXLLSP8RTREU/wBpWFXsMbZKSeJzDy+2
	 nK5+w4kQDq7uWZ96/rez9TQ6ELYtyDLTdtjQ5pHNQLk/78FwqxDgKFGYgH7vF3A9y/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p9bU9WwQ;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BD2C606A335
	for <regressions@lists.linux.dev>; Tue, 29 Dec 2026 18:01:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BD2C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p9bU9WwQ
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f8418cf993so10035625ad.0
        for <regressions@lists.linux.dev>; Tue, 29 Dec 2026 10:01:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798567314; x=1799172114; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JLP6Kasut2stZbQsdvZ7WKiOGAkV7Lna8kdsU0YdKso=;
        b=p9bU9WwQxMkSfbnsQwlMxwRLnIwtGdxeNuHBiq3q/04ISUD5aUqC8b/ExyLBPFtJsi
         NWG1QshZvX9OAGDLNy88Mb0ZXH6XBhFTwCLqtlJt/LoVo2Y8j+gjNL8TyIQKlWTZo4nf
         EuJQglhJGS+2oOObp3cMnmWa6HmCWtDnZTMYhn8PvzcCAU3kO80pv3hd+mD0dXPP/q3j
         nEk3hfKpMi+3alApBd842JhFcXg9BFIoGdOXBTF/vZDu6VCRmRohzJLkSmR5oUyzu+UX
         D0HR7lMP8RmKMTMcktNXHAFpVlRjqahNmw8+t9qFzHtGoTvzb5QX/gMe6n9JwVwwiVYZ
         eWnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798567314; x=1799172114;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JLP6Kasut2stZbQsdvZ7WKiOGAkV7Lna8kdsU0YdKso=;
        b=1nb6n3F9EVJu5T721txZ36dhE7XKXcb1GsjdwbIz04DQ6n2YmFlZU2xULOuGTemrgC
         zLHJm559OO7g6fhekupNHo8ir+VuBgUzxZSp4HT7OulL8Z3N9t2bjGfDCJ9unj8r0tIq
         k+dMrLfh/erblUgDO2ccGFtckXKQ1fPAES2qHBi+ye4q1ou5MqogT+K5FUkhstikXGGr
         d95m8jfjfPBlpTkProD+DKvFPMLw7qiEWLpzDGRnB5c9ZGoWHnTpBE3OHKz8rnL+0csT
         7o6OB0wSLRf5Vt3SMRZiU6cB5ox0OGhoRBW4cQPyVqkGW5we+0khVUcfWH0DY4aHYmlt
         Q2UQ==
X-Forwarded-Encrypted: i=1; AL+hErFKWVhehx3aAXf62c7hOIPciFL0iSqbdovH/dK73Y3TmQ3031LVvii6Nq1A9XFIH+/N22h3H+zrjqh3cw==@lists.linux.dev
X-Gm-Message-State: AB4q+uG3Nv3xH1CuqzpGrJtwo+vVRj5R64NMwO4UGZYtw9OIdGei35aj
	3/ZumIOpxiQWo80VI29G4MvAw8oU12aYdD+NaCMOyBm02NSawokqNlEP
X-Gm-Gg: AZFdTZd1KXz0bKjh9OyUbJfhIbyrfJ+Q9ysQffAFaYCKaV5cmIlfJWxuTDO21ssTJCB
	k4Vho0GaNPGwDY8IbnzoTYrrL5sq/zMeWR1nAuQ8JO7OBjd6U3OeYzNISbpsoHVX8Vs7tGOhcle
	zlQIHZTiquMu7HcjyX1z5EQUwG24M+XhpX4Yc33oSsud7KpqMnwrveCcer3agSyEE+0RTN4zTGx
	vJ3geBuD8r5rb9kkG4915jkDKPM2BaL3YRkf1D7z4+qGbiIu0/NnSXt9Ue9IcWR5yf44jRhb3O9
	DkKWnZKcFyb3K748sIGQVdz/sZtV/4BRwuzpOJVe9DxlfBTxzJ8jgVd38s25mcftwS1MC5tNIgt
	4BLhib/9rrABgBbmLrAqOPjETnd9jwnqqfafw/7o9QG+MvNr6x9UvHd7/PLQMAYa3jeAAR1BGXm
	UrIrQHnMix8d8bej0CIbI/8+l9jiSuX/uGLYX7LdXmUPHC4bflmj2fUIi51IjCjbZVcU0stGeT2
	OnZ/cbH1fXCyL44R+tBWFUrMjyVoX+kxsWX3VPaWaiNZbt+vTdqWloULgBGZnbQxGdw9C33EvGw
	K3n5yGXd9y/WixzC2IuasVopHl0H9tDpsy0+TKm7gm3VRPDZLmEaUpE=
X-Received: by 2002:a17:902:ecc4:b0:2f2:93e:716e with SMTP id d9443c01a7336-2f77210ddf5mr207692345ad.6.1798567313508;
        Tue, 29 Dec 2026 10:01:53 -0800 (PST)
Received: from skinsburskii ([76.135.114.51])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7fcc0bb6esm71134525ad.4.2026.12.29.10.01.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:01:53 -0800 (PST)
Date: Tue, 29 Dec 2026 10:01:50 -0800
From: Stanislav Kinsburskii <skinsburskii@gmail.com>
To: David Melikidze <mezigore@gmail.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Matthew Brost <matthew.brost@intel.com>,
	Thomas =?iso-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>,
	Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>, linux-mm@kvack.org,
	dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
	regressions@lists.linux.dev
Subject: Re: [REGRESSION] mm/hmm: faulting a never-touched shared shmem range
 is quadratic since hmm_range_fault_unlocked_timeout()
Message-ID: <azP1jrblQ3pQgRuM@skinsburskii>
References: <20261229142605.32508-1-mezigore@gmail.com>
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
In-Reply-To: <20261229142605.32508-1-mezigore@gmail.com>

On Tue, Dec 29, 2026 at 02:26:05PM +0000, David Melikidze wrote:
> Hi,
> 
> Since 7.3, binding never-faulted shmem (memfd, MAP_SHARED) pages as an xe
> userptr takes time quadratic in the size. Mesa's ANV turns a Vulkan
> host-pointer import (VK_EXT_external_memory_host) into such a bind; 172 MiB
> take about 5 s on 7.3.9, while the same range takes 2 ms when it is
> prefaulted first.
> 

Thanks for the report and for the investigation.
The fix is out. Let me know if it doesn't help.

Stanislav

> Hardware: Acer Predator Atlas 8, Intel Arc B390 (Panther Lake, 0xb082)
> Kernel:   7.3.9 (Bazzite's 7.3.9-ogc2.1, the Open Gaming Collective kernel;
>           its mm/hmm.c, mm/memory.c, mm/shmem.c, drm_gpusvm.c and
>           xe_userptr.c are identical to stable v7.3.9)
> Mesa:     26.3.3 and 27.0.0-devel (c3d4571); same numbers with both
> 
> vkAllocateMemory with VkImportMemoryHostPointerInfoEXT, timed alone:
> 
>   memfd, never faulted        16 MiB    58-165 ms
>                               32 MiB   180-256 ms
>                               64 MiB   702-890 ms
>                              128 MiB  2771-2773 ms
>                              172 MiB  4969-4979 ms
>   memfd, MADV_POPULATE_WRITE 172 MiB    2.0-2.3 ms (madvise 33 ms)
>     first                      1 GiB     13-18 ms (madvise 201 ms)
>   memfd, written first       172 MiB    1.8-2.0 ms
>   anonymous, never faulted    16 MiB    2.2 ms
>                              172 MiB   23.5 ms (0.14 ms/MiB, linear)
> 
> 128 -> 172 MiB is 1.34x the size and 1.79x the time. Another user measured
> the same on the same GPU with Fedora's kernels: 172 MiB took 12.7 s on
> 7.3.3-200.fc44 and were linear (0.42 ms/MiB) on 7.2.15-200.fc44, also seen
> on an Arc B580:
> https://github.com/droogie/bbhost/issues/242
> A third report has a perf profile (39 % hmm_vma_handle_pte, 28 %
> vm_normal_page under xe_vma_userptr_pin_pages, Ubuntu 7.3.0-9):
> https://github.com/Wooloomooloo2/bloodborne_pc_linux_intelArc/blob/main/docs/INTEL_ARC_PLAN.md
> 
> I have not bisected it and have no 7.2 kernel on this device. Reading
> v7.3, the cause looks like the series that added
> hmm_range_fault_unlocked_timeout()
> (https://lore.kernel.org/20260723-hmm-v10-v11-8-c55b003a4b61@gmail.com):
> 
>   121170831228 ("mm/hmm: add hmm_range_fault_unlocked_timeout() for mmap
>                lock-drop support")
>   aa8543e66268 ("drm/gpusvm: use hmm_range_fault_unlocked_timeout() for
>                range faults")
> 
> drm_gpusvm_get_pages(), which xe's userptr pin uses, now calls
> hmm_range_fault_unlocked_timeout(). A write fault on a never-touched page
> of a shared shmem mapping goes through do_shared_fault() and
> fault_dirty_shared_page(), which drops mmap_lock for the dirty
> accounting, so the fault returns with the lock dropped and
> hmm_range_fault_locked() returns -EBUSY. The loop in
> hmm_range_fault_unlocked_timeout() then takes the lock again and calls
> hmm_range_fault_locked(), which starts with .last = range->start, so
> every page already faulted is walked again: one walk of the whole range
> per newly faulted 4 KiB page, about N^2/2 PTE visits. That fits the
> numbers: about 5 ns per PTE visit at both 128 and 172 MiB. Anonymous
> memory does not drop the lock (linear), and a prefaulted range needs no
> faults (one walk). On 7.2 the range was faulted under the lock without
> FAULT_FLAG_ALLOW_RETRY and the walk continued from where it stopped.
> 
> If that is right, every user of the helper is affected (drm_gpusvm, RDMA
> ODP, nouveau), not only xe. Perhaps the walk could continue from where
> it stopped when the notifier sequence is still valid after a fault that
> only dropped the lock, and restart from range->start only after an
> invalidation, as GUP does after VM_FAULT_COMPLETED.
> 
> Applications hit this hard: bbhost, which imports its memfd-backed game
> memory this way (about 6.7 GB), never shows a first frame on 7.3; it now
> prefaults with MADV_POPULATE_WRITE as a workaround.
> 
> The reproducer, a small Vulkan program, is below the signature
> (gcc -O2 -o xe-userptr-probe xe-userptr-probe.c -lvulkan). I can test
> a patch or a revert on this device.
> 
> #regzbot introduced: v7.2..v7.3
> 
> This report was prepared with an LLM coding assistant (opencode with
> Claude Opus 5.5); I reviewed it and ran the measurements on the device.
> 
> Thanks,
> David
> 
> ---8<--- xe-userptr-probe.c ---8<---
> // xe-userptr-probe: times Vulkan host-pointer imports (VK_EXT_external_memory_host) of memfd and anonymous
> // memory, never touched, written first, or populated with MADV_POPULATE_WRITE first. On xe such an import
> // becomes a userptr bind, so the time shows how the kernel pins the pages.
> // Build: gcc -O2 -o xe-userptr-probe xe-userptr-probe.c /usr/lib64/libvulkan.so.1
> // Usage: xe-userptr-probe [max fresh MiB, default 172]
> #define _GNU_SOURCE
> #include <vulkan/vulkan.h>
> #include <stdio.h>
> #include <stdlib.h>
> #include <string.h>
> #include <sys/mman.h>
> #include <sys/utsname.h>
> #include <time.h>
> #include <unistd.h>
> 
> #ifndef MADV_POPULATE_WRITE
> #define MADV_POPULATE_WRITE 23
> #endif
> 
> static double now_ms(void)
> {
> 	struct timespec ts;
> 	clock_gettime(CLOCK_MONOTONIC, &ts);
> 	return ts.tv_sec * 1e3 + ts.tv_nsec / 1e6;
> }
> 
> #define CHECK(x) do { VkResult r_ = (x); if (r_ != VK_SUCCESS) { fprintf(stderr, "%s failed: %d\n", #x, r_); exit(1); } } while (0)
> 
> static VkDevice dev;
> static VkPhysicalDevice phys;
> static PFN_vkGetMemoryHostPointerPropertiesEXT get_host_props;
> 
> enum mode { MEMFD_FRESH, MEMFD_WRITTEN, MEMFD_POPULATE, ANON_FRESH };
> static const char *mode_name[] = { "memfd, never faulted", "memfd, written first", "memfd, MADV_POPULATE_WRITE first",
> 				   "anonymous, never faulted" };
> 
> static void run(enum mode m, size_t mib)
> {
> 	size_t size = mib << 20;
> 	int fd = -1;
> 	void *p;
> 
> 	if (m == ANON_FRESH) {
> 		p = mmap(NULL, size, PROT_READ | PROT_WRITE, MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
> 	} else {
> 		fd = memfd_create("xe-userptr-probe", 0);
> 		if (fd < 0 || ftruncate(fd, size) != 0) { perror("memfd"); exit(1); }
> 		p = mmap(NULL, size, PROT_READ | PROT_WRITE, MAP_SHARED, fd, 0);
> 	}
> 	if (p == MAP_FAILED) { perror("mmap"); exit(1); }
> 
> 	double prep = 0;
> 	if (m == MEMFD_WRITTEN) {
> 		double t = now_ms();
> 		memset(p, 1, size);
> 		prep = now_ms() - t;
> 	} else if (m == MEMFD_POPULATE) {
> 		double t = now_ms();
> 		if (madvise(p, size, MADV_POPULATE_WRITE) != 0) { perror("madvise"); exit(1); }
> 		prep = now_ms() - t;
> 	}
> 
> 	VkMemoryHostPointerPropertiesEXT hp = { .sType = VK_STRUCTURE_TYPE_MEMORY_HOST_POINTER_PROPERTIES_EXT };
> 	CHECK(get_host_props(dev, VK_EXTERNAL_MEMORY_HANDLE_TYPE_HOST_ALLOCATION_BIT_EXT, p, &hp));
> 	VkPhysicalDeviceMemoryProperties mp;
> 	vkGetPhysicalDeviceMemoryProperties(phys, &mp);
> 	uint32_t idx = UINT32_MAX;
> 	for (uint32_t i = 0; i < mp.memoryTypeCount; i++)
> 		if (hp.memoryTypeBits & (1u << i)) { idx = i; break; }
> 	if (idx == UINT32_MAX) { fprintf(stderr, "no memory type for the host pointer\n"); exit(1); }
> 
> 	VkImportMemoryHostPointerInfoEXT imp = {
> 		.sType = VK_STRUCTURE_TYPE_IMPORT_MEMORY_HOST_POINTER_INFO_EXT,
> 		.handleType = VK_EXTERNAL_MEMORY_HANDLE_TYPE_HOST_ALLOCATION_BIT_EXT,
> 		.pHostPointer = p,
> 	};
> 	VkMemoryAllocateInfo mai = {
> 		.sType = VK_STRUCTURE_TYPE_MEMORY_ALLOCATE_INFO, .pNext = &imp,
> 		.allocationSize = size, .memoryTypeIndex = idx,
> 	};
> 	VkDeviceMemory mem;
> 	double t = now_ms();
> 	CHECK(vkAllocateMemory(dev, &mai, NULL, &mem));
> 	double import = now_ms() - t;
> 	vkFreeMemory(dev, mem, NULL);
> 	munmap(p, size);
> 	if (fd >= 0)
> 		close(fd);
> 
> 	if (prep > 0)
> 		printf("%5zu MiB  %-34s import %9.1f ms   (prepare %.1f ms)  %6.3f ms/MiB\n", mib, mode_name[m], import, prep, import / mib);
> 	else
> 		printf("%5zu MiB  %-34s import %9.1f ms   %31s%6.3f ms/MiB\n", mib, mode_name[m], import, "", import / mib);
> 	fflush(stdout);
> }
> 
> int main(int argc, char **argv)
> {
> 	size_t max_fresh = argc > 1 ? strtoul(argv[1], NULL, 10) : 172;
> 	struct utsname u;
> 	uname(&u);
> 
> 	VkApplicationInfo app = { .sType = VK_STRUCTURE_TYPE_APPLICATION_INFO, .apiVersion = VK_API_VERSION_1_3 };
> 	VkInstanceCreateInfo ici = { .sType = VK_STRUCTURE_TYPE_INSTANCE_CREATE_INFO, .pApplicationInfo = &app };
> 	VkInstance inst;
> 	CHECK(vkCreateInstance(&ici, NULL, &inst));
> 	uint32_t n = 8;
> 	VkPhysicalDevice devs[8];
> 	CHECK(vkEnumeratePhysicalDevices(inst, &n, devs));
> 	phys = VK_NULL_HANDLE;
> 	for (uint32_t i = 0; i < n; i++) {
> 		VkPhysicalDeviceProperties pr;
> 		vkGetPhysicalDeviceProperties(devs[i], &pr);
> 		if (pr.vendorID == 0x8086) { phys = devs[i]; break; }
> 	}
> 	if (!phys) { fprintf(stderr, "no Intel Vulkan device\n"); return 1; }
> 
> 	VkPhysicalDeviceDriverProperties drv = { .sType = VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_DRIVER_PROPERTIES };
> 	VkPhysicalDeviceProperties2 pr2 = { .sType = VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_PROPERTIES_2, .pNext = &drv };
> 	vkGetPhysicalDeviceProperties2(phys, &pr2);
> 	printf("kernel %s, %s, %s %s\n", u.release, pr2.properties.deviceName, drv.driverName, drv.driverInfo);
> 
> 	float prio = 1.0f;
> 	VkDeviceQueueCreateInfo qci = { .sType = VK_STRUCTURE_TYPE_DEVICE_QUEUE_CREATE_INFO, .queueFamilyIndex = 0,
> 					.queueCount = 1, .pQueuePriorities = &prio };
> 	const char *ext[] = { VK_EXT_EXTERNAL_MEMORY_HOST_EXTENSION_NAME };
> 	VkDeviceCreateInfo dci = { .sType = VK_STRUCTURE_TYPE_DEVICE_CREATE_INFO, .queueCreateInfoCount = 1,
> 				   .pQueueCreateInfos = &qci, .enabledExtensionCount = 1, .ppEnabledExtensionNames = ext };
> 	CHECK(vkCreateDevice(phys, &dci, NULL, &dev));
> 	get_host_props = (PFN_vkGetMemoryHostPointerPropertiesEXT)vkGetDeviceProcAddr(dev, "vkGetMemoryHostPointerPropertiesEXT");
> 
> 	static const size_t fresh[] = { 16, 32, 64, 128, 172 };
> 	for (size_t i = 0; i < sizeof(fresh) / sizeof(fresh[0]); i++)
> 		if (fresh[i] <= max_fresh)
> 			run(MEMFD_FRESH, fresh[i]);
> 	run(MEMFD_WRITTEN, 172);
> 	run(MEMFD_POPULATE, 172);
> 	run(MEMFD_POPULATE, 1024);
> 	run(ANON_FRESH, 16);
> 	run(ANON_FRESH, 172);
> 
> 	vkDestroyDevice(dev, NULL);
> 	vkDestroyInstance(inst, NULL);
> 	return 0;
> }
