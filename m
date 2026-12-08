Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796729838;
	b=5RKb8RgRDCDBE0IbkFYBZ91CP94yPtO/Uqm793LzkIdlR5o57gxy5HoCyZc0llX1Btlg
	 J1Mno+QIu2nWrUvTkWEJQQZbYHFrhN3vakaUhjj7WSseFzwGwI3tv8VLV/V43rYS8dtgX
	 4sGCRSzt7sVSUk7kM04MJ6pqj+wMd9tdIAOGK1I3V13ScsOBOnQ9yBr+fkUil4Q/nQIQO
	 Hvmw3loz2DgQoHdnCdRurQ4OYluUNTVxL7YYkgYsyCWW+aWopNDDe2eaUZTzIv0hqreM4
	 N80CTh0IZucjXts294bcRvPZiNbTAhaLMlATW8ZlkG5BJrsfsbLxXy4bXMDm+ou/c0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729838;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:CC:
	 Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=UC8CG1miWfmGJULlh0ksWjLFF8KVTb+7v60MtOKjgek=;
	b=Di7Bd/9zpik+bbKd/4zhTl+ylNtBRjBBoYZ2NBx6vQ2ctjMMFRT37gQ1pHAE5fgE/dLT
	 Eelutywu5b5AQCMqenB1bOiMPAvJbFmVwLCuVbI9MaxbrdrGWqFD6Q+8Zt8wKErBsXDHy
	 HjoHvEk5EjYHlz0xJ6EuPIIJaD88n5K42ZMAplp/U1QcupBODg7l/e27RLqtlx+W3a543
	 97vZGR2BA7kJqRyyWIX4OT9wATM8TcCRthzafWFHYThr8ElTeFvXtNdKrf59k80cL6d/p
	 hQ+TllpPs9TrA/C6aAgR4r9ZNdCVS32JGuWSexO8eZaKiuOfF2zmbl7VzFgm7TOSeeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=mor832rX;
	arc=none smtp.remote-ip=185.67.36.65
Received: from mout01.posteo.de (mout01.posteo.de [185.67.36.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B051F606A31D
	for <regressions@lists.linux.dev>; Tue,  8 Dec 2026 11:37:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B051F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=mor832rX
Received: from submission (posteo.de [185.67.36.169]) 
	by mout01.posteo.de (Postfix) with ESMTPS id 19146240027
	for <regressions@lists.linux.dev>; Tue,  8 Dec 2026 12:37:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1796729829;
	bh=UC8CG1miWfmGJULlh0ksWjLFF8KVTb+7v60MtOKjgek=;
	h=Date:From:To:CC:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:From;
	b=mor832rXVjXcnXp4s9rpy6a5VaadMdGsrRSVpaPORoKpO7QTeEQ/a2lLELiHJ3uUN
	 puyV7OX3v/4LKsgBtnI7cmsn2a8rza6fZ2g1MKqmpaU4QhCaXgrM1hEf9fnNi6Nfjg
	 3wYnTwW5L6jGXonQmPAZsqtifc0groE7zAIrfh4EXinoiJI4je4t6TtCjxGuvx32hG
	 Yp22oKwoFXIMvAPNKjEhCuGRfAn0nQvlTK7MsNDWByBVNtzNktkyZrreNKlCJBbf25
	 zeWHxcUMssjRHQfHyngcH8RWvHIMKNecl/Ls9cgD6gQqBGz64CHhSTGgSrcXekVU7M
	 FaAuvHhkqxnUQ==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4jkH4f4yJmz6twP;
	Tue,  8 Dec 2026 12:37:06 +0100 (CET)
Date: Tue, 08 Dec 2026 11:37:08 +0000
From: Tobias Laas <tobias.laas@posteo.de>
To: linux-block@vger.kernel.org, linux-ide@vger.kernel.org, iommu@lists.linux.dev,
 linux-kernel@vger.kernel.org
CC: Johnathan Chan <johnathanc@novasilicon.dev>,
 =?UTF-8?Q?=C5=A0imon_Posp=C3=ADchal?= <70sp@protonmail.com>,
 Laurence Oberman <loberman@redhat.com>,
 Thorsten Leemhuis <regressions@leemhuis.info>, Baolu Lu <baolu.lu@linux.dev>,
 Bart Van Assche <bvanassche@acm.org>, Lu Baolu <baolu.lu@linux.intel.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel <joro@8bytes.org>,
 Damien Le Moal <dlemoal@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 David Woodhouse <dwmw2@infradead.org>, Will Deacon <will@kernel.org>,
 Niklas Cassel <cassel@kernel.org>, Aigeus <info@aigeus.net>,
 regressions@lists.linux.dev
Subject: =?US-ASCII?Q?=5BPATHCH=5D_iommu/vt-d=3A_Disable_superpages_on_?=
 =?US-ASCII?Q?Haswell_when_integrated_graphics_is_enabled?=
Message-ID: <5AF52F95-D2CC-4D90-85FD-5EAA3096ADEA@posteo.de>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable

Intel Haswell client processors have two DMAR units, one for the
integrated graphics (dmar0) and one for all other devices (dmar1)=2E While
the latter supports superpages, they must be disabled when the integrated
graphics is enabled to avoid DMAR faults=2E According to section 3=2E1 of
volume 1 of the Intel Haswell client datasheets (328897-010, 328901-006
and 329001-007), the BIOS is required to disable superpages in this case,
but unfortunately some implementations don't=2E

This can result in DMAR faults like:
DMAR: DRHD: handling fault status reg 3
DMAR: [DMA: Write NO_PASID] Request device [0000:00:1f=2E2] fault addr
0xff400000 [fault reason 0x0c] non-zero reserved fields in PTE

Before v6=2E13-rc1, the superpage level used was the smallest common
denominator across all DMAR units=2E Since the Haswell graphics DMAR unit
reports SLLPS =3D 0, superpages were not used when the integrated graphics
was enabled=2E In this case, the BIOS only exposes one DMAR unit=2E

Commit c376a3456d8b ("iommu/vt-d: Remove domain_update_iommu_cap()")
changed this by determining the supported superpage level independently
for each DMAR unit=2E So the non-graphics DMAR unit can now use superpage
mappings even though the graphics DMAR unit does not support them,
resulting in the faults described above=2E

Various non-graphics devices can trigger these when intel_iommu=3Don,
including an NVIDIA GeForce GTX 970 passed through to a QEMU/KVM guest,
an AMD Radeon RX 5500 XT, and the Intel AHCI controller (device 1f=2E2)=2E

The issue becomes easier to trigger with commit 9b8b84879d4a ("block:
Increase BLK_DEF_MAX_SECTORS_CAP") 6=2E17-rc1, which increased the default
max_sectors limit from 2560 to 8192=2E Since a superpage mapping can be us=
ed
for I/O requests when max_sectors =E2=89=A5 4089, this change uncovers the=
 problem
on my system: the kernel fails to mount the rootfs (XFS) on a SATA SSD
connected to the Intel AHCI controller due to DMAR faults=2E

The issue can also be reproduced with the following commands:
echo 4096 > /sys/block/sda/queue/max_sectors_kb # Only needed before
                                                # v6=2E17-rc1
echo 64 > /proc/sys/vm/nr_hugepages
fio --name=3Dsp --filename=3D/dev/sda --direct=3D1 --readonly \
    --rw=3Dread --bs=3D2M --iomem=3Dmmaphuge --iodepth=3D8 --ioengine=3Dli=
baio \
	--runtime=3D30 --time_based

Since passing intel_iommu=3Don,sp_off avoids the problem, disable superpag=
es
early during boot with a PCI fixup when a Haswell integrated graphics
device is present (with IDs from include/drm/intel/pciids=2Eh )=2E

The issue appears to be limited to Haswell client processors: earlier
Intel Core generations do not support superpages in their IOMMUs, while
both DMAR units support superpages starting with Broadwell=2E

Tested on a ASRock H97M Pro4 mainboard (BIOS P2=2E30) with an Intel Core
i5-4590 CPU and a Samsung SSD 860 PRO 1TB (FW: RVM02B6Q)=2E

Fixes: c376a3456d8b ("iommu/vt-d: Remove domain_update_iommu_cap()")
Closes: https://lore=2Ekernel=2Eorg/20260929151832=2E80069-1-johnathanc@no=
vasilicon=2Edev
Reported-by: Johnathan Chan <johnathanc@novasilicon=2Edev>
Closes: https://lore=2Ekernel=2Eorg/56ce85d5-e0b9-407c-9a86-708111a8a509@l=
inux=2Eintel=2Ecom
Reported-by: =C5=A0imon Posp=C3=ADchal <70sp@protonmail=2Ecom>
Reported-by: Aigeus <info@aigeus=2Enet>
Closes: https://lore=2Ekernel=2Eorg/5ad27a97aafbc08a8702d5b90d09cd59@poste=
o=2Ede
Reported-by: Tobias Laas <tobias=2Elaas@posteo=2Ede>
Suggested-by: Bart Van Assche <bvanassche@acm=2Eorg>
Suggested-by: Laurence Oberman <loberman@redhat=2Ecom>
Link: https://askubuntu=2Ecom/q/1565093
Link: https://bugzilla=2Ekernel=2Eorg/show_bug=2Ecgi?id=3D220693
Link: https://bugzilla=2Ekernel=2Eorg/show_bug=2Ecgi?id=3D221545
Link: https://bugs=2Edebian=2Eorg/1112627
Link: https://github=2Ecom/omacom/omarchy/issues/12550
Assisted-by: LLM
Signed-off-by: Tobias Laas <tobias=2Elaas@posteo=2Ede>
Co-developed-by: Johnathan Chan <johnathanc@novasilicon=2Edev>
Signed-off-by: Johnathan Chan <johnathanc@novasilicon=2Edev>
Co-developed-by: =C5=A0imon Posp=C3=ADchal <70sp@protonmail=2Ecom>
Signed-off-by: =C5=A0imon Posp=C3=ADchal <70sp@protonmail=2Ecom>
Tested-by: Tobias Laas <tobias=2Elaas@posteo=2Ede>
Cc: stable@vger=2Ekernel=2Eorg

diff --git a/drivers/iommu/intel/iommu=2Ec b/drivers/iommu/intel/iommu=2Ec
index 5a2e705a2f2e=2E=2E28ead5dfa009 100644
--- a/drivers/iommu/intel/iommu=2Ec
+++ b/drivers/iommu/intel/iommu=2Ec
@@ -4143,6 +4143,76 @@ DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x2e3=
0, quirk_iommu_rwbf);
 DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x2e40, quirk_iommu_rwbf);
 DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x2e90, quirk_iommu_rwbf);

+static void quirk_iommu_no_superpage(struct pci_dev *dev)
+{
+	if (risky_device(dev))
+		return;
+	pci_info(dev, "Disabling IOMMU superpages\n");
+	intel_iommu_superpage =3D 0;
+}
+
+/* Haswell requires superpages to be disabled when integrated graphics is=
 enabled */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0A02, quirk_iommu_no_supe=
rpage); /* ULT GT1 desktop */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0A06, quirk_iommu_no_supe=
rpage); /* ULT GT1 mobile */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0A0A, quirk_iommu_no_supe=
rpage); /* ULT GT1 server */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0A0B, quirk_iommu_no_supe=
rpage); /* ULT GT1 reserved */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0A0E, quirk_iommu_no_supe=
rpage); /* ULX GT1 mobile */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0402, quirk_iommu_no_supe=
rpage); /* GT1 desktop */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0406, quirk_iommu_no_supe=
rpage); /* GT1 mobile */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x040A, quirk_iommu_no_supe=
rpage); /* GT1 server */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x040B, quirk_iommu_no_supe=
rpage); /* GT1 reserved */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x040E, quirk_iommu_no_supe=
rpage); /* GT1 reserved */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0C02, quirk_iommu_no_supe=
rpage); /* SDV GT1 desktop */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0C06, quirk_iommu_no_supe=
rpage); /* SDV GT1 mobile */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0C0A, quirk_iommu_no_supe=
rpage); /* SDV GT1 server */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0C0B, quirk_iommu_no_supe=
rpage); /* SDV GT1 reserved */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0C0E, quirk_iommu_no_supe=
rpage); /* SDV GT1 reserved */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0D02, quirk_iommu_no_supe=
rpage); /* CRW GT1 desktop */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0D06, quirk_iommu_no_supe=
rpage); /* CRW GT1 mobile */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0D0A, quirk_iommu_no_supe=
rpage); /* CRW GT1 server */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0D0B, quirk_iommu_no_supe=
rpage); /* CRW GT1 reserved */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0D0E, quirk_iommu_no_supe=
rpage); /* CRW GT1 reserved */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0A12, quirk_iommu_no_supe=
rpage); /* ULT GT2 desktop */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0A16, quirk_iommu_no_supe=
rpage); /* ULT GT2 mobile */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0A1A, quirk_iommu_no_supe=
rpage); /* ULT GT2 server */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0A1B, quirk_iommu_no_supe=
rpage); /* ULT GT2 reserved */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0A1E, quirk_iommu_no_supe=
rpage); /* ULX GT2 mobile */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0412, quirk_iommu_no_supe=
rpage); /* GT2 desktop */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0416, quirk_iommu_no_supe=
rpage); /* GT2 mobile */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x041A, quirk_iommu_no_supe=
rpage); /* GT2 server */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x041B, quirk_iommu_no_supe=
rpage); /* GT2 reserved */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x041E, quirk_iommu_no_supe=
rpage); /* GT2 reserved */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0C12, quirk_iommu_no_supe=
rpage); /* SDV GT2 desktop */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0C16, quirk_iommu_no_supe=
rpage); /* SDV GT2 mobile */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0C1A, quirk_iommu_no_supe=
rpage); /* SDV GT2 server */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0C1B, quirk_iommu_no_supe=
rpage); /* SDV GT2 reserved */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0C1E, quirk_iommu_no_supe=
rpage); /* SDV GT2 reserved */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0D12, quirk_iommu_no_supe=
rpage); /* CRW GT2 desktop */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0D16, quirk_iommu_no_supe=
rpage); /* CRW GT2 mobile */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0D1A, quirk_iommu_no_supe=
rpage); /* CRW GT2 server */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0D1B, quirk_iommu_no_supe=
rpage); /* CRW GT2 reserved */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0D1E, quirk_iommu_no_supe=
rpage); /* CRW GT2 reserved */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0A22, quirk_iommu_no_supe=
rpage); /* ULT GT3 desktop */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0A26, quirk_iommu_no_supe=
rpage); /* ULT GT3 mobile */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0A2A, quirk_iommu_no_supe=
rpage); /* ULT GT3 server */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0A2B, quirk_iommu_no_supe=
rpage); /* ULT GT3 reserved */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0A2E, quirk_iommu_no_supe=
rpage); /* ULT GT3 reserved */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0422, quirk_iommu_no_supe=
rpage); /* GT3 desktop */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0426, quirk_iommu_no_supe=
rpage); /* GT3 mobile */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x042A, quirk_iommu_no_supe=
rpage); /* GT3 server */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x042B, quirk_iommu_no_supe=
rpage); /* GT3 reserved */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x042E, quirk_iommu_no_supe=
rpage); /* GT3 reserved */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0C22, quirk_iommu_no_supe=
rpage); /* SDV GT3 desktop */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0C26, quirk_iommu_no_supe=
rpage); /* SDV GT3 mobile */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0C2A, quirk_iommu_no_supe=
rpage); /* SDV GT3 server */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0C2B, quirk_iommu_no_supe=
rpage); /* SDV GT3 reserved */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0C2E, quirk_iommu_no_supe=
rpage); /* SDV GT3 reserved */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0D22, quirk_iommu_no_supe=
rpage); /* CRW GT3 desktop */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0D26, quirk_iommu_no_supe=
rpage); /* CRW GT3 mobile */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0D2A, quirk_iommu_no_supe=
rpage); /* CRW GT3 server */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0D2B, quirk_iommu_no_supe=
rpage); /* CRW GT3 reserved */
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0D2E, quirk_iommu_no_supe=
rpage); /* CRW GT3 reserved */
+
 #define GGC 0x52
 #define GGC_MEMORY_SIZE_MASK	(0xf << 8)
 #define GGC_MEMORY_SIZE_NONE	(0x0 << 8)
