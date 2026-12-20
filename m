Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797772129;
	b=SrJr4BulXiNltMiQBehwFmtCkMSNjX1ehbeC5iI5w79EtP5SWIDc9bCqslR9sKMbX7LU
	 jym5Ufrkjs8RZ6NOogvR1l9A2h09fyE43oQnlqhvnZcSeTIlVLg/DszabJn8dhArESy8u
	 pSpaatCuYGqI9aA/TTNf3XXCljmNtW9M+eWurkVcI3B2rukQtZjt73JKmGw+dRI8Uw+TY
	 OFEKBBJ8Xt6enOooVqng6XuptmCnE+U9ZeoNzOPqFuuutInnqQXRvQ8RKo3x8iIUhTLSk
	 nHLB2h5FsdSBkqWvAxOdEofOa42AVkCaIgtouQFiK9rObRlSbmmeQSKIETTRk9XtRuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797772129;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=+c247GzGwDR2jScr9AGFgXyiXDaYvRHiGPp4HW1j8gg=;
	b=BZK5pPvK1VmLaZWKzWuPZIv/OzLH/u8x2qg0gWhVedZa42MkpHx4G6wyxdCLOfhQhnFh
	 Fwqqhkp9loaifQ9d7IrFLRAPlPSvV74csssRqH3GzYcuiZd6dHqldDMUNuLTGcqssmpgc
	 IadRtYwsO6stnjd6IZMQtokq0wxf7Aotyl2+Y8Q23rxNo6pO0Ushn+a6PMRP/Y3nW8o2e
	 4pYK8PU7QpUo99SvdhCooXPomPIBjk4pfKMz+hr1/1OW3u4wKqm/0bgoj7UbJslxxifcr
	 F6OTItOVUT5GZ5cUVFME2ylmR5Z4jSjIDBGzop1j5QmLI1a7MEePOdyHKaegSetaUUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KEGqmp+8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A065A606A32F
	for <regressions@lists.linux.dev>; Sun, 20 Dec 2026 13:08:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A065A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KEGqmp+8
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-681d866374cso867779d50.1
        for <regressions@lists.linux.dev>; Sun, 20 Dec 2026 05:08:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797772128; cv=none;
        d=google.com; s=arc-20260327;
        b=mpKb3AXzfWYoH9w8XWsD6Ns52jLbqLHGh32h0mrX0/iXCb1D2H38hT42D7xh/UXRwJ
         ZFfl/xUKQXh7TfxXtdHG+qj93lBLcGXxLC90SZn3F5Q8oJcHmsySsc114ZbWIsIVFgzN
         lRLllJ4l2fPlvic+RKyKku/+WeGi/J+mHTqnOt9kfytPK81o7UBuYzUyMkEMqeq73Pad
         lzcWdmoGINT4IX93byOm7BLEHkqVm9b9wM3DPlNvSOM69RXbLeJrQ0DTDcYsAoNrvF2q
         MfIxObgWACiYDPgBj2MvVuqRmmy5+cIUwvTHpEC1A/gkQb19xrWIJITze0ylc5Jz9QfP
         rjLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=+c247GzGwDR2jScr9AGFgXyiXDaYvRHiGPp4HW1j8gg=;
        fh=QgYrJUELhVkRggl0hr2eY+lC4Wz+Tu4sHMiRtYsiyEY=;
        b=Wkp1upaBwBr/MI6ezMRWIgOLq0br9ZK/tLaa3olW/M5ryBGNsIp5DVrLk0inMBan7q
         uE6+AJWK2FpLwDFsHdKMHivHV2SG/mJGDKOlVI2GMGIVec0dZRl9+A39cjxGjhxCt6SU
         rZ3j9KtrJeZmgiEJG/B0mjYbI/4Z+VPVKXHekroKSnvFWK/q4it0So3fVpy19aZqNQtM
         Bp9aQH8wWknyVKsnZGvxLDN0Y/coiWMDYbmL/u45q+v/mdUv/gds5dbJ7IWWV+R3OAZI
         XrJcuZu7kxP2b1kJj/2mrdjN9vWohRWb2XiTg5wrhIbL4uaDw/VTD5EI4/fRC/LKKNqh
         PfPA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797772128; x=1798376928; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+c247GzGwDR2jScr9AGFgXyiXDaYvRHiGPp4HW1j8gg=;
        b=KEGqmp+8JsWFbDsBEmBkASg/E56iFKcG9Xaz+05uOrVQq2i0FwrlbIz1ZQC2dIzP1Z
         6gF85dSI6TNGtEZrwPuqcvY+Uj4BjIRDgjxEguVJRrsfU9KX3mTT8ijB92EtZM5LgTye
         IrzhQZxHIzp11ULfxZI7wXNlqWouh2kyjsWA3cvmgzdYtzh6/xOyE3FsVvevwjOtb9WX
         He2uE37A/flBATezK3z0y3o8Sd5O01dNz4VuwKGj55qjO0lQvSnIJRAccZTwguDpEKyC
         EcRsztfo1rxQnndgFmX07i0Pmzp8F5zW1Q71307JKKFKAIV5VZLrynNdZFOhlVmZs0z7
         EV+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797772128; x=1798376928;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+c247GzGwDR2jScr9AGFgXyiXDaYvRHiGPp4HW1j8gg=;
        b=VYSrV8+2zdDvZv79H35sUOaPK4TjaXOJ24+g3pBx4ukz4IVHsnPiTwiRcwak/q+Gc5
         4Y1CVJVATwBFzIyuV+opTLYBw5Jux6Vu+DXBlJ/tatRv7FX4ms2THInuqCWp5iNWPY4d
         kN756FGLmfNnPAGKIIsc9len5KBwkOTh8N5Evg/9ui1SlR0eiHk4P4GvBr9NZKGXc69H
         gZjf+Z6DQIdb8/dfAz6XCSII92eZsIaHghlM3DBe+V5xRXPoIEZH+nsE81ODD2EFMBJu
         YCLZHNt8Vg4CByFBYCRNuZxDHn/mavGu8RxUNtXQQAgCId4bbRRxt4oxJXWV/Gm3NpZj
         JmrQ==
X-Forwarded-Encrypted: i=1; AL+hErH+r20y0HhXW6j7o7rtwABSKTpRcl9j1KNIkxrpUQrJaxhGWor/CaGOM/rscPhPAG6uLNf/KHEuvUs4+Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uEXPs6Kkg2aivScoJ/vuVP0MBtLnFKKPn8WE61Gp1yZ1s8QxVgk
	dPLWNZiLXOgliHQB8BNWlO0pKNHxnNjMIyqcsA3Om0Q49UlBqqA2saSz6aJ9mHf+GT6J572Z3sY
	1txp8DMkMHKoVK/dVccF6mA8arvwx5kc=
X-Gm-Gg: AZFdTZeBx6QrB6rngXQ3nH0yzqXc8ShANjEITzef0yeVsjgyyNnL8NIbfs2X1nozvGA
	ATlpOR2Ex2NnxnMkd10sSE+iFIBr0PWEXPWQiwGhBmO0adeYRSJIc2/9lVWN9+pLkZfYmO4maZk
	+zV1gXWwza4+AZ9/6WRO72PYjtZSAnv0EBLXZlUJqxF32WHyFlJd3j4Alf/mPQuXvzwrp1Ot7lO
	H1v6LfggYvKGNCKgNrbvbwyRjSetty4W7HOX2Q96zzTAcsmQyhvn4GendcLZ7uRw6p8mwbMATkC
	m0IGE8Dbbw/zTvbDmX1nFwy02hOz2Y+s9cih81/RhzPz0EQEPuIj4b/DIPkRhsyRY7gwVNgcJjR
	xGaL9ivvir8F1uh4Axp8MP/JsQV+Vi10d+Mn3tlVPC6OZ29uCj1hvpipMCXO9+9lNacyfo1qYQl
	miZE8CR25pKgA5B1YposS0LUeU2exhFrGd0ZIrJg==
X-Received: by 2002:a05:690e:4851:b0:680:a30a:cab0 with SMTP id
 956f58d0204a3-681d2a390cfmr1198067d50.45.1797772127442; Sun, 20 Dec 2026
 05:08:47 -0800 (PST)
Received: from 138594053405 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 20 Dec 2026 14:08:46 +0100
From: David Fisk <lord.xidious@gmail.com>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 14:08:46 +0100
X-Gm-Features: Aa3M54rcQvAWmR_OvyooA4stRPdeLhc_fCc4h7RmMwD70L0V1fPTJgzPCFiM4ds
Message-ID: <CAJiLh+1Qu6emCOUKbgcgCBpTP=iTfQyjLh2mpaYqn2KmfA1_Ng@mail.gmail.com>
Subject: Re: [PATCH nf-next,v10 0/3] netfilter: flowtable: consolidate and
 cache neighbour for XMIT_NEIGH
To: pablo@netfilter.org
Cc: shffr@protonmail.com, fw@strlen.de, phil@nwl.cc, coreteam@netfilter.org, 
	netfilter-devel@vger.kernel.org, netdev@vger.kernel.org, 
	regressions@lists.linux.dev
Content-Type: multipart/mixed; boundary="0000000000000b52fe066310716f"

--0000000000000b52fe066310716f
Content-Type: text/plain; charset="UTF-8"

Hi Pablo,

I tested v10 against v7.4-rc7, using John's own reproducer script from
the original report (three network namespaces, an IPv6 UDP echo, the
router's neighbour entry for the server removed right before the flow
is offloaded, then removed again to simulate neighbour GC on an idle
entry).

Without the series (b5964aac51e0 and later, nothing from this series
applied):

  entry: fd00:2::2 lladdr <mac> REACHABLE
  entry removed, flow offloaded
  2 s later:
  echoes: 6 ok, 12 lost
  destination MAC of echoes to the server:
       11 00:00:00:00:00:00
        6 <mac>

This is the exact black-hole from the report: most of the echoes go to
an all-zero MAC once the neighbour entry is gone.

With all three patches of v10 applied:

  entry: fd00:2::2 lladdr <mac> REACHABLE
  entry removed, flow offloaded
  2 s later: fd00:2::2 lladdr <mac> REACHABLE
  echoes: 18 ok, 0 lost
  destination MAC of echoes to the server:
       18 <mac>

All 18 echoes arrive with the correct MAC, and the neighbour entry is
back to REACHABLE two seconds after being deleted, which is the GC
path in patch 2/3 doing its job instead of the datapath using a stale
cached address.

To check the test was actually sensitive to the mechanism patch 2/3
adds, I tried a mutant that keeps the whole series but drops just the
probe trigger in nf_flow_dst_check_gc():

    if (state & NUD_STALE)
    	neigh_event_send(n, NULL);

Removing those two lines (while keeping everything else, including
the is_zero_ether_addr() validity check) gave 17 ok, 1 lost in the
same 18-second run, against 0 lost with the full series. My test
window is too short to force the entry all the way through GC to
show the full black-hole this way (that took the regular aging
interval in the original report), but the difference from 0 to 1
lost on the same seed shows the test does respond to that specific
code path, not just to whether any patch is present at all.

I did not build a GRE or WireGuard tunnel topology, so I have not
retested the non-Ethernet-device churn problem John reported against
v4 (the addr_len != ETH_ALEN case that patch 2/3 addresses with
is_zero_ether_addr()). I only confirmed that check is present in the
diff; I have not exercised it against a real tunnel device.

checkpatch.pl --strict on all three commits individually reports no
errors or warnings (two "unknown commit id" notices on patch 2/3 are
just checkpatch not having b5964aac51e0's full history in my shallow
clone, not a real defect).

The test setup was prepared with the help of Claude, an AI coding
assistant. I read the patches, built both kernels, and ran every test
myself.

Tested-by: David Fisk <lord.xidious@gmail.com>

--0000000000000b52fe066310716f
Content-Type: text/plain; charset="US-ASCII"; name="0006-reply-xmitneigh-tested-by.txt"
Content-Disposition: attachment; 
	filename="0006-reply-xmitneigh-tested-by.txt"
Content-Transfer-Encoding: base64
X-Attachment-Id: 504096894d3c21e0_0.1

PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PQpUSElTIElTIEVNQUlMIE5VTUJFUiA2LgpTRU5EIFRPOiBwYWJsb0BuZXRmaWx0ZXIu
b3JnCkNDOiBzaGZmckBwcm90b25tYWlsLmNvbSwgZndAc3RybGVuLmRlLCBwaGlsQG53bC5jYywg
Y29yZXRlYW1AbmV0ZmlsdGVyLm9yZywgbmV0ZmlsdGVyLWRldmVsQHZnZXIua2VybmVsLm9yZywg
bmV0ZGV2QHZnZXIua2VybmVsLm9yZywgcmVncmVzc2lvbnNAbGlzdHMubGludXguZGV2ClNVQkpF
Q1QgTElORSAoY29weSBleGFjdGx5KTogUmU6IFtQQVRDSCBuZi1uZXh0LHYxMCAwLzNdIG5ldGZp
bHRlcjogZmxvd3RhYmxlOiBjb25zb2xpZGF0ZSBhbmQgY2FjaGUgbmVpZ2hib3VyIGZvciBYTUlU
X05FSUdICj09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT0KRVZFUllUSElORyBCRVRXRUVOIFRIRSBUV08gTElORVMgQkVMT1cgSVMg
VEhFIEVNQUlMIEJPRFkuCkNPUFkgQUxMIE9GIElULCBFWEFDVExZIEFTIElTLgpETyBOT1QgQ0hB
TkdFLCBTVU1NQVJJWkUsIE9SIFJFRk9STUFUIEFOWSBPRiBJVC4KLS0tLS0tLS0tLS0tLS0tLS0g
Qk9EWSBTVEFSVCAoY29weSBmcm9tIGhlcmUpIC0tLS0tLS0tLS0tLS0tLS0tCkhpIFBhYmxvLAoK
SSB0ZXN0ZWQgdjEwIGFnYWluc3QgdjcuNC1yYzcsIHVzaW5nIEpvaG4ncyBvd24gcmVwcm9kdWNl
ciBzY3JpcHQgZnJvbQp0aGUgb3JpZ2luYWwgcmVwb3J0ICh0aHJlZSBuZXR3b3JrIG5hbWVzcGFj
ZXMsIGFuIElQdjYgVURQIGVjaG8sIHRoZQpyb3V0ZXIncyBuZWlnaGJvdXIgZW50cnkgZm9yIHRo
ZSBzZXJ2ZXIgcmVtb3ZlZCByaWdodCBiZWZvcmUgdGhlIGZsb3cKaXMgb2ZmbG9hZGVkLCB0aGVu
IHJlbW92ZWQgYWdhaW4gdG8gc2ltdWxhdGUgbmVpZ2hib3VyIEdDIG9uIGFuIGlkbGUKZW50cnkp
LgoKV2l0aG91dCB0aGUgc2VyaWVzIChiNTk2NGFhYzUxZTAgYW5kIGxhdGVyLCBub3RoaW5nIGZy
b20gdGhpcyBzZXJpZXMKYXBwbGllZCk6CgogIGVudHJ5OiBmZDAwOjI6OjIgbGxhZGRyIDxtYWM+
IFJFQUNIQUJMRQogIGVudHJ5IHJlbW92ZWQsIGZsb3cgb2ZmbG9hZGVkCiAgMiBzIGxhdGVyOgog
IGVjaG9lczogNiBvaywgMTIgbG9zdAogIGRlc3RpbmF0aW9uIE1BQyBvZiBlY2hvZXMgdG8gdGhl
IHNlcnZlcjoKICAgICAgIDExIDAwOjAwOjAwOjAwOjAwOjAwCiAgICAgICAgNiA8bWFjPgoKVGhp
cyBpcyB0aGUgZXhhY3QgYmxhY2staG9sZSBmcm9tIHRoZSByZXBvcnQ6IG1vc3Qgb2YgdGhlIGVj
aG9lcyBnbyB0bwphbiBhbGwtemVybyBNQUMgb25jZSB0aGUgbmVpZ2hib3VyIGVudHJ5IGlzIGdv
bmUuCgpXaXRoIGFsbCB0aHJlZSBwYXRjaGVzIG9mIHYxMCBhcHBsaWVkOgoKICBlbnRyeTogZmQw
MDoyOjoyIGxsYWRkciA8bWFjPiBSRUFDSEFCTEUKICBlbnRyeSByZW1vdmVkLCBmbG93IG9mZmxv
YWRlZAogIDIgcyBsYXRlcjogZmQwMDoyOjoyIGxsYWRkciA8bWFjPiBSRUFDSEFCTEUKICBlY2hv
ZXM6IDE4IG9rLCAwIGxvc3QKICBkZXN0aW5hdGlvbiBNQUMgb2YgZWNob2VzIHRvIHRoZSBzZXJ2
ZXI6CiAgICAgICAxOCA8bWFjPgoKQWxsIDE4IGVjaG9lcyBhcnJpdmUgd2l0aCB0aGUgY29ycmVj
dCBNQUMsIGFuZCB0aGUgbmVpZ2hib3VyIGVudHJ5IGlzCmJhY2sgdG8gUkVBQ0hBQkxFIHR3byBz
ZWNvbmRzIGFmdGVyIGJlaW5nIGRlbGV0ZWQsIHdoaWNoIGlzIHRoZSBHQwpwYXRoIGluIHBhdGNo
IDIvMyBkb2luZyBpdHMgam9iIGluc3RlYWQgb2YgdGhlIGRhdGFwYXRoIHVzaW5nIGEgc3RhbGUK
Y2FjaGVkIGFkZHJlc3MuCgpUbyBjaGVjayB0aGUgdGVzdCB3YXMgYWN0dWFsbHkgc2Vuc2l0aXZl
IHRvIHRoZSBtZWNoYW5pc20gcGF0Y2ggMi8zCmFkZHMsIEkgdHJpZWQgYSBtdXRhbnQgdGhhdCBr
ZWVwcyB0aGUgd2hvbGUgc2VyaWVzIGJ1dCBkcm9wcyBqdXN0IHRoZQpwcm9iZSB0cmlnZ2VyIGlu
IG5mX2Zsb3dfZHN0X2NoZWNrX2djKCk6CgogICAgaWYgKHN0YXRlICYgTlVEX1NUQUxFKQogICAg
CW5laWdoX2V2ZW50X3NlbmQobiwgTlVMTCk7CgpSZW1vdmluZyB0aG9zZSB0d28gbGluZXMgKHdo
aWxlIGtlZXBpbmcgZXZlcnl0aGluZyBlbHNlLCBpbmNsdWRpbmcKdGhlIGlzX3plcm9fZXRoZXJf
YWRkcigpIHZhbGlkaXR5IGNoZWNrKSBnYXZlIDE3IG9rLCAxIGxvc3QgaW4gdGhlCnNhbWUgMTgt
c2Vjb25kIHJ1biwgYWdhaW5zdCAwIGxvc3Qgd2l0aCB0aGUgZnVsbCBzZXJpZXMuIE15IHRlc3QK
d2luZG93IGlzIHRvbyBzaG9ydCB0byBmb3JjZSB0aGUgZW50cnkgYWxsIHRoZSB3YXkgdGhyb3Vn
aCBHQyB0bwpzaG93IHRoZSBmdWxsIGJsYWNrLWhvbGUgdGhpcyB3YXkgKHRoYXQgdG9vayB0aGUg
cmVndWxhciBhZ2luZwppbnRlcnZhbCBpbiB0aGUgb3JpZ2luYWwgcmVwb3J0KSwgYnV0IHRoZSBk
aWZmZXJlbmNlIGZyb20gMCB0byAxCmxvc3Qgb24gdGhlIHNhbWUgc2VlZCBzaG93cyB0aGUgdGVz
dCBkb2VzIHJlc3BvbmQgdG8gdGhhdCBzcGVjaWZpYwpjb2RlIHBhdGgsIG5vdCBqdXN0IHRvIHdo
ZXRoZXIgYW55IHBhdGNoIGlzIHByZXNlbnQgYXQgYWxsLgoKSSBkaWQgbm90IGJ1aWxkIGEgR1JF
IG9yIFdpcmVHdWFyZCB0dW5uZWwgdG9wb2xvZ3ksIHNvIEkgaGF2ZSBub3QKcmV0ZXN0ZWQgdGhl
IG5vbi1FdGhlcm5ldC1kZXZpY2UgY2h1cm4gcHJvYmxlbSBKb2huIHJlcG9ydGVkIGFnYWluc3QK
djQgKHRoZSBhZGRyX2xlbiAhPSBFVEhfQUxFTiBjYXNlIHRoYXQgcGF0Y2ggMi8zIGFkZHJlc3Nl
cyB3aXRoCmlzX3plcm9fZXRoZXJfYWRkcigpKS4gSSBvbmx5IGNvbmZpcm1lZCB0aGF0IGNoZWNr
IGlzIHByZXNlbnQgaW4gdGhlCmRpZmY7IEkgaGF2ZSBub3QgZXhlcmNpc2VkIGl0IGFnYWluc3Qg
YSByZWFsIHR1bm5lbCBkZXZpY2UuCgpjaGVja3BhdGNoLnBsIC0tc3RyaWN0IG9uIGFsbCB0aHJl
ZSBjb21taXRzIGluZGl2aWR1YWxseSByZXBvcnRzIG5vCmVycm9ycyBvciB3YXJuaW5ncyAodHdv
ICJ1bmtub3duIGNvbW1pdCBpZCIgbm90aWNlcyBvbiBwYXRjaCAyLzMgYXJlCmp1c3QgY2hlY2tw
YXRjaCBub3QgaGF2aW5nIGI1OTY0YWFjNTFlMCdzIGZ1bGwgaGlzdG9yeSBpbiBteSBzaGFsbG93
CmNsb25lLCBub3QgYSByZWFsIGRlZmVjdCkuCgpUaGUgdGVzdCBzZXR1cCB3YXMgcHJlcGFyZWQg
d2l0aCB0aGUgaGVscCBvZiBDbGF1ZGUsIGFuIEFJIGNvZGluZwphc3Npc3RhbnQuIEkgcmVhZCB0
aGUgcGF0Y2hlcywgYnVpbHQgYm90aCBrZXJuZWxzLCBhbmQgcmFuIGV2ZXJ5IHRlc3QKbXlzZWxm
LgoKVGVzdGVkLWJ5OiBEYXZpZCBGaXNrIDxsb3JkLnhpZGlvdXNAZ21haWwuY29tPgotLS0tLS0t
LS0tLS0tLS0tLSBCT0RZIEVORCAoY29weSB0byBoZXJlKSAtLS0tLS0tLS0tLS0tLS0tLQo=
--0000000000000b52fe066310716f--
