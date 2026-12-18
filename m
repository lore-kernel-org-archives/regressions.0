Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797624342;
	b=k2YNV1kJhxsNMf3y/aPVKYd0B2KLQ8mmtqsgjM2K5BUg73yFao8vSNXZRDwSWL0IksPQ
	 D4mizI7OHZqil3Gy3gWG8RTGyPtrmhMB8Q6+0CCkhVzo9F1VMDTUzqGNe8vcFKZt5KkOV
	 NJfCc0yvkk3qDm9EefP7haGoREzGEfsp7ZaU3AaFtMFhT0xdBcNgWnFbEweWzLgVTqgWh
	 EucN3s6IZnJ3rJItsiNw+SeDayeasElJysiM7f5iLQ3yp43s9Lrvtn4oG7ZV9j3mmMCVp
	 Up8hJAEPgt4qsLRV8OyNXeDMFaCL3hNyhNIaq5QCacdaTqHgpUS1NhpjFj6SlKj5n/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624342;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Yrn/d6XxMk/buBbrtMvtWPwM4+Z0y7IKHOb6tj6Hmfs=;
	b=v3tYBOTJYAUbSkjS8mDHYs7TN0qeiPCGFloBybe6Y9YrerhDTVH2NA2+Ff7c426xXCQ4
	 zWc9l7QsgSQvPiNAhE22MWrPrFvNZQrIjCezyi+5SYxKcjtzqD2tre+pL+hrWQwT7NqhG
	 68iPiMYMZRCU4cqmBclnQVlstY4QSlMpRf+K7PJnvBS0CA2EIVN9tO3E7LymRwI9D7/9B
	 KAg9NXNTMT9yVqz8np+H7m77zinlpROAypremCK7r2nFzHGeSoAwgMmxJA90FGPzmzpJ1
	 XeFzwH6t8BE/vqP2PqZijW1dTeGg3xftgxQykv53oyHdwmmCO51cjLhPKc6CBz7h1Gw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Kf2R4r21;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06D5A606A331
	for <regressions@lists.linux.dev>; Fri, 18 Dec 2026 20:05:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06D5A606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Kf2R4r21
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6bc48670259so2567025a12.0
        for <regressions@lists.linux.dev>; Fri, 18 Dec 2026 12:05:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797624340; cv=none;
        d=google.com; s=arc-20260327;
        b=ctNcxCFqtqbGXYWkKrJDF4rAX1vd4lcrcFgc98p3C6zPr7+t2mtSM1xQvT/sDqU2OM
         FQaO5O9AIh/tloXOgqPO3YdZQlhWE9Fc11N43bZ26yXXC4DqISUtOKDFerIMh4jefsTT
         0gY78q5rP0c12qucRgQndobr7wULHwDySplcdN0E5TrX5LLiZNt140NarqTtEHrZOsaj
         nfiU0Pfn8AO1yoGRl6PD/U2NxbFD2dnzAw5LrRK3f/XioUmHEh8Knv8iUcfp7aWn1zLS
         wikURa2rCYGUE/Am6lTkkUatYeelXbX0Byox8yvE2UVl8OEJhK7UACsWU6Oz4Edq0Vh7
         WIyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Yrn/d6XxMk/buBbrtMvtWPwM4+Z0y7IKHOb6tj6Hmfs=;
        fh=nl4ym1EpLMVVxFNk0hu3J0BurV/H51CU3ztg1gPZgrA=;
        b=KhwKa3i2/YD9Wsw5rLeb8FDUO/00yRahNpMg/3goDY7eqtr3ArxDPzLThTvd4WlowC
         ZCg+rTvn2PNI/WzKy2stsDUAPmSEacyooeqRlGfIw0t3XqYT+7f9a4HBZcBfBiejUC0y
         der3Sq2uxEZh17Jdtuo+sK30r7sCCagT9kqYYUUduFxWD51X0mwPhodwT2/4JOTAASqO
         Wg7iQIA8us57oR3p/HyYpx/ypWiICQqvRg4k8+N1jRVbiGjc6IEDzskwexZbhjCiYbor
         kfo4tu5r1uUQXih3mzu71S+uq6K5/low7anNaP3goSShGoRQJdgqp3Dq6mBTkGMWu1B8
         5FQA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797624340; x=1798229140; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Yrn/d6XxMk/buBbrtMvtWPwM4+Z0y7IKHOb6tj6Hmfs=;
        b=Kf2R4r21YrrfhdSNAE5JMkfWYUWy6TofdvO1SsiMA4UnCHuku2LA/FLuIGswyPRLrN
         jn3X24L7n2aQr0IWa1VOg6R/BWcJvgFIy9U2STu9RROcyxB7D4DVSSu0parvPCr7kong
         KxanG8FRM3npn172LKuesU3YL1bOMiHmLnsbZL4ZXk6M99LmygglLzfwNBUnDzlrxG8F
         jyjgB4xh6ON7OOfQ6dKn1WITrB9FkhTkwxqBSiJ3RYHcduTTYsfKRc0sFEMmg4XQZa+o
         VJVxScxMK9f0ASSeVCVjriwZ9ThkiZA2cdn22R09IG56vFudI0HnI7+mKWvqf+lTDUku
         XnLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797624340; x=1798229140;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yrn/d6XxMk/buBbrtMvtWPwM4+Z0y7IKHOb6tj6Hmfs=;
        b=s56ekpcijcvRjfNvHBuW8vmpmA7m6qlf9FQ/172EwycqUHUhkcZiCKw7BNtMvjt4Vq
         vV3Roh9Ej+b+XOV7gNNABIU5EP3a624oGsnlM06xTAXB6He4KrlwxKggzocMNW0D1I4E
         VFLezheI2tCddnqOf10RKSN6Y90+Szumlp080QDVkozcdLdDhsg0y3dGMnCL+HpLn25g
         7/SU4V39rNlG/yyz87zhcFNJIzleAyJ88qmIH8MozuiEmp+DR1BBayXh80ht/2wLbeKm
         aaXIvf9cXOeLbEMnxDvf/sySjfdfnpzdQMlKAVgJ7P+WYphMQ45xtmtW7KSqSfdlpb0w
         OsfA==
X-Forwarded-Encrypted: i=1; AL+hErFZg8hJJVZjwYhPSUG5nv9poy1I7DuUkv6IkF2cNBaw8+1mKrOkGsxQjtSNRp3Olok+qRAq60eLSp/vew==@lists.linux.dev
X-Gm-Message-State: AB4q+uEdDtWHrH3zXTaQ+J1ldMxT5yfBCTEKs/TOwndcMQJT9FLEeTv+
	tO+Hv5JN4vYvJSzi0Racw5shhtf/qglDJMuGehZ3Rao8NLZiahzksXPof4uVBrcQ9hXaR8wcEdS
	5bqeQQ+FEGtJm3gKOdMyB6Q3JGZmuxQpfqVPz+gGJ
X-Gm-Gg: AZFdTZf1BKFJN2Q3f23/5s5D3MSmOOVu0XVpxmH6QMA4SVur4eCy03aGYm/a/fCJtY0
	MM5EPw4babODkZs++5D2KC7kL/yz08+CoUhH8YApCQKfl0YZ91r1RPae4lslaMvA671hr/A7+KA
	7EZBXNWQTr6F70bwcqsKzPSOfP+bf5I3bYtCDB1eKanr3t05KMdx97YPie1g0YghOwIljeC9V8u
	Nd6DghL8VDE5xOs6kAbl44LN1ZCZBdxii98WAjsCxQUHhat4sEcRYU2DWrZdIy/X9ihdin1vpNr
	26ypT0FTQstPhO7hsuLGJ8dbT7ZBOXjL4PSS1TS4A/DvZWGmLKkd0pa9VbDft4af3abWomDWsNX
	2OXHowoc3pXQLgaBoPBj0f7FqrLWxduXC7WvBHf89N+diy7zR4n89/fH6Sj4PZOGe83LQSpdcT4
	McPqM0kvfWALZ8
X-Received: by 2002:a05:6402:d0e:b0:6bc:5423:2976 with SMTP id
 4fb4d7f45d1cf-6ccac9c313amr2164666a12.2.1797624339824; Fri, 18 Dec 2026
 12:05:39 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <179372577673.49909.11253315483074546903.stgit@ahduyck-xeon-server.home.arpa>
 <20261218190426.4108813-1-snoksrud@gmail.com>
In-Reply-To: <20261218190426.4108813-1-snoksrud@gmail.com>
From: Ankit Garg <nktgrg@google.com>
Date: Fri, 18 Dec 2026 12:05:27 -0800
X-Gm-Features: Aa3M54p1M-OjBTm78S2slJPww7z2H1Dc_VwEUt8pxeNLgM1U0RXlNe51Sw2jTcE
Message-ID: <CAJcM6BHHY_V150tCMuvzKYqPFR4oSk0aVRjvZMCB3nopVgJG3w@mail.gmail.com>
Subject: Re: [REGRESSION] gve HW-GRO packets dropped when forwarded, since
 "net: Segment CHECKSUM_UNNECESSARY GSO skbs other than fraglist"
To: =?UTF-8?Q?Bj=C3=B8rnar_Snoksrud?= <snoksrud@gmail.com>
Cc: alexander.duyck@gmail.com, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@google.com, horms@kernel.org, kernel-team@meta.com, kuba@kernel.org, 
	netdev@vger.kernel.org, pabeni@redhat.com, tactii@gmail.com, 
	willemb@google.com, joshwash@google.com, hramamurthy@google.com, 
	regressions@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 11:04=E2=80=AFAM Bj=C3=B8rnar Snoksrud <snoksrud@gm=
ail.com> wrote:
>
> Hi,
>
> Regression report for
> https://patch.msgid.link/179372577673.49909.11253315483074546903.stgit@ah=
duyck-xeon-server.home.arpa
>
> Since 6.18.66, TCP traffic that a GCE host forwards from its gVNIC (gve)
> into a bridge is mostly dropped while hardware GRO is on. Downloads in
> guests behind the host stall; the host's own traffic is unaffected.
> Reverting fdca4b030c78 ("net: Segment CHECKSUM_UNNECESSARY GSO skbs
> other than fraglist"), 90428ca0f2c7 in 6.18.y, on top of 6.18.68 fixes
> it.
>
> Setup: one GCE c4-highcpu-2 VM, gve in DQO RDA queue format,
> rx-gro-hw on (the default). It booted two kernels built from the same
> 6.18.68 source and config; the only difference is that the second one
> has 90428ca0f2c7 reverted. The host routes into a bridge with an IPv4
> address, a veth into a netns is a bridge port, and egress is
> MASQUERADEd out eth0. The script below sets this up and downloads a
> 154 MB file over HTTPS in the netns.
>
> kernel           gro-hw  download         br tx   br drops
> 6.18.68          on      stalled, 0.4 MB  ~120    14-19
> 6.18.68          off     1.2-1.9 s        ~38k    0
> 6.18.68 -revert  on      0.9-1.3 s        ~9.5k   0
> 6.18.68 -revert  off     0.4-0.6 s        18-33k  0
>
> (download: 154 MB, 90 s limit, two runs each; br: bridge tx_packets
> and tx_dropped deltas; -revert: 6.18.68 with only 90428ca0f2c7
> reverted)
>
> I have not tried mainline. On our staging hosts, where we first saw
> this (c4-highcpu-8, also gve DQO), 6.18.64 was fine and 6.18.68 is not.
> There the drops are tx_dropped on the bridge device, with none on the
> veth port behind it, and a skb:kfree_skb trace puts them in
> validate_xmit_skb with reason NOT_SPECIFIED.
>
> gve's RSC path matches what the patch now resegments:
> gve_rx_skb_csum() sets CHECKSUM_UNNECESSARY, and gve_rx_complete_rsc()
> sets gso_type SKB_GSO_TCPV4/6 and gso_size but leaves gso_segs at 0.
> The commit message says IP forwarding and bridging turn LRO off, but
> they leave NETIF_F_GRO_HW on, so these aggregates do reach a forwarding
> transmit path. With the revert they pass through the bridge unsegmented,
> as before (the lower tx packet count above). I have not worked out why
> the software segmentation of them fails, so whether the fix belongs in
> gve or in the core I'll leave to you. As a workaround we turn rx-gro-hw
> off on these hosts.
>

Hi Bj=C3=B8rnar,

This is a gve bug; fdca4b030c78 only exposed it. gve set gso_size on
every RSC completion, including single-segment packets. Those used to
pass through validate_xmit_skb() untouched; now they are sent to
tcp_gso_segment(), which returns -EINVAL when skb->len <=3D mss and causes
them to be dropped.

The fix is commit bda3c8381653 ("gve: fix checksum state and gso_segs of
HW-GRO packets"):
  https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit=
/?id=3Dbda3c8381653343f1b94d26853f531f30b3ddfc9

Sasha and Greg have queued it for 6.18.y, so it should land in stable
shortly. Until then, keeping rx-gro-hw off is the right workaround.

#regzbot fix: bda3c8381653

Thanks,
Ankit


> #regzbot introduced: 90428ca0f2c7
>
> Reproducer (run as root on a gve host; eth0 is the gve uplink):
>
> #!/usr/bin/env bash
> # Usage: repro.sh [URL]   (root; eth0 is the gve uplink)
> set -uo pipefail
> URL=3D${1:-https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.18.tar.xz=
}
> HOST=3D$(echo "$URL" | sed -E 's#https://([^/]+)/.*#\1#')
> NAT=3D"-s 10.99.0.0/30 -o eth0 -j MASQUERADE"
> cleanup() {
>   ip netns del gvr 2>/dev/null
>   ip link del br-gvr 2>/dev/null
>   iptables -w -t nat -D POSTROUTING $NAT 2>/dev/null
>   iptables -w -D FORWARD -i br-gvr -j ACCEPT 2>/dev/null
>   iptables -w -D FORWARD -o br-gvr -j ACCEPT 2>/dev/null
> }
> cleanup
> sysctl -qw net.ipv4.ip_forward=3D1
> ip link add br-gvr type bridge
> ip addr add 10.99.0.1/30 dev br-gvr
> ip link set br-gvr up
> ip netns add gvr
> ip link add vh-gvr type veth peer name vg netns gvr
> ip link set vh-gvr master br-gvr up
> ip -n gvr addr add 10.99.0.2/30 dev vg
> ip -n gvr link set vg up
> ip -n gvr link set lo up
> ip -n gvr route add default via 10.99.0.1
> iptables -w -t nat -A POSTROUTING $NAT
> iptables -w -I FORWARD 1 -i br-gvr -j ACCEPT
> iptables -w -I FORWARD 1 -o br-gvr -j ACCEPT
> IP=3D$(getent ahostsv4 "$HOST" | awk 'NR=3D=3D1{print $1}')
> S=3D/sys/class/net/br-gvr/statistics
> d0=3D$(cat $S/tx_dropped); p0=3D$(cat $S/tx_packets)
> FMT=3D'%{http_code} bytes=3D%{size_download} secs=3D%{time_total}'
> res=3D$(ip netns exec gvr curl -s -o /dev/null --max-time 90 \
>         --resolve "$HOST:443:$IP" -w "$FMT" "$URL" \
>       || echo "curl-exit=3D$?")
> d1=3D$(cat $S/tx_dropped); p1=3D$(cat $S/tx_packets)
> gro=3D$(ethtool -k eth0 | awk '/^rx-gro-hw/{print $2}')
> echo "kernel=3D$(uname -r) rx-gro-hw=3D$gro $res"
> echo "bridge_tx=3D$((p1-p0)) bridge_tx_dropped=3D$((d1-d0))"
> cleanup
>
> Thanks,
> Bj=C3=B8rnar
>
