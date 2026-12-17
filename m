Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.29
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518487;
	b=cCxs+M95xA50dyuQSb8Wu9UxXfUlk9P0qPT2BcFqyEj3Ohy+Ei3V6CLq7xHHokwN6Cuj
	 4SGcLnIl9UtdxOkbvS4IAh1vqL7VkQY4PtBXJM6diCXzzxI11gzD3jVar0VR4zV2F34ay
	 +4/yPYv/A5DpDgtgS4pJAZ55F9ooti4akM9DDjocZrOGol/UXoIEO2EI8kC9zYBTwRRmP
	 3pO5nSNpxcZI8FtZLvVWaZXb4mSwEr2yOot/F5J7Ky4bDRQLRAS3cXwbK6cHbgQ49kCyq
	 1C86lq3btrj9+MY7i4NPpZIYqWx0EspFiEiWk5yzqqf4xphQyIeaKHXw+JElfs6ckLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518487;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=HEOMJ8nVHj0AoIvED7eIGiD0pQsrXCOc736p5Z7gBlQ=;
	b=BDra23V3Y7MCdO3KdIROI32cNCbxT4j2eV10lTMLir0HWlY/GLIf5Oh4AFOCRWgupIvE
	 zFzbZ8QqwXvQjmS9mhocxVMOB2pOZvfVgnz0DUzl8vNveBzPnlP5fwIwnhHo2nFCZgZXR
	 UJxK2suBlq+nF6VtMQ3jNCf/E3Qp9CNMrA4CoNRfs3n0mI5g1qhB9znGioJeXiM45a5Ra
	 TjGq7PUeeuVNLp+1cjrjGqENZsHsfcriVZwkneSw/Du+5bGMY/hm4qpNlhETR3n2rHwHL
	 9YaCHBFhjKfYGPeuQHSDM559A3yubp9yAbrLVArryu2XI5CVUybrztF9FGiTl/e+B5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=b23bv664dvh2tbitn2ref76dly.protonmail2 header.b=Q99+rOtg;
	arc=none smtp.remote-ip=109.224.244.29
Received: from mail-24429.protonmail.ch (mail-24429.protonmail.ch [109.224.244.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FCD8606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 14:41:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FCD8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=b23bv664dvh2tbitn2ref76dly.protonmail2 header.b=Q99+rOtg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=b23bv664dvh2tbitn2ref76dly.protonmail2; t=1797518484;
	x=1797777684; bh=HEOMJ8nVHj0AoIvED7eIGiD0pQsrXCOc736p5Z7gBlQ=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=Q99+rOtgTASSCdFtfKDAjsPHHF2Xu8Hb4LQkdWMrMCRPYvJK4aSYWYum6PiBYaR8H
	 TKS2uo2R/HpBXz1LMRKd/2sAyDtcgbmW2ULBC3WwFsYr5aaAgxsiVtCNSkf8o1U78k
	 73jM7OWJdqaJFKrDgijIWlzhm8YGFDdx9GzfxikHISGqXx7pbNZSCvDPm2k162UYKq
	 3AoPsdhvlESjdMj8aeOtmVsIHXIBh3nGP55kB0nOU6ydudAz3WH+cdLawHqKYeMox+
	 xwQcJYegmwNVVPDlSYzuzBBLtJHwxbruL4vBLEvOr45aAMaom1JeaLAU0mWEo+jybw
	 w8r2EAF6tM6mA==
Date: Thu, 17 Dec 2026 14:41:20 +0000
To: Tony Nguyen <anthony.l.nguyen@intel.com>, Przemek Kitszel <przemyslaw.kitszel@intel.com>, Jacob Keller <jacob.e.keller@intel.com>
From: faycalbaklouti <uugzozefng@proton.me>
Cc: Alexander Lobakin <aleksander.lobakin@intel.com>, Maciej Fijalkowski <maciej.fijalkowski@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Yury Kylulin <yury.kylulin@intel.com>, Vinicius Costa Gomes <vinicius.gomes@intel.com>, intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org
Subject: [RFC PATCH iwl-net 1/2] igb: remove the MAC filters of a VF when the VF is reset
Message-ID: <179751846180.2053091.6310825663826132360@proton.me>
In-Reply-To: <179751846180.2053091.14346563811317698271@proton.me>
References: <179751846180.2053091.14346563811317698271@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: 0ec23f39b6ffb764c312f97e751cdf66399909fa
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

A VF can ask the PF for extra unicast MAC filters. When the VF is reset,
the PF resets the VLAN and multicast filters of the VF but keeps its
extra unicast filters. They stay in the receive address registers while
the VF is down, after its driver is unbound and after a function level
reset. They also keep their slots in the list that all VFs share. When
another driver binds the VF, possibly in another guest, it receives
frames for addresses it never asked for.

Remove the filters in igb_vf_reset(), as ixgbe_vf_reset_event() does.
igbvf adds its filters again each time it comes up, as it does for its
multicast addresses.

The PF rejects filter requests from an untrusted VF whose MAC the host
has set. Such a VF can still hold filters that it added while it was
trusted, or before the host set its MAC. It now loses them at its next
reset and can't add them again.

An AI code review found this. AI tools wrote this patch, the test
scripts and this message, and ran the tests. The tests confirmed the
bug on an unmodified kernel, without error injection, on the 82576 that
QEMU 8.2.2 emulates (-device igb). A filter that a VF had added stayed
in the receive address registers after the VF went down, after unbind
and after an FLR. With the VF passed through to a KVM guest, the next
guest given the same VF got the frames meant for the previous guest's
filters. With this patch the filters were gone in each case, and a VF
that went down and up had its filters again. No kernel selftest was
run, because none covers igb SR-IOV. Not tested on real hardware.

Fixes: 4827cc37796a ("igb/igbvf: Add VF MAC filter request capabilities")
---
AI agents wrote this patch, its message and the test scripts, and ran
the tests. Models of other families reviewed the patch and the message.
No person has reviewed or tested it. An AI agent can't certify the DCO,
so there is no Signed-off-by. Please review the patch, and take it over
under your own name if it looks right.

Models used: patch, test scripts and test runs by Claude Fable 5.2.
Models used: message, test runs and rebase by Claude Opus 5.5.
Models used: review by GPT 6.3 Astra, Gemini 4 Neon and Gemini 4 Carbon.
Written with AI assistance.

 drivers/net/ethernet/intel/igb/igb_main.c | 25 ++++++++++++++++-------
 1 file changed, 18 insertions(+), 7 deletions(-)

diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethern=
et/intel/igb/igb_main.c
index 4ad11a038367..a122a6d3e1ab 100644
--- a/drivers/net/ethernet/intel/igb/igb_main.c
+++ b/drivers/net/ethernet/intel/igb/igb_main.c
@@ -155,6 +155,7 @@ static void igb_set_default_mac_filter(struct igb_adapt=
er *);
 static int igb_uc_sync(struct net_device *, const unsigned char *);
 static int igb_uc_unsync(struct net_device *, const unsigned char *);
 static void igb_restore_vf_multicasts(struct igb_adapter *adapter);
+static void igb_clear_vf_mac_filters(struct igb_adapter *adapter, int vf);
 static int igb_ndo_set_vf_mac(struct net_device *netdev, int vf, u8 *mac);
 static int igb_ndo_set_vf_vlan(struct net_device *netdev,
 =09=09=09       int vf, u16 vlan, u8 qos, __be16 vlan_proto);
@@ -7797,6 +7798,9 @@ static inline void igb_vf_reset(struct igb_adapter *a=
dapter, u32 vf)
 =09/* reset multicast table array for vf */
 =09adapter->vf_data[vf].num_vf_mc_hashes =3D 0;
=20
+=09/* remove the MAC filters the vf asked for */
+=09igb_clear_vf_mac_filters(adapter, vf);
+
 =09/* Flush and reset the mta with the new values */
 =09igb_set_rx_mode(adapter->netdev);
 }
@@ -8057,6 +8061,19 @@ static int igb_uc_unsync(struct net_device *netdev, =
const unsigned char *addr)
 =09return 0;
 }
=20
+static void igb_clear_vf_mac_filters(struct igb_adapter *adapter, int vf)
+{
+=09struct vf_mac_filter *entry;
+
+=09list_for_each_entry(entry, &adapter->vf_macs.l, l) {
+=09=09if (entry->vf =3D=3D vf) {
+=09=09=09entry->vf =3D -1;
+=09=09=09entry->free =3D true;
+=09=09=09igb_del_mac_filter(adapter, entry->vf_mac, vf);
+=09=09}
+=09}
+}
+
 static int igb_set_vf_mac_filter(struct igb_adapter *adapter, const int vf=
,
 =09=09=09=09 const u32 info, const u8 *addr)
 {
@@ -8083,13 +8100,7 @@ static int igb_set_vf_mac_filter(struct igb_adapter =
*adapter, const int vf,
 =09switch (info) {
 =09case E1000_VF_MAC_FILTER_CLR:
 =09=09/* remove all unicast MAC filters related to the current VF */
-=09=09list_for_each_entry(entry, &adapter->vf_macs.l, l) {
-=09=09=09if (entry->vf =3D=3D vf) {
-=09=09=09=09entry->vf =3D -1;
-=09=09=09=09entry->free =3D true;
-=09=09=09=09igb_del_mac_filter(adapter, entry->vf_mac, vf);
-=09=09=09}
-=09=09}
+=09=09igb_clear_vf_mac_filters(adapter, vf);
 =09=09break;
 =09case E1000_VF_MAC_FILTER_ADD:
 =09=09/* try to find empty slot in the list */
--=20
2.43.0


