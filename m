Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798422565;
	b=PCNtX93lC5A2YDUR/8vuDr0oXyWlbYwYHY+0UxDIVBvatu1sMPbU7NMztXndYFpFfSKK
	 m48v4EvlkkhJgXrKdjmwmDNMGC+EGzRg/FgkSMI1nLDEAC3EYpxqd8QnGqgV0vF2e2kEB
	 Ih5wcEisSvEL7C1ECL3Q3arSgAaTd3hurpKRipM0x9lmxR98+tp9h3OJ7Mc2vOzWqJXSE
	 UA88Jckfx9Zks+E3SCSIzo4wb5XCBLezeANnLZJg6d18uxHEpv/yLuRtGV24YDXMPm5Ig
	 BSB0yXC0SFD0y97+G5RSDteQOKDrabnqD8/qpsN3qMV+pzF66/eZ711uf2gHUc+8LTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798422565;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:x-originating-ip:Content-Type:MIME-Version;
	bh=yzIcTcxFw3EUvqpWDuCHOMGK81s+hkwZLx4Hkxf8828=;
	b=LzGdDY9MJOsu3JVXlHoKcj1rQfR1t4jMJrJOY6S1p2ra16Ove3WlXWiMqk4EQ1F3jzxV
	 FJoAf+VdnpEDSU4qrnnvJ8AL8HbZ7vXmQKuKSoWw/k01t9YaErL9dEeDMV4DcO9rzx5t5
	 6blBDozMbpKpBZZEGYxINIpBe0lwitbG+wvRFAaqip5QNdkWWn9llyljLiU4LFwAzAPMb
	 u+SX/Vhmb8vsB1NgZp1Uk+mZZVppNN0fONsKd8aazE3ZY1FAUes5XySGIAnDXerPQYtFl
	 /0FQH0WCF8J4L9Gj5wrMBSgixpCRXOlbDs40fFI4Qds4p5B2ucwBSIKKuI6PGzHMGUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=Uwxs8bN+;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1A4A606A31F
	for <regressions@lists.linux.dev>; Mon, 28 Dec 2026 01:49:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1A4A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=Uwxs8bN+
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BS1nGO412071854, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798422556; bh=yzIcTcxFw3EUvqpWDuCHOMGK81s+hkwZLx4Hkxf8828=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:MIME-Version;
	b=Uwxs8bN+lDVuG6vxrc9dT//6r+akNRWLzOpECd9FU643Ovz0XhbciCVzYzdqOJdnH
	 Cfq8sfpKYZCEdgNi/4eOQfz8UKqGwparymeBFRU0hiq6XlgAxnxSwfiiSBol8CaCXP
	 Cu5Z3nIc7njBv2jUyZqzbFjo+xRklGLWmPU5nJeTNjw4Ske+J23wz0Ug3O5SqICr0X
	 ApTRNeR38gU2abFrq2aesR5nyhoUYT4+IRnT+d79LCcX5phG1t9NqNrmnVNae2VvoJ
	 6BDPeZ7sR/ZKIHSiw6xqEDbXiJScUJj2SWlL/Bd2HksSfPkpUAV1t56lhMiLwRsUbv
	 GalpjoPsYHwPA==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BS1nGO412071854
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 28 Dec 2026 09:49:16 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 09:49:16 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS05.realtek.com.tw (10.21.1.55) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 09:49:13 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Mon, 28 Dec 2026 09:49:13 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: ju jb <jujb233@outlook.com>
CC: "kvalo@kernel.org" <kvalo@kernel.org>, "johannes@sipsolutions.net"
	<johannes@sipsolutions.net>, "regressions@lists.linux.dev"
	<regressions@lists.linux.dev>
Subject: RE: [BUG] rtw89: soft lockup in rtw89_core_free_sta_pending_forbid_ba
  (RTL8852CE) during deauth, triggered by a SER/power-save failure storm
Thread-Topic: [BUG] rtw89: soft lockup in
 rtw89_core_free_sta_pending_forbid_ba  (RTL8852CE) during deauth, triggered
 by a SER/power-save failure storm
Thread-Index: AQHdh8oKJwM1R+GU7kiP3ygGRFHn6LdVcBLggAnbKgCACCICgoAKXJwg
Date: Mon, 28 Dec 2026 01:49:13 +0000
Message-ID: <f23169c22eec4731b9ffb83765159a4c@realtek.com>
References: <TY0PR02MB68310C08D595B80DDB5151BEF9552@TY0PR02MB6831.apcprd02.prod.outlook.com>
 <0e6e9bfa60b9469ebe5d2bcfd9e4fba2@realtek.com>
 <c7c1aa667dba42f5af6fdae3b6a98675@realtek.com>
 <TY0PR02MB68316256BD9430EEB3E2E002F9592@TY0PR02MB6831.apcprd02.prod.outlook.com>
In-Reply-To: <TY0PR02MB68316256BD9430EEB3E2E002F9592@TY0PR02MB6831.apcprd02.prod.outlook.com>
Accept-Language: en-US, zh-TW
Content-Language: zh-TW
X-MS-Has-Attach: yes
Content-Type: multipart/mixed;
	boundary="_002_f23169c22eec4731b9ffb83765159a4crealtekcom_"
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

--_002_f23169c22eec4731b9ffb83765159a4crealtekcom_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

// please keep in plain text. Otherwise, mailing list drops it.

ju jb <jujb233@outlook.com>  wrote:
> Hi Ping-Ke,=20
> I tested your patch [1] ("wifi: rtw89: ser: clean up pending forbid BA if=
=20
> any when core start") with the firmware reverted to the bad v0.27.138.1, =
as=20
> you asked.=20
> Result in short: the rtw89_core_free_sta_pending_forbid_ba() soft lockup =
did=20
> not happen anymore, but the machine still hung later in a different place=
 --=20
> rtw89_entity_recalc(). Details below.=20

With the same setup, and apply additionally attached patch to see if it=20
can resolve.

> Setup=20
> - Same laptop: Lenovo Legion Y7000P IRX9, RTL8852CE 10ec:c852 / 17aa:5852=
=20
> - NixOS 27.05, kernel 7.3.7 + your patch from [1] (applied cleanly; built=
 the=20
> kernel with the patch; verified the new rtw89_core_start contains the=20
> forbid_ba_list cleanup loop under ba_lock)=20
> - Firmware: reverted to v0.27.138.1 (3e6fe838) from linux-firmware 202611=
24,=20
> i.e. the SER-storm firmware=20
> - Power-save/ASPM params left at defaults:=20
> disable_ps_mode=3DN, disable_aspm_l1=3DN, disable_aspm_l1ss=3DN, disable_=
clkreq=3DN=20
> - kernel.sysrq=3D1 (used SysRq R/E to reboot)=20
> Test and results=20
> The SER storm reproduced as expected: 5733 "SER catches" and 2855 "Hardwa=
re=20
> restart" during the 36 minutes before the hang.=20
> The original bug did NOT occur. I triggered deauth + reconnect cycles whi=
le=20
> the storm was active:=20
> - 18:46:53 deauth -> reconnected 18:47:01, no soft lockup=20
> - 18:49:56 deauth -> reconnected 18:50:04, no soft lockup=20
> - 19:03:27 disconnect -> reconnected 19:03:31, no soft lockup=20
> - 19:16:28 deauth -> wifi stack hung in a different place (see below)=20
> No "soft lockup", no RCU stall and no trace in=20
> rtw89_core_free_sta_pending_forbid_ba() during the whole boot (before you=
r=20
> patch, a single deauth during the storm was enough to trigger it). So the=
=20
> patch appears to fix the forbid-BA self-link bug.=20
> What hung on the 4th deauth (19:16:28)=20
> Instead of the soft lockup, the cfg80211 wiphy work item got stuck inside=
=20
> rtw89_entity_recalc():=20
> kworker/u97:0, Workqueue: events_unbound cfg80211_wiphy_work [cfg80211],=
=20
> state R, stack:=20
> ? rtw89_entity_recalc+0x207/0x560 [rtw89_core]=20
> ? rtw89_set_channel+0x46/0xd0 [rtw89_core]=20
> ? rtw89_chanctx_proceed+0x2a/0xa0 [rtw89_core]=20
> ? rtw89_hw_scan_complete+0x4e/0x70 [rtw89_core]=20
> ? __pfx_rtw89_hw_scan_complete_cb+0x10/0x10 [rtw89_core]=20
> ? rtw89_mac_c2h_scanofld_rsp+0x245/0x2f0 [rtw89_core]=20
> ? rtw89_fw_c2h_work+0xb2/0xf0 [rtw89_core]=20
> ? cfg80211_wiphy_work+0xce/0x1c0 [cfg80211]=20

(The attached patch is aim to this.)

> It holds the wiphy mutex:=20
> - 19:18:58 (122 s): kworker/u97:6 in cfg80211_rfkill_poll blocked on that=
=20
> mutex (blocker =3D kworker/u97:0 above)=20
> - 19:21:01: wpa_supplicant (nl80211_pre_doit) blocked on the same mutex, =
and=20
> kworker/u96:1 blocked behind wpa_supplicant=20
> - Later samples still at rtw89_entity_recalc+0x209, same loop.=20
> No "BUG: soft lockup" message this time (task is state R and interleaves =
with=20
> timer interrupts; the other tasks just sleep on the mutex), and no RCU st=
all.=20
> After ~4.5 minutes without recovery I rebooted (KDE reboot + SysRq R/E).=
=20
> Where it spins in 7.3.7=20
> In the 7.3.7 build, rtw89_entity_recalc_mgnt_roles() is inlined into=20
> rtw89_entity_recalc(); +0x207/+0x209 falls inside the inner link loop of =
the=20
> first list_for_each_entry(role, &mgnt->active_list, mgnt_entry) loop in t=
hat=20
> function (drivers/net/wireless/realtek/rtw89/chan.c). That suggests=20
> active_list never reaches the list head (cyclic/self-linked), so the list=
=20
> walk never ends. The trigger seems to be the scan-complete path after the=
=20
> deauth while the SER storm is running: rtw89_mac_c2h_scanofld_rsp ->=20
> rtw89_hw_scan_complete -> rtw89_chanctx_proceed -> rtw89_set_channel ->=20
> rtw89_entity_recalc.=20
>
> Questions=20
> 1. Is this the "existing issue but rarely encountered" you mentioned? It=
=20
> does not look like the forbid_ba bug - it is a different code path.=20

This is another rare case and different from forbid_ba.=20

> 2. Would you like me to test a patch for this one as well? I can reproduc=
e=20
> with the same setup (bad firmware + SER storm + deauth/scan). I kept the=
=20
> build recipe for a patched 7.3.7 kernel, so I can add lockdep/list-debug=
=20
> or a consistency check on active_list if useful.=20

Yes, please test with attached patch.=20

> 3. Of course I can also re-test once the fix is queued.=20
> Attached is the excerpt with the hung-task reports and the full blocker s=
tack=20
> (241 lines). The complete kernel log of that boot is ~87k lines; I can se=
nd=20
> it on request.=20

Test our proposed patch first. Thanks.=20

Ping-Ke


--_002_f23169c22eec4731b9ffb83765159a4crealtekcom_
Content-Type: application/octet-stream;
	name="20261228_00_test_rtw89_entity_recalc.patch"
Content-Description: 20261228_00_test_rtw89_entity_recalc.patch
Content-Disposition: attachment;
	filename="20261228_00_test_rtw89_entity_recalc.patch"; size=2200;
	creation-date="Mon, 28 Dec 2026 01:44:03 GMT";
	modification-date="Mon, 28 Dec 2026 01:40:50 GMT"
Content-Transfer-Encoding: base64

ZGlmZiAtLWdpdCBhL2RyaXZlcnMvbmV0L3dpcmVsZXNzL3JlYWx0ZWsvcnR3ODkvY2hhbi5jIGIv
ZHJpdmVycy9uZXQvd2lyZWxlc3MvcmVhbHRlay9ydHc4OS9jaGFuLmMKaW5kZXggNmE0ZWExYzNm
OWNhLi5mYjJmOTMzZGEyZTkgMTAwNjQ0Ci0tLSBhL2RyaXZlcnMvbmV0L3dpcmVsZXNzL3JlYWx0
ZWsvcnR3ODkvY2hhbi5jCisrKyBiL2RyaXZlcnMvbmV0L3dpcmVsZXNzL3JlYWx0ZWsvcnR3ODkv
Y2hhbi5jCkBAIC0zMTcsNyArMzE3LDE0IEBAIGludCBydHc4OV9lbnRpdHlfaW5pdChzdHJ1Y3Qg
cnR3ODlfZGV2ICpydHdkZXYpCiAJYml0bWFwX3plcm8oaGFsLT5jaGFuZ2VzLCBOVU1fT0ZfUlRX
ODlfQ0hBTkNUWF9DSEFOR0VTKTsKIAlhdG9taWNfc2V0KCZoYWwtPnJvY19jaGFuY3R4X2lkeCwg
UlRXODlfQ0hBTkNUWF9JRExFKTsKIAotCUlOSVRfTElTVF9IRUFEKCZtZ250LT5hY3RpdmVfbGlz
dCk7CisJaWYgKHJ0dzg5X2xpc3RfbmVlZF9pbml0KCZtZ250LT5hY3RpdmVfbGlzdCkpIHsKKwkJ
SU5JVF9MSVNUX0hFQUQoJm1nbnQtPmFjdGl2ZV9saXN0KTsKKwl9IGVsc2UgeworCQlzdHJ1Y3Qg
bGlzdF9oZWFkICpwb3MsICp0bXA7CisKKwkJbGlzdF9mb3JfZWFjaF9zYWZlKHBvcywgdG1wLCAm
bWdudC0+YWN0aXZlX2xpc3QpCisJCQlsaXN0X2RlbF9pbml0KHBvcyk7CisJfQogCiAJZm9yIChp
ID0gMDsgaSA8IFJUVzg5X01BWF9JTlRFUkZBQ0VfTlVNOyBpKyspIHsKIAkJZm9yIChqID0gMDsg
aiA8IF9fUlRXODlfTUxEX01BWF9MSU5LX05VTTsgaisrKQpkaWZmIC0tZ2l0IGEvZHJpdmVycy9u
ZXQvd2lyZWxlc3MvcmVhbHRlay9ydHc4OS9tYWM4MDIxMS5jIGIvZHJpdmVycy9uZXQvd2lyZWxl
c3MvcmVhbHRlay9ydHc4OS9tYWM4MDIxMS5jCmluZGV4IGFlYTA2MjcyYjEwNC4uM2ZlM2Q5NjY4
Y2EyIDEwMDY0NAotLS0gYS9kcml2ZXJzL25ldC93aXJlbGVzcy9yZWFsdGVrL3J0dzg5L21hYzgw
MjExLmMKKysrIGIvZHJpdmVycy9uZXQvd2lyZWxlc3MvcmVhbHRlay9ydHc4OS9tYWM4MDIxMS5j
CkBAIC0yMjQsOCArMjI0LDEyIEBAIHN0YXRpYyBpbnQgcnR3ODlfb3BzX2FkZF9pbnRlcmZhY2Uo
c3RydWN0IGllZWU4MDIxMV9odyAqaHcsCiAKIAlpZiAoIXJ0dzg5X3J0d3ZpZl9pbl9saXN0KHJ0
d2RldiwgcnR3dmlmKSkgewogCQlsaXN0X2FkZF90YWlsKCZydHd2aWYtPmxpc3QsICZydHdkZXYt
PnJ0d3ZpZnNfbGlzdCk7Ci0JCUlOSVRfTElTVF9IRUFEKCZydHd2aWYtPm1nbnRfZW50cnkpOwog
CQlJTklUX0xJU1RfSEVBRCgmcnR3dmlmLT5kbGlua19wb29sKTsKKworCQlpZiAocnR3ODlfbGlz
dF9uZWVkX2luaXQoJnJ0d3ZpZi0+bWdudF9lbnRyeSkpCisJCQlJTklUX0xJU1RfSEVBRCgmcnR3
dmlmLT5tZ250X2VudHJ5KTsKKwkJZWxzZQorCQkJbGlzdF9kZWxfaW5pdCgmcnR3dmlmLT5tZ250
X2VudHJ5KTsKIAl9CiAKIAlldGhlcl9hZGRyX2NvcHkocnR3dmlmLT5tYWNfYWRkciwgdmlmLT5h
ZGRyKTsKZGlmZiAtLWdpdCBhL2RyaXZlcnMvbmV0L3dpcmVsZXNzL3JlYWx0ZWsvcnR3ODkvdXRp
bC5oIGIvZHJpdmVycy9uZXQvd2lyZWxlc3MvcmVhbHRlay9ydHc4OS91dGlsLmgKaW5kZXggMDhh
OWI5ODc4NmQxLi44Njg5ZmY2OWEyYzEgMTAwNjQ0Ci0tLSBhL2RyaXZlcnMvbmV0L3dpcmVsZXNz
L3JlYWx0ZWsvcnR3ODkvdXRpbC5oCisrKyBiL2RyaXZlcnMvbmV0L3dpcmVsZXNzL3JlYWx0ZWsv
cnR3ODkvdXRpbC5oCkBAIC01MSw2ICs1MSwxMiBAQCBzdGF0aWMgaW5saW5lIGJvb2wgcnR3ODlf
cnR3dmlmX2luX2xpc3Qoc3RydWN0IHJ0dzg5X2RldiAqcnR3ZGV2LAogCXJldHVybiBmYWxzZTsK
IH0KIAorLyogbmV4dCAmIHByZXYgc2hvdWxkIGJlIE5VTEwgb3Igbm9uLU5VTEwgdG9nZXRoZXIg
aWYgbGlzdCBpc24ndCBjb3JydXB0ZWQgKi8KK3N0YXRpYyBpbmxpbmUgYm9vbCBydHc4OV9saXN0
X25lZWRfaW5pdChzdHJ1Y3QgbGlzdF9oZWFkICpsaXN0KQoreworCXJldHVybiAhbGlzdC0+bmV4
dCB8fCAhbGlzdC0+cHJldjsKK30KKwogLyogVGhlIHJlc3VsdCBvZiBuZWdhdGl2ZSBkaXZpZGVu
ZCBhbmQgcG9zaXRpdmUgZGl2aXNvciBpcyB1bmRlZmluZWQsIGJ1dCBpdAogICogc2hvdWxkIGJl
IG9uZSBjYXNlIG9mIHJvdW5kLWRvd24gb3Igcm91bmQtdXAuIFNvLCBtYWtlIGl0IHJvdW5kLWRv
d24gaWYgdGhlCiAgKiByZXN1bHQgaXMgcm91bmQtdXAuCg==

--_002_f23169c22eec4731b9ffb83765159a4crealtekcom_--
