Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=83.223.95.204
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416169;
	b=Qm4Z1C8zMstB/6xD9rXyqD4vQMT63ym1sednbzNA8An/jvHkJL179YkVzIl2YErajqSo
	 1A7Ke3XHudMveTrc6hqlUDnIUZHgfFOa4mV7f4s92NDaBINCNyvbpPAiqy5S0+C3bOzVl
	 Ffx8W7p6VW1oG7k/akeqnBRp3HZZcw9SC6R9ioD+c98I5ipyUzdk80EdsTU0NoF6rzG9P
	 4WQ8GnSDSVI2lcGmROnVVZWjQ81LmjUlVH0yIpumpcz3SGrUvFmZDSOPySoVQUi2OwndG
	 6FZUVn4/owbzQX8SIy219b7ECZ3pZJJFwbDTdKpsM9IQNiK4vQlCDnehDKPtuUbsncg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416169;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/I+BQh8oKaZaZVPJX6DGSgJ3GXFvqNToAEFlKTjgqvw=;
	b=QHvoxDO+96ZnWH5Zzqj8u6A27RwviCivbKa1TueR7a/ibpaAjQC3+t0H+46pH6o10SOc
	 UwRpv94Nc3ueknYGWpeUeDyHZRZatnlu8L4WUffP864ORnuMrrCw9gCSY+JL+gSJpZBLF
	 awS9KvplmxgwN1GldpQDueiOZPk2DiLStnrYXM3EjbRypKexsOil9TarBoEmvM24cciLQ
	 og3jW8eHEDMTwh8Dom6Uu1/vAFgQgQitltWx+UItiGyZTi2U28gX1aAr/sFo6+HlbRw+5
	 0GpCvzs2U6hb6ESPO9NgCRv1OuuALEhCxGQWEI0VYlbLl5+ToG+PWqFMyCuMh+y1C8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=wunner.de;
	spf=pass smtp.mailfrom=wunner.de;
	arc=none smtp.remote-ip=83.223.95.204
Received: from mailout1.hostsharing.net (mailout1.hostsharing.net [83.223.95.204])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45516606A320
	for <regressions@lists.linux.dev>; Wed, 16 Dec 2026 10:16:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45516606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=wunner.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wunner.de
Received: from h08.hostsharing.net (h08.hostsharing.net [83.223.95.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "*.hostsharing.net", Issuer "Thawte G5 TLS ECC P-384 SHA384 2022 CA2" (verified OK))
	by mailout1.hostsharing.net (Postfix) with ESMTPS id EF68E67A;
	Wed, 16 Dec 2026 11:15:59 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
	id DAAE9603E03F; Wed, 16 Dec 2026 11:15:59 +0100 (CET)
Date: Wed, 16 Dec 2026 11:15:59 +0100
From: Lukas Wunner <lukas@wunner.de>
To: Jeremy Collin <jeremy.collin@ovhcloud.com>
Cc: "bhelgaas@google.co" <bhelgaas@google.co>,
	"linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
	"regressions@lists.linux.dev" <regressions@lists.linux.dev>,
	Louis Sautier <louis.sautier@ovhcloud.com>
Subject: Re: [REGRESSION] PCI/AER: freeze during enumeration after ANFE
 unmask (Broadwell-EP + BCM57414)
Message-ID: <ayJk37h_N9pr364z@wunner.de>
References: <d1795e8711024163b79fafbf01278b8b@ovhcloud.com>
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
In-Reply-To: <d1795e8711024163b79fafbf01278b8b@ovhcloud.com>

On Wed, Dec 16, 2026 at 09:53:35AM +0000, Jeremy Collin wrote:
>   Quanta Leopard ORv2-DDR4, BIOS F06_3B17_OVH_2 02/19/2021, UEFI
[...]
> so it looks like the platform firmware does not handle this error, but
> we have no log from that side.

Right, it does sound like platform firmware is misbehaving and likely
was never validated for ANFE support.  Is there a newer BIOS version
available than 2021?  A quick web search finds one from 2022:

https://bioshelp.com/thread-quanta-f06a-f06d-f06g-rackgo-x-leopard-cave-bios-ver-3c12.html

You seem to be running an OVH-specific BIOS, so you may have better
options than I do to locate newer BIOS versions or get the BIOS fixed.

> This is the second device after the Apple T2 Secure Enclave
> (7209846a169f) where unmasking ANFE takes the machine down. We can test
> a no_aer_anfe quirk for [14e4:16d7], or for the root port if you think
> the issue belongs there. We are also asking Broadcom whether newer
> firmware fixes the ARI Next Function value.

Since this appears to be BIOS-related, a DMI blacklist might be
the right approach (if it can't be resolved with a BIOS update).

Getting Broadcom to fix the incorrect Next Function Number is also
a good option, though there's a risk that the issue re-appears when
something else raises an Advisory Non-Fatal Error.

Thanks,

Lukas
