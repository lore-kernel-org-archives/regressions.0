Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798592338;
	b=ToZFulvXA9Nm36uJPs0x7sBJAr/yhyeMV3DrDBYWVNQ7KFck6lpLD7cU4YCWsIBPG5kc
	 6a00mu1YKxxNeAWjmqIbsd0u1+zI8drU9ptB3n9Fyd0XTohZaYqtqgVKQFyJGrh8VuMKe
	 5gZ5mSehyCsHVkVW2R8uJxqFqv5WVGK4ZJhvfHaceIkghmQytIbZbgO5c3i8y4+KgbX+Q
	 JzGltwe0e43ifO0demH/B/5arjdfpvcdkJYL/uMBead/8km2CIjXjZqzZH5Yhw9lcdE+Q
	 A3iSxBQVRaANL58+/4pkY13m8qfagY+fPpIs/S0Ldl2Tn4wEWZGWH6HUtZoFCdLNQ2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798592338;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:x-originating-ip:Content-Type:MIME-Version;
	bh=D4eGns5euVQmYGgHcT/kGpAwZnCPRe7BbCmtSnofI9w=;
	b=hIs4sh45hasRx6HNb8zYgj7g+lQMgVghclWGndtkm7JmtYRHkvWlsEsgClXYpwxYkifp
	 k+058YYHb+M/EkaKcBvRBziV0p6AQeR6iH41FQfPXQUAnUo/MOb25Anpm6DbxgDxvWp0n
	 WDVcOXhZX3rgQRUyijpMtVxhmyOsOG7JVhgrDftVhjDZhBapI29t7wu4k7PqUnMef4rKU
	 /94T0XVvgZIUoca22EDfRH7Tfj9OMo0pP5oU0fPUDKVn4Lz7z9YESvzU5G+KHkVfHhHFx
	 lJ58B3Nq+373s8n2KQQFSOB+w/TPNzqhPVpH7POFaWoBNsxM/5xpiPTvBJJLH4vVk7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=AnM8uBHP;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54EB6606A31F
	for <regressions@lists.linux.dev>; Wed, 30 Dec 2026 00:58:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54EB6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=AnM8uBHP
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BU0wn4dB3727037, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798592329; bh=D4eGns5euVQmYGgHcT/kGpAwZnCPRe7BbCmtSnofI9w=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:MIME-Version;
	b=AnM8uBHPuEEvUVBfIXaBZXMuAs6PU2KVj3doA7E7/S14S/StA7nyHy3sAmRUufkte
	 fpmCH/fQterOQ8yC6M/g+vJv529QcDOtAGtuVhvmB41RjoJG+evmZMSxKFGT5B0AkU
	 +6HBfAPNYaC1G9AnPB41AEUR3Iqggkb1vaRVaGNMYWEge3s9Z1bjbWY9V6+zbZcDum
	 +cLpQncp98RRzo1ClQjZBCdAWFPq4x2BKFZ+i+NRsOOkZuiueq/TrD2j7zPkl8ckag
	 PoIPKahD6ENKWS1L6IpNVlWenERQhILRGwyoa2BGwK/93nHma0fiBZU1NJFhZLs9K1
	 cyBRAd0Po9aMA==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BU0wn4dB3727037
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 30 Dec 2026 08:58:49 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 08:58:50 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Wed, 30 Dec 2026 08:58:50 +0800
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
Thread-Index: AQHdh8oKJwM1R+GU7kiP3ygGRFHn6LdVcBLggAnbKgCACCICgoAKXJwggAHeSxeAAThIIA==
Date: Wed, 30 Dec 2026 00:58:50 +0000
Message-ID: <b667a988687e42b8934aad21556cbd08@realtek.com>
References: <TY0PR02MB68310C08D595B80DDB5151BEF9552@TY0PR02MB6831.apcprd02.prod.outlook.com>
 <0e6e9bfa60b9469ebe5d2bcfd9e4fba2@realtek.com>
 <c7c1aa667dba42f5af6fdae3b6a98675@realtek.com>
 <TY0PR02MB68316256BD9430EEB3E2E002F9592@TY0PR02MB6831.apcprd02.prod.outlook.com>
 <f23169c22eec4731b9ffb83765159a4c@realtek.com>
 <TY0PR02MB683146C8A8DABD7DAB5570C5F921A@TY0PR02MB6831.apcprd02.prod.outlook.com>
In-Reply-To: <TY0PR02MB683146C8A8DABD7DAB5570C5F921A@TY0PR02MB6831.apcprd02.prod.outlook.com>
Accept-Language: en-US, zh-TW
Content-Language: zh-TW
X-MS-Has-Attach: yes
Content-Type: multipart/mixed;
	boundary="_002_b667a988687e42b8934aad21556cbd08realtekcom_"
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

--_002_b667a988687e42b8934aad21556cbd08realtekcom_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

// please reply in plain text mode.

From: ju jb <jujb233@outlook.com> wrote:
> Hi Ping-Ke,
> I tested the attached patch (entity_recalc list fix) together with your
> previous forbid-BA patch. Result: the rtw89_core_free_sta_pending_forbid_=
ba ()
> soft lockup is gone, but the rtw89_entity_recalc() hang still happens -- =
the
> new patch did not prevent the active_list loop on my machine.
>
> A note on the kernel version first: I initially tried on my current daily
> system (7.4.0), but with the firmware reverted to 0.27.138.1 the SER stor=
m=20
> did not reproduce on 7.4.0 at all (0 "SER catches", 0 "Hardware restart" =
in 3+
> minutes, 2 deauth cycles OK). Comparing 7.3.7 and 7.4.0 rtw89 sources, 7.=
4.0
> changed the LPS logic: rtw89_recalc_lps() now skips > NL80211_IFTYPE_P2P_=
DEVICE
> vifs and no longer checks the MCC entity mode, and rtw89_track_work()retu=
rns
> early when rtw89_chanctx_paused(). (Also neither of the two patches is in
> 7.4.0.) So I switched to 7.3.11 (still the old LPS logic; both patches ap=
ply
> cleanly) to reproduce the same environment as before.
> Setup
>
> *	Lenovo Legion Y7000P IRX9, RTL8852CE 10ec:c852 / 17aa:5852
> *	NixOS 27.05, kernel 7.3.11 (linuxPackages_7_3), with both patches:
> o	1) "wifi: rtw89: ser: clean up pending forbid BA if any when core=20
> start"
> 2) your 2026-12-28 test patch for rtw89_entity_recalc (entity_init /
> add_interface / util.h)
> Verified in the running module: rtw89_core_start contains the forbid_ba_l=
ist
> cleanup under ba_lock; rtw89_entity_init grew 48 -> 72 asm lines with the
> list_del_init loop; rtw89_ops_add_interface 150 -> 162 lines.
> *	Firmware forced to v0.27.138.1 (3e6fe838); power-save/ASPM params at
> o	defaults (disable_ps_mode=3DN, disable_aspm_l1=3DN, disable_aspm_l1ss=
=3DN,
> disable_clkreq=3DN)
> *	kernel.hung_task_timeout_secs=3D30 (so the blocked-task reports and blo=
cker
> o	stack are printed quickly; my previous trace was lost because I reboote=
d
> before the default 122 s timeout)
> Result
> *	SER storm reproduced as expected: 137 "SER catches" / 65 "Hardware > re=
start"
> o	in 7.5 minutes.
> *	Patch1 holds: no soft lockup, no RCU stall, and no stack in
> o	rtw89_core_free_sta_pending_forbid_ba() during the whole boot. (In > a =
first
> 7.3.11 run with both patches I did 5 deauth/reconnect cycles over ~37 min
> without any lockup; then the 6th cycle hung -- see below. This instrument=
ed
> run hung on the 3rd cycle.)
> *	Patch2 does NOT prevent the hang. After the 3rd deauth (13:55:54),
> o	NetworkManager got stuck in rtw89_entity_recalc():
> task:NetworkManager state:R pid:1278
> Call Trace:
> rtw89_entity_recalc+0x207/0x560 [rtw89_core]
> rtw89_set_channel+0x46/0xd0 [rtw89_core]
> rtw89_chanctx_proceed+0x2a/0xa0 [rtw89_core]
> rtw89_hw_scan_abort+0x69/0x90 [rtw89_core]
> (__pfx_rtw89_hw_scan_complete_cb)
> ieee80211_scan_cancel+0x142/0x1f0 [mac80211]
> ieee80211_do_stop+0x997/0xb00 [mac80211]
> ieee80211_stop+0x6f/0x100 [mac80211]
> __dev_close_many -> __dev_change_flags -> netif_change_flags
> -> do_setlink -> rtnl_newlink -> rtnetlink_rcv_msg
> Later samples: rtw89_entity_recalc+0x1eb and +0x219 (same active_list
> traversal loop).
> It holds the wiphy mutex; kworker (cfg80211_rfkill_poll), kworker
> (cfg80211_wiphy_work), wpa_supplicant (nl80211_pre_doit), cups-browsed an=
d
> the addrconf worker all blocked on it. Again no soft lockup/RCU stall
> (the task is R and yields to timer interrupts); after ~5 min I rebooted v=
ia
> SysRq.
>
> *	Difference from the previous hang: last time it was
> o	cfg80211_wiphy_work -> rtw89_mac_c2h_scanofld_rsp -> > rtw89_hw_scan_co=
mplete
> -> ... -> rtw89_entity_recalc; this time it is NetworkManager doing
> "ip link set wlp8s0 down" (rtnl path) -> ieee80211_do_stop ->
> ieee80211_scan_cancel -> rtw89_hw_scan_abort -> rtw89_chanctx_proceed ->
> rtw89_set_channel -> rtw89_entity_recalc. Both end in the same
> list_for_each_entry(role, &mgnt->active_list, mgnt_entry) loop.
> Possible remaining path (speculation, please check)
> rtw89_ops_remove_interface() does not remove rtwvif->mgnt_entry from
> mgnt->active_list (it only list_del_init(&rtwvif->list)). mac80211's
> ieee80211_do_stop() calls drv_remove_interface() and then immediately
> memsets vif->drv_priv to zero ("Clear private driver data to prevent reus=
e";
> net/mac80211/iface.c). rtw89 stores rtwvif in vif->drv_priv. If mgnt_entr=
y > is
> still linked in active_list at that point (e.g. unassign_vif_chanctx was =
not
> called, or its list_del_init was skipped), the memset zeroes
> mgnt_entry.next/prev while active_list still points to it. On the next
> add_interface, rtw89_list_need_init() sees NULL and INIT_LIST_HEAD()s a n=
ode
> that is still reachable from active_list -> self-loop -> the infinite loo=
p > in
> rtw89_entity_recalc(). That would explain why the guarded init in patch2
> still ends up self-linking the node. I could not prove it from logs alone=
.
> Questions
>
> 1.	Does the above match your understanding? If so, would you make
> 1.	remove_interface unconditionally list_del_init() rtwvif->mgnt_entry (o=
r
> otherwise stop relying on next/prev !=3D NULL in add_interface)?
> 2.	I can test a new patch; I still have the 7.3.11 build recipe (and can =
go
> 1.	back to 7.3.7 if you prefer the original kernel).
> 3.	I am back on 7.4.0 + good firmware (0.27.138.3) for daily use. The 7.4=
.0
> 1.	no-storm behavior might be useful to know on the firmware side too.
> Attached is an excerpt with the hung-task reports and the NetworkManager
> stack (154 lines). Full kernel log of that boot is ~19k lines; I can send=
 it
> on request.
>

Please revert patch2 and apply and test attached patch3.=20

If it still doesn't work, please share log (including continual SER at leas=
t)
with below debug mask enabled:

RTW89_DBG_CHAN=20
RTW89_DBG_STATE=20
RTW89_DBG_SER

Ping-Ke



--_002_b667a988687e42b8934aad21556cbd08realtekcom_
Content-Type: application/octet-stream;
	name="20261230_00_patch3_entity_recalc.patch"
Content-Description: 20261230_00_patch3_entity_recalc.patch
Content-Disposition: attachment;
	filename="20261230_00_patch3_entity_recalc.patch"; size=2536;
	creation-date="Wed, 30 Dec 2026 00:54:56 GMT";
	modification-date="Wed, 30 Dec 2026 00:52:08 GMT"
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
c3MvcmVhbHRlay9ydHc4OS9tYWM4MDIxMS5jCmluZGV4IGFlYTA2MjcyYjEwNC4uY2Y1MDc1NjY2
NmI1IDEwMDY0NAotLS0gYS9kcml2ZXJzL25ldC93aXJlbGVzcy9yZWFsdGVrL3J0dzg5L21hYzgw
MjExLmMKKysrIGIvZHJpdmVycy9uZXQvd2lyZWxlc3MvcmVhbHRlay9ydHc4OS9tYWM4MDIxMS5j
CkBAIC0yMjQsOCArMjI0LDEyIEBAIHN0YXRpYyBpbnQgcnR3ODlfb3BzX2FkZF9pbnRlcmZhY2Uo
c3RydWN0IGllZWU4MDIxMV9odyAqaHcsCiAKIAlpZiAoIXJ0dzg5X3J0d3ZpZl9pbl9saXN0KHJ0
d2RldiwgcnR3dmlmKSkgewogCQlsaXN0X2FkZF90YWlsKCZydHd2aWYtPmxpc3QsICZydHdkZXYt
PnJ0d3ZpZnNfbGlzdCk7Ci0JCUlOSVRfTElTVF9IRUFEKCZydHd2aWYtPm1nbnRfZW50cnkpOwog
CQlJTklUX0xJU1RfSEVBRCgmcnR3dmlmLT5kbGlua19wb29sKTsKKworCQlpZiAocnR3ODlfbGlz
dF9uZWVkX2luaXQoJnJ0d3ZpZi0+bWdudF9lbnRyeSkpCisJCQlJTklUX0xJU1RfSEVBRCgmcnR3
dmlmLT5tZ250X2VudHJ5KTsKKwkJZWxzZQorCQkJbGlzdF9kZWxfaW5pdCgmcnR3dmlmLT5tZ250
X2VudHJ5KTsKIAl9CiAKIAlldGhlcl9hZGRyX2NvcHkocnR3dmlmLT5tYWNfYWRkciwgdmlmLT5h
ZGRyKTsKQEAgLTI5MSw2ICsyOTUsNyBAQCBzdGF0aWMgdm9pZCBydHc4OV9vcHNfcmVtb3ZlX2lu
dGVyZmFjZShzdHJ1Y3QgaWVlZTgwMjExX2h3ICpodywKIAlydHc4OV92aWZfdW5zZXRfbGluayhy
dHd2aWYsIFJUVzg5X1ZJRl9JRExFX0xJTktfSUQpOwogCiBib3R0b206CisJbGlzdF9kZWxfaW5p
dCgmcnR3dmlmLT5tZ250X2VudHJ5KTsgLyogZm9yIGNvcm5lciBjYXNlcyAqLwogCWxpc3RfZGVs
X2luaXQoJnJ0d3ZpZi0+bGlzdCk7CiAJcnR3ODlfY29yZV9yZWxlYXNlX2JpdF9tYXAocnR3ZGV2
LT5od19wb3J0LCBwb3J0KTsKIAlydHc4OV9yZWxlYXNlX21hY19pZChydHdkZXYsIG1hY2lkKTsK
ZGlmZiAtLWdpdCBhL2RyaXZlcnMvbmV0L3dpcmVsZXNzL3JlYWx0ZWsvcnR3ODkvdXRpbC5oIGIv
ZHJpdmVycy9uZXQvd2lyZWxlc3MvcmVhbHRlay9ydHc4OS91dGlsLmgKaW5kZXggMDhhOWI5ODc4
NmQxLi44Njg5ZmY2OWEyYzEgMTAwNjQ0Ci0tLSBhL2RyaXZlcnMvbmV0L3dpcmVsZXNzL3JlYWx0
ZWsvcnR3ODkvdXRpbC5oCisrKyBiL2RyaXZlcnMvbmV0L3dpcmVsZXNzL3JlYWx0ZWsvcnR3ODkv
dXRpbC5oCkBAIC01MSw2ICs1MSwxMiBAQCBzdGF0aWMgaW5saW5lIGJvb2wgcnR3ODlfcnR3dmlm
X2luX2xpc3Qoc3RydWN0IHJ0dzg5X2RldiAqcnR3ZGV2LAogCXJldHVybiBmYWxzZTsKIH0KIAor
LyogbmV4dCAmIHByZXYgc2hvdWxkIGJlIE5VTEwgb3Igbm9uLU5VTEwgdG9nZXRoZXIgaWYgbGlz
dCBpc24ndCBjb3JydXB0ZWQgKi8KK3N0YXRpYyBpbmxpbmUgYm9vbCBydHc4OV9saXN0X25lZWRf
aW5pdChzdHJ1Y3QgbGlzdF9oZWFkICpsaXN0KQoreworCXJldHVybiAhbGlzdC0+bmV4dCB8fCAh
bGlzdC0+cHJldjsKK30KKwogLyogVGhlIHJlc3VsdCBvZiBuZWdhdGl2ZSBkaXZpZGVuZCBhbmQg
cG9zaXRpdmUgZGl2aXNvciBpcyB1bmRlZmluZWQsIGJ1dCBpdAogICogc2hvdWxkIGJlIG9uZSBj
YXNlIG9mIHJvdW5kLWRvd24gb3Igcm91bmQtdXAuIFNvLCBtYWtlIGl0IHJvdW5kLWRvd24gaWYg
dGhlCiAgKiByZXN1bHQgaXMgcm91bmQtdXAuCg==

--_002_b667a988687e42b8934aad21556cbd08realtekcom_--
