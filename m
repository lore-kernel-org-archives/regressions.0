Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.21.191.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797763781;
	b=ZvisR0kupLKRJqgojUnLvK0pUp5gTLtN26/bnG9iW4zoBX4Gcc/SckXGW0OZCqsOP2ay
	 7zqwqnwqdMoinYFPqoIErBSuSO8uQFG21TRAHzuzgKwSPkS5qhwoxVjs1WT+4OZhh+v2r
	 ZtiMRl60lqFuA6O5bdbnnv7Xql1qsz+J9NETtjsG5EDvtri20UY6l4wXb4ipZ9u3irHaN
	 X6QZ7bipzsZP3ZJaQcJIIzQ+UfwhEAe69Mbn6dmHUuuKib+AselIQj2CHjQOp/5dESUWL
	 VXSf3+aGw9t+WY51iTaNXEWnKT33fQCJ5rzj5rFmyfWWxJiudMJj6FWWf/kId25Or7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797763781;
	h=DMARC-Filter:Received:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:User-Agent:MIME-Version:
	 X-SA-Exim-Connect-IP:X-SA-Exim-Mail-From:X-SA-Exim-Scanned;
	bh=LbbnLeSK3hUhVtSPuai7DDUXN9SO37B0F5Pq3vyEuUM=;
	b=QlUYDBKwm7nrP/5gAEeOVtxK2ljh+JiT5WsDHGrKAtHho6FrmjsS/Z0nFNFYwwonRCwx
	 z4jTiIMu/tFKUn0/nW0DaNhg4wbFzdyByKnOTqh2/WXx5W4ivfutLALasFGITKIRcRgkU
	 7GSjokKHycgpg3ohszYrUWlJNj2W7szUsCWbzY9qVhRNZsN5PJIpuT70V0BCQ5QLeHHOm
	 adIQ0rOEij5TUvOerMU3dHqxNxbj6GgGIKp3RuHxPUeHrSP4cHuUW7nE784botxpbeBdZ
	 zosavQ1Hxv0TDAeln6v1/k2iFMUpq8UJzJ0cMk/MdprCVftOVu1UUTI8Zu6zBuYbRzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=decadent.org.uk;
	spf=pass smtp.mailfrom=decadent.org.uk;
	arc=none smtp.remote-ip=65.21.191.19
Received: from maynard.decadent.org.uk (maynard.decadent.org.uk [65.21.191.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B4FB606A31A;
	Sun, 20 Dec 2026 10:49:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B4FB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=decadent.org.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=decadent.org.uk
Received: from [2a02:578:851f:1502:391e:c5f5:10e2:b9a3] (helo=deadeye)
	by maynard with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <ben@decadent.org.uk>)
	id 1xfETq-000Tqr-01;
	Sun, 20 Dec 2026 10:49:29 +0000
Received: from ben by deadeye with local (Exim 4.100.3)
	(envelope-from <ben@decadent.org.uk>)
	id 1xfETo-00000000UL6-2MUI;
	Sun, 20 Dec 2026 11:49:28 +0100
Message-ID: <5b98008e50f0da4117bd7925aad37093901431a4.camel@decadent.org.uk>
Subject: Re: [REGRESSION] Bay Trail N2840: reboot hangs since xhci-pci
 became built-in (25f51b76f90f)
From: Ben Hutchings <ben@decadent.org.uk>
To: Giovanni Aduso <giovanni.aduso@gmail.com>, Mathias Nyman
	 <mathias.nyman@intel.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, regressions@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Date: Sun, 20 Dec 2026 11:49:24 +0100
In-Reply-To: <CAJ9Dr-TxWKWQ3TtPmXQf+YodQAHh8cStUj2+BM7F9QQUNTUnvw@mail.gmail.com>
References: 
	<CAJ9Dr-TxWKWQ3TtPmXQf+YodQAHh8cStUj2+BM7F9QQUNTUnvw@mail.gmail.com>
Content-Type: multipart/signed; micalg="pgp-sha512";
	protocol="application/pgp-signature"; boundary="=-n+6/ssQ3tCVPVc8j41zj"
User-Agent: Evolution 3.62.2-1 
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-SA-Exim-Connect-IP: 2a02:578:851f:1502:391e:c5f5:10e2:b9a3
X-SA-Exim-Mail-From: ben@decadent.org.uk
X-SA-Exim-Scanned: No (on maynard); SAEximRunCond expanded to false

--=-n+6/ssQ3tCVPVc8j41zj
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable


Giovanni Aduso <giovanni.aduso@gmail.com> wrote:
> on an Intel Bay Trail machine (Celeron N2840) every reboot hangs since
> v6.12, and I bisected it to 25f51b76f90f ("xhci-pci: Make
> xhci-pci-renesas a proper modular driver"). The functional change on
> this machine is that CONFIG_USB_XHCI_PCI goes from m to y: with
> xhci-pci built as a module the reboot works, with it built-in the
> machine hangs. This is still the case on v7.4-rc7.
[...]

This does seem like a bug in xhci-pci, but I don't see it as a
regression caused by the Kconfig change.  If you set
CONFIG_USB_XHCI_HCD=3Dm then xhci-pci is still built as a module.

Ben.

--=20
Ben Hutchings
It is easier to change the specification to fit the program
than vice versa.

--=-n+6/ssQ3tCVPVc8j41zj
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEErCspvTSmr92z9o8157/I7JWGEQkFAmsnsrQACgkQ57/I7JWG
EQnJOg/9F2VAFFdxAQHWs8mvfM7BQjNNb+HOsmE1zT0itaA4llUlLMcTSuQjfNSC
GDpRbtQLyi5xH3kN/3WWiNsB1B9OT5EnAx6Zi/Qj1dESQaG4fr/n8FrsDTOV5slw
0JPJDPxf8Xi8JiVPoF3XfuF14Tn5y3hrE5jIRt/Ki2Z2VQBU+FtCs5reI61953ek
CTcZH+eg3B8+KJa6eQjcb4gh8havdRwfkHqCeF1643cnOnMzoI2whrVSbvYHs5V2
cILnn6tnVqlMZzBfzvsGGBeQOENzNLtuiHrdge+Pax4WuSSvQGiKK2yhvcx5tmF9
MTf8BjwtPc1dg+wXh3vRsAURcUTFygeMrVVwGYYDRS7DKawWcE+PlH4ufxID+NjR
Br9fF5L/U8LZMTcVM88l6L6MLCUi6SQFeQaycm9qC/nFr1xsTMgEJizgkRdP6QK/
ooi/gVQxjvLkZtUsNAQLVwR9h5qg00juGFV9N3NoHnvMTtQlL0ReWhF57VjiSxb7
HQqqQb3PMvSDALGAYLECplj1WdpWnU2DeVuVecp4n28f2Ujd1iZvT3gzOYo3lcqE
Zx7F377B39ZO1pNAbYm46IITqX7VleHPh++9OLPh/9vNqJFLzbcllthDORB7pYnB
gmyCuwOEjbF9utGcR8UA1bHUB3NashWakkxstgeFOEwx0juPBxE=
=7d/1
-----END PGP SIGNATURE-----

--=-n+6/ssQ3tCVPVc8j41zj--
