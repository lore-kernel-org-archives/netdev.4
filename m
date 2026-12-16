Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797412189;
	b=y89u/dzQt4wwGV8i6ZZO5cCemYjDG01g+SUbPLpIFWJsB1yvRbL0Bu7YEXhSfsdSYITG
	 Y1YfVK3jK3+XBUpHR5R73ZxGdNm24jV8FLfH7bEvxxd3o5KtbUSeLcwKw1ZPiTmsOy6jt
	 D3fmGI1oW/ikfcBYDPbT6lc2tld/uY0G+uMa2UrmA2cO5tvWuce06TEsXaiCPRVflsVeO
	 1xw9Lgf1RU4aBW3UAAwRmjD7Ktq9EWR6q5EWSca24MJQfTHGCWgNbeAxNkZNXZcuTkYy2
	 ysYmG9C4w0sOhXQEfvksFQI35NTFINlm9uYOsuswdWtlY+DbxbnWtEXoo4TYFuNyt6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412189;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Type:X-Change-ID:
	 Content-Transfer-Encoding;
	bh=IrSsMD2Hs9fQNH7DDO5xigWd3V1Tb3H32DBOucBLxcU=;
	b=YVfFgafzYXnn6jIFyOk850+5H7P0BW99YLXjiunH8SErM35BMVsy9DTcdTaGff/mb305
	 DTminaDX83XBeHXK+egJ8NaDEXIBYFJwCurLMTX6nci6STFnJl9BkNpz/3kZFzAqBuJSf
	 sEkvi+cYblsYx40+8OkXYxQs54w1KI003FlHB07Hc7kvHVkk96EGISKV0Dk8kQlwHgVGk
	 s2zehaGHKVvtwNlcP82Uq1mAZNS7KCIy1ySlxd8EipuFPCs6MGXlpsa7MEBhCVeQ/abXq
	 r8UIhLiml8Avdg9qXK06vKGnoVU5LFzLXg6t29s4pR48honCLZ/9tbp2T5wBoTnGCJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=fO5z7OuM;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=wzjsdiPP;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCD77606A31F
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 09:09:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCD77606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=fO5z7OuM;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=wzjsdiPP
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797412185;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=IrSsMD2Hs9fQNH7DDO5xigWd3V1Tb3H32DBOucBLxcU=;
	b=fO5z7OuMUkM/ARgQI71TSCNrho0tPnUZd2LMctR6j3Mhvwn/9pa181BnBRUh5yROIit1Wi
	n7wgXM599M+YlMbL+fBsZnwE+MUMgW51xwrHX71WP/2oUDnzQ21HxRHKG9+WaE0l+4/kd6
	j9p4G42DQc8+TS0DeOdfDviEfqRke19umaZKcCaRXYvjV93qq2zPcnrLc4WrP6RJHpZMHj
	xRVDKCqYhL970MNUt9oRvP/Cfuze7fgnjzlIDmCp0pdRkNJNzAC/GDFyTJwfbBblubLBeL
	0F2E+62jMP72Q8cKyX6XJvsfGPJM2dXZvCfAkB2WNadYoeih0UXbnQX9ZXBbYw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797412185;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=IrSsMD2Hs9fQNH7DDO5xigWd3V1Tb3H32DBOucBLxcU=;
	b=wzjsdiPPDq8PdbU1FBMV/1itoMCnnlmkXtEH+agO+g7bBB1Fl0/wed0xZ+W8Wa1x8ReK7K
	LGXzVt97eY064AAw==
To: netdev@vger.kernel.org
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	"(JC), Jayachandran" <j-rameshbabu@ti.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Danish Anwar <danishanwar@ti.com>,
	Daolin Qiu <d-qiu@ti.com>,
	"David S. Miller" <davem@davemloft.net>,
	Felix Maurer <fmaurer@redhat.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Neelima Muralidharan <neelima@ti.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Praneeth Bajjuri <praneeth@ti.com>,
	Pratheesh Gangadhar TK <pratheesh@ti.com>,
	Richard Cochran <richardcochran@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Daniel Machon <daniel.machon@microchip.com>,
	Eric Dumazet <edumazet@kernel.org>
Subject: [PATCH net-next v16 0/8] hsr: Allow to send packets on specific port and pass the timestamp
Date: Wed, 16 Dec 2026 10:09:09 +0100
Message-ID: <20261216-hsr_ptp-v16-0-4e49015e0e14@linutronix.de>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Change-ID: 20260204-hsr_ptp-1f6380f1d35f
Content-Transfer-Encoding: quoted-printable

I am trying to extend linuxptp to support PTP over a HSR network.

This is the kernel side of the changes. In short PTP over HSR sends its
packets to a multicast address and every node needs to forward the PTP
packet (SYNC and FOLLOW-UP for instance) within the HSR ring.
In order to achieve this, the HSR stack must not duplicate and forward
the PTP packets as it would do with other packets. The delay caused by
the duplication and forwarding adds overhead which in turn makes the
timing information within the PTP packet inaccurate.
The PTP stack needs to forward the packets so it is aware of the delay
and can update the PTP packet (the FOLLOW-UP) accordingly to the delay.

My current approach is to open the slave devices (eth0/ eth1) from
userland in order to receive the PTP packets. Sending happens from the
hsr0 device. The actual packet has an inline header prepended of type
struct hsr_inline_header. The size of the header is equivalent to
ethhdr. The header has a type (h_proto) at the same position as ethhdr
and expects it to be ETH_P_1588 as this extra meta information is only
relevant for PTP packets. It makes no sense to send PTP packets via the
HSR interface because it gets duplicated and the timestamp information
is lost so this should not break anything. As an additional safe guard
there is a magic value at h_source position. The value has '0xaf' at the
most significant byte which makes the address a locally administered
multicast address.

The header passes two information from userland: On which slave port
the packet has to be sent and does the HSR stack need to prepend a
header or not.
hsr_inline_header::{has_hsr_header =3D 1, req_tx_port =3D HSR_INLINE_HDR_PO=
RT_A]=20
will send the packet on port PORT_A and it carries already a HSR tag.
hsr_inline_header::{has_hsr_header =3D 0, req_tx_port =3D HSR_INLINE_HDR_PO=
RT_B]=20
will send the packet on port PORT_B and add system's HSR tag.
The header is skipped so that the remaining stack sees the actual data
and can send it as requested.

The PRP packets are sent directly via the SLAVE interface. The standard
mandates not add a PRP trailer (PRP, redundancy control trailer) to PTP
packets. There is not really a reason to use hsr interface.

HSR hardware offloading is optional. The driver needs to know if the
operating mode is HSR or PRP. In PRP mode it needs to check the ether
type and for ETH_P_1588 it must not perform any offloading.
In HSR mode, for ether-type ETH_P_1588 there must be no offloading. If
the ether-type is ETH_P_HSR there must be no offloading if the
encapsulated protocol is ETH_P_1588.
Driver with offloading support enabled need to be updated to handle
these cases correctly. Also their firmware may need to be updated if
cut-through forwarding is supported. This is not part of the series.

This has been tested in a pure software environment and in an HW-assisted
environment where the HW is able to duplicate and deduplicate packets
but does not do it for PTP packets.
It has not been tested within an environment where the HW is able to
forward the PTP packet and correctly update the timing information.

---
v15=E2=80=A6v16: https://patch.msgid.link/20261210-hsr_ptp-v15-8-a18a18130a=
52@linutronix.de
- Add missing @ to members of struct hsr_inline_header to fixed
  kernel-doc
- In hsr_ptp_parse_header(), also drop ip_summed =3D=3D CHECKSUM_PARTIAL
  packets.

v14=E2=80=A6v15: https://patch.msgid.link/20261203-hsr_ptp-v14-0-1511ffd4c3=
62@linutronix.de
- Add a bit of documentation struct hsr_inline_header.
- In hsr_ptp_parse_header():
  - Reject PRP frames, GSO skbs and skbs without a socket.
  - Ensure the eth_type type is set to ETH_P_1588 (don't rely on
    skb->protocol
  - Make sure has_hsr_header is either 0 or 1
  - Use skb_pull_rcsum() to properly update the checksum
  - Use skb_reset_mac_header() after the pull so the MAC header points
    to the header after the inline header.
  - Use skb_reset_transport_header() so that the header does not point
    to an offset somewhere within the packet (after the pull)
- Drop the SKBTX_ANY_TSTAMP bits from tx_flags after a skb_clone() from
  skb which do socket associated.

v13=E2=80=A6v14: https://patch.msgid.link/20261130-hsr_ptp-v13-0-598326208f=
c5@linutronix.de
- Add a delay in hsr_ptp.sh after link set up, so that the asynchronous
  linkwatch work comes through (sashiko).
- Add BUILD_BUG_ON(HSR_PT_SLAVE_x !=3D HSR_INLINE_HDR_PORT_x) as safety
  guard that none re-orders the enum (sashiko).
- Include linux/hsr_ptp.h instead uapi/ (sashiko).

v12=E2=80=A6v13: https://patch.msgid.link/20261125-hsr_ptp-v12-0-9ddd2a73cb=
90@linutronix.de
- In hsr_ptp.sh, the explicit init of ns1-3 (in order to silence SC2154)
  led to not creating random namespaces at all. This is now reverted and
  shellcheck is told to ignore SC2154 instead.

v11=E2=80=A6v12: https://patch.msgid.link/20261120-hsr_ptp-v11-0-264c88f4f1=
d0@linutronix.de
- Added tools/include/uapi/linux/hsr_ptp.h to HSR entry in MAINTAINERS
- Initialized the ns1-3 variables in hsr_ptp.sh to avoid triggering
  SC2154. While at it, also dropped `ipv6' which is not used.
- Sashiko pointed out that hsr_ptp_parse_header() could accept frames
  from remote hosts "OVS or nft fwd/dup" forwards this untrusted
  traffic and it matches the custom header. While I still don't think it
  is a sane setup, checking for skb->sk does not cost much.

v10=E2=80=A6v11: https://patch.msgid.link/20261104-hsr_ptp-v10-8-2c4a38ad97=
3c@linutronix.de
- Moved uapi/linux/hsr_ptp.h to hsr_device where it is used.
- Moved inlines header parsing into its own function
  (hsr_ptp_parse_header())
- hsr_ptp_parse_header() now unconditionally does
  skb_reset_mac_header(). sahshiko keeps complaining about the
  conditional reset.

v9=E2=80=A6v10: https://patch.msgid.link/20261014-hsr_ptp-v9-0-2d20a2a0f816=
@linutronix.de
- A few patches got their commit description updated/ corrected as
  suggested by Daniel Machon.
- A few variables (local and uAPI) have been renamed to get alligned:
  - tx_port -> req_tx_port
  - hsr_hdr has_header has_foreign_header -> has_hsr_header
  Suggested by Daniel Machon.
- hsr_forward_do() got two comments updated to be more clear what it
  does. Suggested by Daniel Machon.
- sashiko
  - noticed that skb_cow_head() needs also be adjusted by the size of
    skb_metadata_len()
  - hsr_dev_xmit() verifies that __pad0 and __pad1 of the supplied
    hsr_inline_header is 0.
  - hsr_dev_xmit() does skb_reset_mac_header() if the MAC header was not
    yet set.
  - Earlier sashiko pointed out that #4 does not consider VLAN headers
    in hsr_handle_frame() while checking for PTP packets. I updated the
    commit message saying that I don't check/ ignore VLAN because I have
    no working setup and can't validate that the whole chain is working.
    Now sashiko pointed out that this is not true (not checking VLAN)
    because __netif_receive_skb_core() "unpacks" the VLAN header via
    skb_vlan_untag(). This looks correct so I removed that part from the
    commit message since it should the right thing here. However it is
    still not verified.
  - The selftest has been updated to verify that SRC-MAC and the HSR
    sequence number is the supplied one if the HSR header was supplied.

v8=E2=80=A6v9: https://patch.msgid.link/20261002-hsr_ptp-v8-0-60dabc07e554@=
linutronix.de
- Use skb_postpush_data_move() for the data move
- A few patches got their description updated so that the bot does
  hopefully not complain about a few things that are meant to be (such
  as skipping PRP).

v7=E2=80=A6v8: https://patch.msgid.link/20260928-hsr_ptp-v7-0-d55d304d9a7e@=
linutronix.de
- Use __u8 instead of uint8_t, add header file for in hsr_ptp.h
- Add header file to if_hsr.h for struct ethhdr
- Remove the inline keyword from hsr_ptp_test.c=20

v6=E2=80=A6v7: https://patch.msgid.link/20260923-hsr_ptp-v6-0-6ea07b3fb8a8@=
linutronix.de
- Change the logic in hsr_create_tagged_frame():
  - Don't update ->csum_start (the cloning takes care of this)
  - pskb_may_pull() does not need to include HSR_HLEN (it only copies
    'movelen')
  - Set network header to 'movelen' which takes VLAN into account
- Drop also PTP packets which were received on HSR_PT_INTERLINK (not
  just HSR A/B).
- Move include HSR header to include/uapi/linux/hsr_ptp.h, so it is also
  available in userland.
- selftests:
  - Add hsr_ptp.sh alphabetically ordered to the Makefile
  - Use "$0" in hsr_ptp.sh
  - Drop unnused arguments in open_socket()

v5=E2=80=A6v6: https://lore.kernel.org/r/20260527-hsr_ptp-v5-0-158a7633eac0=
@linutronix.de
- hsr_ptp_test: Let it wait up to 100ms for a packet. Otherwise it will
  complain if the recevied packet is not already in socket.
- Use TEST_GEN_PROGS instead TEST_GEN_FILES, the test can not run
  without additional arguments.
- Make the inline header mandatory for sending ETH_P_1588 packets via
  the HSR device.
- Use kfree_skb() instead kfree() for the skb.
- Rephrase the commit message saying that skb_clone() shares
  skb_shared_info and does not copy it.

v4=E2=80=A6v5: https://lore.kernel.org/r/20260508-hsr_ptp-v4-1-aa19aa7c6a71=
@linutronix.de
- Split the patch into smaller pieces
- Added a test for the added inline header (which signals the port while
  sending packets).
- Replaced __pskb_copy() with skb_clone() + skb_cow_head() in
  hsr_create_tagged_frame() to preserve timestamp request.

v3=E2=80=A6v4: https://lore.kernel.org/r/20260429-hsr_ptp-v3-1-afbf8f200f48=
@linutronix.de
- Removed skb extention. The information within HSR is passed via
  struct hsr_frame_info. Driver with HSR-offloading capabilities need to
  know the HSR mode (HSR or PRP) and parse the skb to decide what needs
  to be done (whether to send on both ports and if adding a header is
  needed).

v2=E2=80=A6v3: https://patch.msgid.link/20260309-hsr_ptp-v2-0-798262aad3a4@=
linutronix.de
- Remove af_packet changes entirely.
- Add an internal header to pass additional information for HSR-PTP
  packets.
- Remove PRP, userland will use slave devices directly.
- Drop all received PTP packets. Userland needs to use the slave device
  for RX.

v1=E2=80=A6v2: https://patch.msgid.link/20260204-hsr_ptp-v1-0-b421c69a77da@=
linutronix.de
- Added PRP support
- skb extention is used instead of extending struct skb_shared_info
- in af_packet
  - packet_sendmsg_spkt() is no longer extended
  - jump labels are used to avoid the overhead if there no socket that
    is using this HSR extension.

---
Sebastian Andrzej Siewior (8):
      hsr: Add header_ops::parse_protocol
      hsr: Use skb_clone() while adding the HSR header
      hsr: Add a magic header for sending PTP packets
      hsr: Drop received PTP packets
      hsr: Use the port and header information in hsr_forward_skb()
      hsr: Assign a socket for cloned skbs
      hsr: Move struct hsr_ethhdr to a global header
      selftests: hsr: Add test for the inline PTP header on HSR

 MAINTAINERS                                    |   2 +
 include/linux/if_hsr.h                         |   6 +
 include/uapi/linux/hsr_ptp.h                   |  36 ++
 net/hsr/hsr_device.c                           |  99 ++++-
 net/hsr/hsr_forward.c                          |  92 +++--
 net/hsr/hsr_forward.h                          |   3 +-
 net/hsr/hsr_framereg.h                         |   2 +
 net/hsr/hsr_main.h                             |   5 -
 net/hsr/hsr_slave.c                            |  34 +-
 tools/include/uapi/linux/hsr_ptp.h             |  36 ++
 tools/testing/selftests/net/hsr/.gitignore     |   1 +
 tools/testing/selftests/net/hsr/Makefile       |   5 +
 tools/testing/selftests/net/hsr/hsr_ptp.sh     | 113 ++++++
 tools/testing/selftests/net/hsr/hsr_ptp_test.c | 496 +++++++++++++++++++++=
++++
 14 files changed, 881 insertions(+), 49 deletions(-)
---
base-commit: c189fca927b9daba4e8520239454e925e27c1b85
change-id: 20260204-hsr_ptp-1f6380f1d35f

Best regards,
--=20=20
Sebastian Andrzej Siewior <bigeasy@linutronix.de>

