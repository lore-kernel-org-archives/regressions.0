Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242493;
	b=NC1fpOXlzA+NOBjW7uEv+Dxn2rG6EmR3jV9+lagCx/tjQTjQNJ6GTsxn2oI51xEUko78
	 s0WBeM0oALpvEzUOGw57HnzS87I/ycp12fup9c/KIxT2TPuNwzDyUSPloKn4/IpB+2+RX
	 iK4gGOsscEjK4QmNG6p1zjkVwmXfMmOjV2ohjYPhW4udYfSGClCgDMDdc4f/zNHcxPeIf
	 RZLinLN6W7PFooBAmc1Md8T58+Q9RNaur+ZyG/umh0xQsRNggCRbUxgcqvtSZer4Yr84O
	 JSLDAQKlpdxaLEWRMJtyBLFm5zL4rtELwjTUtZMAz1BYaVWUzeyrazFKArEdqyllzSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242493;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=IVpB4pecNv7w8m824EpmwGReSa8ynbWFQDZOrN2s408=;
	b=1OVazZ++Oo2OH+CO3b54vUGg7psOdBK6ALayjNU6xxvcJht7pZGz/rarTOPoxzTGh+SJ
	 wsUJFHxJSr4mhYtpGOFdfl3pnxvplkDFc1TPaLN5KRBUwC73cDYtJMxloe327bgEnXmGD
	 poW8BieWEBK5kJTcNGCh4B7GjYvScvFbi7WlqZZdFXRDCgxP/3qliw+w5Ht64cETvoFva
	 nLSn+bKjerX05BNssqUvYnDyz+Dy72U6OEgWGET5V0KhZceFtB/e+CBI0vNQuIqhKfY8s
	 ycZoiPhxjhijuhK3Edm64TmV+r1pfiLBlAD+VRyIclywudxVlZmxxRYcW5Py/RTGubw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=exoscale.ch;
	spf=pass smtp.mailfrom=exoscale.ch;
	dkim=pass header.d=exoscale.ch header.i=@exoscale.ch header.a=rsa-sha256 header.s=google header.b=Yx18PTwB;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E997A606A31D
	for <regressions@lists.linux.dev>; Mon, 14 Dec 2026 10:01:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E997A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=exoscale.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=exoscale.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=exoscale.ch header.i=@exoscale.ch header.a=rsa-sha256 header.s=google header.b=Yx18PTwB
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso6587365e9.0
        for <regressions@lists.linux.dev>; Mon, 14 Dec 2026 02:01:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=exoscale.ch; s=google; t=1797242491; x=1797847291; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IVpB4pecNv7w8m824EpmwGReSa8ynbWFQDZOrN2s408=;
        b=Yx18PTwBYHWq0LGUlNyzn5ihjhAfzGytI8S+Li103bvSbIIk/njgsPekMFN/rFxWwR
         R1W3JGROMceu8heCweC3n9jqKg08mxDd6EK5CBLQ9a73PPZ/ljMogcTmgzBi68bEbzkj
         ER9vfGezhvf2NKHi7zG3c10dNwlFjse6YP+ccDqBQbLq21wcRLZhFoHKfQR2tbhsSXwe
         u4WMMNep5fh9HnRql6ZRgFV6jOulgYNsPlurWEhNCYpTLG7LjNWyJoUnbBYjC/dp/M9j
         lxdDXoenLNy3eG8OKSEKuMarauIY+V8JZjAynQsiV8TUbrR9+/c2sK16cixEYDrxgK9j
         Sq7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797242491; x=1797847291;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IVpB4pecNv7w8m824EpmwGReSa8ynbWFQDZOrN2s408=;
        b=jFRTRwbyqj8w0vZL2BNxwnpgnt2AKfRb/8aXXpcJBbov0vJbIuw9KMbzYVNi7qQ8yL
         5egIe9iTzQsMOEJ2KWNxSdVsFyeFZjWmHa5bY69H8P8TbPkQW/+WiOSWHiTqp/pLoLGy
         UEQPhPthPYsalN37YcCV/ikhkt6jYUygurLSgbx6eRWZwxdEPu+8kv2gQW9qz4knuoNm
         hQllPkNi1U2pnFYirsRFxfQMtCDD6Bk13pZXpm3GAPPiQqGxeZsE8U1tfCwYNRJ+lfdb
         0CkJQjU+E5AuGf7IAXUuloMW2/iAteeXQ22kl9I3v33gy4NfdyK2OpI/Rm7XVVxZHBLq
         gbtw==
X-Gm-Message-State: APuU4Z/okmIir/L2VyBOCPaPqG53zWiDUQVkNUET3INS9lJ6liKq2TJx
	34eK/xW6ZEo+ABU2/d81N2WWgxyuhMyZtJOt1YJT4p3/3yQ3E77iqXt0X4AglOOg8OjdnjYGiAY
	mGciLOLoNyA==
X-Gm-Gg: AZFdTZdiUn4RhHlQzgi09EaozpKlVzeMXJDlPuq/muIUvOhfzAT53MLDn2pPSpNgQ0t
	JM+6wJeppixYUnbXpwhJ8MNnHnwy3Qz2Q1/dEtD/7hNMUW8iU3sky+M0qzDXNvSNCRJ+Wt27lQt
	gS2XOy0NVgE0nwlE1jIUxQWsefoHCG5Bxf4IIXJ84kjqXCTyzFXO0TOU+VuTN5BX+EZdzGg+vTJ
	XcQdeu4CZBxS14mC0t94FjXLS71QqyefuRPGi1wPIIlVUer3zyVl6MLJKI520jCoprFPHYQtiKD
	FJmmYrbD5nXbMuB/VaxmQt03TSgt7ozW8EFQgQTDamEwQKA4qDpuF7DymK8IsJg2I1G9fl/WTl0
	96kL3h1aui9/dTHhXySRp4rAokTka/oFuS6zkQf6DcrHT005TBw+pWrLcBXmPHuul+C86jw5PpB
	33XN30a5lSP87v2blgR4sOnpooIEmbbubtg/7syjckJptrbG+0aGVQkIVW0YMJ7xi8+P39bZMn5
	V0Efb6J4qJJ87J40uHZLm/bbQEasuu1N2gb1HixhD4EN8blJ8rHR18ldKfSQu++fgwMJBGdPXkj
	SW3bcMz3tVQcp8TziHFlNWqLGXo5q31OdxltcBGx6KPPe71o/qLX0FTPVxkSEg5Qcc7R8hczSNc
	ZEoBLQ6n/NL6CqKmRnSQ23oL3DpQfFGjfjlR60WM0kOyYf/iUVyuaVA==
X-Received: by 2002:a05:600c:8589:b0:4bd:812a:57c with SMTP id 5b1f17b1804b1-4bd812a07c4mr44383505e9.12.1797242489233;
        Mon, 14 Dec 2026 02:01:29 -0800 (PST)
Received: from aurelien-ThinkPad-X1-Carbon-Gen-13 ([2a01:2a8:8106:7700:4d55:5eb1:f4ed:dfaf])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd83e8c221sm51845465e9.11.2026.12.14.02.01.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:01:28 -0800 (PST)
From: =?UTF-8?q?Aur=C3=A9lien=20Deroide?= <aurelien.deroide@exoscale.ch>
To: bpf@vger.kernel.org
Cc: regressions@lists.linux.dev,
	Eduard Zingerman <eddyz87@gmail.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>
Subject: [REGRESSION] bpf: SCEV loop widening rejects packet access through pkt_ptr + loop counter
Date: Mon, 14 Dec 2026 11:00:59 +0100
Message-ID: <20261214100104.4015511-1-aurelien.deroide@exoscale.ch>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

Since v7.4-rc1 the verifier rejects XDP programs that v7.3 accepts. This
happens when a loop adds its counter to a packet pointer that was
checked against data_end before the loop. This is the shape of the
memcpy()/memset()/memmove() loops that aya-ebpf provides for Rust BPF
programs, so copies within a packet using these fail to load:

  invalid access to packet, off=70 size=1, R4(id=1,off=70,r=0)
  R4 min value is outside of the allowed memory range

We hit this in CI, where we load an XDP program written in Rust with
aya, as root, on upstream kernels. The program loads on v7.3, and
is rejected from v7.4-rc1 to v7.4-rc6. The program also loads correctly
on bpf-next.

Minimal reproducer
==================

This is the loop of aya-ebpf's memcpy(), 'for i in 0..n { *dest.add(i)
= *src.add(i) }', for a 6-byte copy from pkt+70 to pkt+0:

  0: r2 = *(u32 *)(r1 + 0)       ; xdp->data
  1: r3 = *(u32 *)(r1 + 4)       ; xdp->data_end
  2: r4 = r2
  3: r4 += 76
  4: if r4 > r3 goto 16          ; 76 bytes are in the packet
  5: r1 = r2                     ; dst = pkt + 0
  6: r2 += 70                    ; src = pkt + 70
  7: r3 = 0                      ; i = 0
  8: r4 = r2                     ; loop head
  9: r4 += r3                    ; src + i
 10: r5 = *(u8 *)(r4 + 0)        ; reads pkt[70..75]
 11: r4 = r1
 12: r4 += r3                    ; dst + i
 13: *(u8 *)(r4 + 0) = r5        ; writes pkt[0..5]
 14: r3 += 1
 15: if r3 < 6 goto 8
 16: r0 = 0
 17: exit

Every access is within the 76 bytes checked at insn 4. The same
program is below as a selftest for verifier_scev.c.

As a control program, the same 6-byte copy written with incrementing
pointers instead of a counter added to them still loads on v7.4-rc6.
Insns 0-7 are the same as above, except that insn 4 jumps to the end of
this shorter program:

  8: r5 = *(u8 *)(r2 + 0)        ; loop head
  9: *(u8 *)(r1 + 0) = r5
 10: r2 += 1                     ; src++
 11: r1 += 1                     ; dst++
 12: r3 += 1
 13: if r3 < 6 goto 8

This loop is widened too, but the widened registers are the packet
pointers themselves, and they keep their range. With log_level 2:

  loop header at 8, widening r2 to 70..75 step 1
  8: ... R2=pkt(id=2,r=76,smin=umin=smin32=umin32=70,smax=umax=smax32=umax32=75,...)

r2 has the same offsets 70..75 as r4 at insn 10 of the reproducer, with
r=76 instead of r=0. What breaks is a widened scalar added to a packet
pointer that does not change in the loop.

Results (x86_64, tinyconfig + BPF_SYSCALL/NET/BPF_JIT_ALWAYS_ON, qemu):

  kernel                         reproducer   reproducer      control
                                 as root      no CAP_PERFMON  as root
  -----------------------------  -----------  --------------  -------
  v7.3                           loads        loads           loads
  1501b536818b (parent)          loads        loads           loads
  6ccf49f79327 (first bad)       REJECTED     loads           loads
  v7.4-rc6                       REJECTED     loads           loads
  bpf-next b44c1fbc3808          loads        loads           loads

Without CAP_PERFMON (CAP_BPF + CAP_NET_ADMIN only),
bpf_compute_loop_iters() returns early (!allow_uninit_stack) and the
loop is not widened. bpf-next deletes scalar evolution in
0b1c6041e9f1.

Verifier log on v7.4-rc6 (log_level 1, without the "Verification
failed" explanation that follows the error):

  0: R1=ctx() R10=fp0
  0: (61) r2 = *(u32 *)(r1 +0)    ; R1=ctx() R2=pkt(r=0)
  1: (61) r3 = *(u32 *)(r1 +4)    ; R1=ctx() R3=pkt_end()
  2: (bf) r4 = r2                 ; R2=pkt(r=0) R4=pkt(r=0)
  3: (07) r4 += 76                ; R4=pkt(r=0,imm=76)
  4: (2d) if r4 > r3 goto pc+11   ; R3=pkt_end() R4=pkt(r=76,imm=76)
  5: (bf) r1 = r2                 ; R1=pkt(r=76) R2=pkt(r=76)
  6: (07) r2 += 70                ; R2=pkt(r=76,imm=70)
  7: (b7) r3 = 0                  ; R3=scalar(smin=smin32=0,smax=umax=smax32=umax32=5,var_off=(0x0; 0x7)) loop_stack=8
  8: (bf) r4 = r2                 ; R2=pkt(r=76,imm=70) R4=pkt(r=76,imm=70) loop_stack=8
  9: (0f) r4 += r3                ; R3=scalar(smin=smin32=0,smax=umax=smax32=umax32=5,var_off=(0x0; 0x7)) R4=pkt(id=1,r=0,smin=umin=smin32=umin32=70,smax=umax=smax32=umax32=75,var_off=(0x40; 0xf)) loop_stack=8
  10: (71) r5 = *(u8 *)(r4 +0)
  invalid access to packet, off=70 size=1, R4(id=1,off=70,r=0)
  R4 min value is outside of the allowed memory range
  ...
  processed 11 insns (limit 1000000) max_states_per_insn 1 total_states 2 peak_states 2 mark_read 0

With log_level 2, the verifier logs the widening at the loop head:

  scev at header 8:
    r3=(+ r3 1) / (linear r3 1)
  ...
  loop header at 8, header_count is 6
  ...
  loop header at 8, widening r3 to 0..5 step 1
  8: R3=scalar(smin=smin32=0,smax=umax=smax32=umax32=5,var_off=(0x0; 0x7)) loop_stack=8

Analysis
========

The first bad commit seems to be 6ccf49f79327 ("bpf: Use SCEV to widen
bounded loops").

Without widening, r3 is a constant in each iteration (0, 1, ..., 5).
'r4 += r3' at insn 9 then adds a known value, and r4 keeps r=76.

With 6ccf49f79327, the loop at insn 8 is widened and r3 becomes [0, 5].
'r4 += r3' now adds an unknown value to a packet pointer, and
adjust_ptr_min_max_vals() clears the range for that case (the "Clear
range for unknown addends" branch). The range of r2 (76) would still
cover the access: umax 75 + size 1 <= 76. But the pointer that results
from the addition has r=0.

088a5477a9bd ("bpf: Avoid widening registers that hinder exact
stack-slot tracking") keeps the loop from widening when a widened
register is the base of a stack access. Nothing does the same for a
register that is added to a packet pointer. 88e2c896d859 ("bpf: Keep the
valid bytes of a packet pointer in scalar evolution") handles the case
where the packet pointer is directly incremented (ie the control case),
but not when it's a scalar that is incremented and then added to the
packet pointer.


bpf-next deletes scalar evolution and loads the reproducer, but v7.4
will ship with 6ccf49f79327. Is a fix for 7.4 possible, or should
programs work around it until 7.5?


#regzbot introduced: 6ccf49f79327

Thanks,
Aurélien

---
Selftest (it fails on v7.4-rc6 and should pass once this is fixed):

diff --git a/tools/testing/selftests/bpf/progs/verifier_scev.c b/tools/testing/selftests/bpf/progs/verifier_scev.c
index 0be4fe8aadc7..f0ea81d4cd2f 100644
--- a/tools/testing/selftests/bpf/progs/verifier_scev.c
+++ b/tools/testing/selftests/bpf/progs/verifier_scev.c
@@ -4118,4 +4118,42 @@ __naked void widen_pkt_pointer_beyond_pkt_end(void)
 	:: PKT_IMMS : __clobber_all);
 }
 
+/*
+ * A loop counter added to a packet pointer that was compared with data_end in front of the loop.
+ * This is the loop of aya-ebpf's memcpy() for a 6-byte copy from pkt+70 to pkt+0. Without
+ * widening, each iteration adds a constant and r4 keeps the range of 76. Widened, r3 is 0..5 and
+ * 'r4 += r3' adds an unknown value to a packet pointer: r4 has no range and the read is rejected,
+ * though every iteration stays within the 76 bytes. v7.3 accepts this program.
+ */
+SEC("xdp")
+__success
+__naked void widen_counter_added_to_pkt_pointer(void)
+{
+	asm volatile (
+	"r2 = *(u32 *)(r1 + %[data]);"
+	"r3 = *(u32 *)(r1 + %[data_end]);"
+	"r4 = r2;"
+	"r4 += 76;"
+	"if r4 > r3 goto 9f;"
+	"r1 = r2;"
+	"r2 += 70;"
+	"r3 = 0;"
+"1:"
+	"r4 = r2;"
+	"r4 += r3;"
+	"r5 = *(u8 *)(r4 + 0);"
+	"r4 = r1;"
+	"r4 += r3;"
+	"*(u8 *)(r4 + 0) = r5;"
+	"r3 += 1;"
+	"if r3 < 6 goto 1b;"
+"9:"
+	"r0 = 0;"
+	"exit;"
+	:
+	: __imm_const(data, offsetof(struct xdp_md, data)),
+	  __imm_const(data_end, offsetof(struct xdp_md, data_end))
+	: __clobber_all);
+}
+
 char _license[] SEC("license") = "GPL";
