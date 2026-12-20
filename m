Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797728313;
	b=aKsKHfi/rN67OwLj6VHFoZZMpNT13vMwNfchDD5+PZV1B/artuPulw0IOl5MqR82KRfc
	 FX8zIPu0d8Wv41b+gCBHd1VjDXBO6UGkl7WtbZusbRM+yOgNU1AVkx3fTX8YX8hz+2o7e
	 dakSnT+AUo/X1arsHqdMR9p4d8RO2NW6R7UhdMh8kJ/B+f+ldVDoH2hB3y0eK43KBVXKH
	 8eht3oOxqdtcavY0Kpl7k5bEKmPuDnEvSQwE9LjNQH+/HHnsnSYu1+4daq/bvS3SqVu+y
	 S/BIDSBTSNsBIhf/11LXIS+6eq7ECJBUv3vk1PO+260eNj9AGLBxche2Q7QivILsOYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797728313;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=W77iX5x+snw2/duuCGmA7T6Wtfl5ekuGivTa1nlmYPU=;
	b=SLyKx+CiOnfYbcTQ7Nf8LRlJbI7ad40/2ZF8NZfYA2SnhlbXvpis/VuNgRbvwOD2mUuV
	 +Nlq3OBFFua4FQDw3LZyxhBCmsnikCWoxat8FXLOQN8cpLJR07xZdyY0WdN1Hfl1Noio0
	 gQcye4XYnqxOEFQeAZNvEhWxPdrHRIDbJI0EgZ7tqNdNKVd3knYlZXNMXKiJnY5ILW1YR
	 BPGmRolgdsrJQgjO5NooallT35BGsQzXGVzrskAyn3WAeNjbbTSJnDlQMAH95pUERiwPt
	 /0MwLgkh/67wYqVQSFKFWkeRNEOtWDRB+ON/gfbbyGmwY5dRQe1Zk7MSl1hEKaYxhSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MIj5V78N;
	arc=none smtp.remote-ip=209.85.219.70
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21077606A32F
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 00:58:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21077606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MIj5V78N
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-921286add9fso71486396d6.3
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 16:58:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797728312; x=1798333112; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=W77iX5x+snw2/duuCGmA7T6Wtfl5ekuGivTa1nlmYPU=;
        b=MIj5V78Nae50RPSFsV2xLPuNJi9teqoVqqNYl05GwpqkMlU8vhwR8MvCFMUWVPBbEP
         4ea9BIbDiS+guKaupUEOOSVoSZhN1RCpT0SA27vrvz+/238YkPjTwgUAkCmIxHv6MRrQ
         GWo5i3R9ySIxVhHqz+rBR4qaldWpp/IPyeo3EHrwunKNCUqGYzWPcE64BcSCqOAby6HZ
         +j10hxFMizc4y6DzQfiY6HBBEyNQtJ9hkQ8L2zxqAQ7lGf84IT/dA5uvspeyP5VOkMwU
         YGoIT6VjQCNcAdElxTn8jeGNK5pRdp/f0Y63wsY8uIkw0+QJT9OFwJ4ITofTHoSYTfk5
         9ouA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797728312; x=1798333112;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W77iX5x+snw2/duuCGmA7T6Wtfl5ekuGivTa1nlmYPU=;
        b=KfC2uZtV1VQDck725KILJlgPSQz5pQTpYrKFMvVliNHIflqerH1NPmd5McwSz1+j2w
         4TKBzz/2S1P2irzCLDJ2l+Zc3BFmVNm3ApAtnvGdo8x8rSgFqxjKLVZgZ6iznrPmnoXb
         P+7dFhDOWUjmcMEEq6NE7GNB2SCaKxZtbQYHmebZZ0ILn92G035V5tzA+tJm3A088h1A
         aElXjfnFstn+hqZS81qnTBzcuP02a+W6ccMyJQ8FJppDsTUXWj66iaDLrTj/kxPWWAcA
         bSiIclxEGvJNoxtwTAmZxxYi8mF0eqFTJ73z5KeVwdajSuRrA+R7Gn4+DIRaFj66l7ei
         IaXg==
X-Forwarded-Encrypted: i=1; AL+hErFrB8/YmW5PdkTXVnixisaqTvilNdlMZcpaeRUG74ctF1MMSXrgkfDNrkWsKFXXaDGzfpUSXFM=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7Il4XtSde29p/Pbqn9ptHo4nRB3TomvpUouLS8NCuUNtXOfg5
	2PtzElzHbFpGoZ/QbUf4fb1IxeGN8I+JxrzESYuf4rNG3PdPURG7g5V96gmCrdaK9Tokea5+n9s
	5Zqhi98QJLA==
X-Received: from qvbgv14.prod.google.com ([2002:a05:6214:262e:b0:924:3665:c8a1])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:226b:b0:923:eb8e:ac27
 with SMTP id 6a1803df08f44-9246eda4c4fmr49069846d6.39.1797728311825; Sat, 19
 Dec 2026 16:58:31 -0800 (PST)
Date: Sat, 19 Dec 2026 19:58:31 -0500
In-Reply-To: <20261216-hsr_ptp-v16-0-4e49015e0e14@linutronix.de>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216-hsr_ptp-v16-0-4e49015e0e14@linutronix.de>
Message-ID: <willemb.10e24349889e3@google.com>
Subject: Re: [PATCH net-next v16 0/8] hsr: Allow to send packets on specific
 port and pass the timestamp
From: Willem de Bruijn <willemb@google.com>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>, netdev@vger.kernel.org
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>, "(JC), Jayachandran" <j-rameshbabu@ti.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, Danish Anwar <danishanwar@ti.com>, Daolin Qiu <d-qiu@ti.com>, 
	"David S. Miller" <davem@davemloft.net>, Felix Maurer <fmaurer@redhat.com>, 
	Jakub Kicinski <kuba@kernel.org>, Neelima Muralidharan <neelima@ti.com>, Paolo Abeni <pabeni@redhat.com>, 
	Praneeth Bajjuri <praneeth@ti.com>, Pratheesh Gangadhar TK <pratheesh@ti.com>, 
	Richard Cochran <richardcochran@gmail.com>, Simon Horman <horms@kernel.org>, 
	Vignesh Raghavendra <vigneshr@ti.com>, Willem de Bruijn <willemdebruijn.kernel@gmail.com>, 
	Daniel Machon <daniel.machon@microchip.com>, Eric Dumazet <edumazet@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Sebastian Andrzej Siewior wrote:
> I am trying to extend linuxptp to support PTP over a HSR network.
>=20
> This is the kernel side of the changes. In short PTP over HSR sends its
> packets to a multicast address and every node needs to forward the PTP
> packet (SYNC and FOLLOW-UP for instance) within the HSR ring.
> In order to achieve this, the HSR stack must not duplicate and forward
> the PTP packets as it would do with other packets. The delay caused by
> the duplication and forwarding adds overhead which in turn makes the
> timing information within the PTP packet inaccurate.
> The PTP stack needs to forward the packets so it is aware of the delay
> and can update the PTP packet (the FOLLOW-UP) accordingly to the delay.
>=20
> My current approach is to open the slave devices (eth0/ eth1) from
> userland in order to receive the PTP packets. Sending happens from the
> hsr0 device. The actual packet has an inline header prepended of type
> struct hsr_inline_header. The size of the header is equivalent to
> ethhdr. The header has a type (h_proto) at the same position as ethhdr
> and expects it to be ETH_P_1588 as this extra meta information is only
> relevant for PTP packets. It makes no sense to send PTP packets via the
> HSR interface because it gets duplicated and the timestamp information
> is lost so this should not break anything. As an additional safe guard
> there is a magic value at h_source position. The value has '0xaf' at the
> most significant byte which makes the address a locally administered
> multicast address.
>=20
> The header passes two information from userland: On which slave port
> the packet has to be sent and does the HSR stack need to prepend a
> header or not.
> hsr_inline_header::{has_hsr_header =3D 1, req_tx_port =3D HSR_INLINE_HDR_=
PORT_A]=20
> will send the packet on port PORT_A and it carries already a HSR tag.
> hsr_inline_header::{has_hsr_header =3D 0, req_tx_port =3D HSR_INLINE_HDR_=
PORT_B]=20
> will send the packet on port PORT_B and add system's HSR tag.
> The header is skipped so that the remaining stack sees the actual data
> and can send it as requested.
>=20
> The PRP packets are sent directly via the SLAVE interface. The standard
> mandates not add a PRP trailer (PRP, redundancy control trailer) to PTP
> packets. There is not really a reason to use hsr interface.
>=20
> HSR hardware offloading is optional. The driver needs to know if the
> operating mode is HSR or PRP. In PRP mode it needs to check the ether
> type and for ETH_P_1588 it must not perform any offloading.
> In HSR mode, for ether-type ETH_P_1588 there must be no offloading. If
> the ether-type is ETH_P_HSR there must be no offloading if the
> encapsulated protocol is ETH_P_1588.
> Driver with offloading support enabled need to be updated to handle
> these cases correctly. Also their firmware may need to be updated if
> cut-through forwarding is supported. This is not part of the series.
>=20
> This has been tested in a pure software environment and in an HW-assisted
> environment where the HW is able to duplicate and deduplicate packets
> but does not do it for PTP packets.
> It has not been tested within an environment where the HW is able to
> forward the PTP packet and correctly update the timing information.
>=20
> ---
> v15=E2=80=A6v16: https://patch.msgid.link/20261210-hsr_ptp-v15-8-a18a1813=
0a52@linutronix.de
> - Add missing @ to members of struct hsr_inline_header to fixed
>   kernel-doc
> - In hsr_ptp_parse_header(), also drop ip_summed =3D=3D CHECKSUM_PARTIAL
>   packets.
>=20
> v14=E2=80=A6v15: https://patch.msgid.link/20261203-hsr_ptp-v14-0-1511ffd4=
c362@linutronix.de
> - Add a bit of documentation struct hsr_inline_header.
> - In hsr_ptp_parse_header():
>   - Reject PRP frames, GSO skbs and skbs without a socket.
>   - Ensure the eth_type type is set to ETH_P_1588 (don't rely on
>     skb->protocol
>   - Make sure has_hsr_header is either 0 or 1
>   - Use skb_pull_rcsum() to properly update the checksum
>   - Use skb_reset_mac_header() after the pull so the MAC header points
>     to the header after the inline header.
>   - Use skb_reset_transport_header() so that the header does not point
>     to an offset somewhere within the packet (after the pull)
> - Drop the SKBTX_ANY_TSTAMP bits from tx_flags after a skb_clone() from
>   skb which do socket associated.
>=20
> v13=E2=80=A6v14: https://patch.msgid.link/20261130-hsr_ptp-v13-0-59832620=
8fc5@linutronix.de
> - Add a delay in hsr_ptp.sh after link set up, so that the asynchronous
>   linkwatch work comes through (sashiko).
> - Add BUILD_BUG_ON(HSR_PT_SLAVE_x !=3D HSR_INLINE_HDR_PORT_x) as safety
>   guard that none re-orders the enum (sashiko).
> - Include linux/hsr_ptp.h instead uapi/ (sashiko).
>=20
> v12=E2=80=A6v13: https://patch.msgid.link/20261125-hsr_ptp-v12-0-9ddd2a73=
cb90@linutronix.de
> - In hsr_ptp.sh, the explicit init of ns1-3 (in order to silence SC2154)
>   led to not creating random namespaces at all. This is now reverted and
>   shellcheck is told to ignore SC2154 instead.
>=20
> v11=E2=80=A6v12: https://patch.msgid.link/20261120-hsr_ptp-v11-0-264c88f4=
f1d0@linutronix.de
> - Added tools/include/uapi/linux/hsr_ptp.h to HSR entry in MAINTAINERS
> - Initialized the ns1-3 variables in hsr_ptp.sh to avoid triggering
>   SC2154. While at it, also dropped `ipv6' which is not used.
> - Sashiko pointed out that hsr_ptp_parse_header() could accept frames
>   from remote hosts "OVS or nft fwd/dup" forwards this untrusted
>   traffic and it matches the custom header. While I still don't think it
>   is a sane setup, checking for skb->sk does not cost much.
>=20
> v10=E2=80=A6v11: https://patch.msgid.link/20261104-hsr_ptp-v10-8-2c4a38ad=
973c@linutronix.de
> - Moved uapi/linux/hsr_ptp.h to hsr_device where it is used.
> - Moved inlines header parsing into its own function
>   (hsr_ptp_parse_header())
> - hsr_ptp_parse_header() now unconditionally does
>   skb_reset_mac_header(). sahshiko keeps complaining about the
>   conditional reset.
>=20
> v9=E2=80=A6v10: https://patch.msgid.link/20261014-hsr_ptp-v9-0-2d20a2a0f8=
16@linutronix.de
> - A few patches got their commit description updated/ corrected as
>   suggested by Daniel Machon.
> - A few variables (local and uAPI) have been renamed to get alligned:
>   - tx_port -> req_tx_port
>   - hsr_hdr has_header has_foreign_header -> has_hsr_header
>   Suggested by Daniel Machon.
> - hsr_forward_do() got two comments updated to be more clear what it
>   does. Suggested by Daniel Machon.
> - sashiko
>   - noticed that skb_cow_head() needs also be adjusted by the size of
>     skb_metadata_len()
>   - hsr_dev_xmit() verifies that __pad0 and __pad1 of the supplied
>     hsr_inline_header is 0.
>   - hsr_dev_xmit() does skb_reset_mac_header() if the MAC header was not
>     yet set.
>   - Earlier sashiko pointed out that #4 does not consider VLAN headers
>     in hsr_handle_frame() while checking for PTP packets. I updated the
>     commit message saying that I don't check/ ignore VLAN because I have
>     no working setup and can't validate that the whole chain is working.
>     Now sashiko pointed out that this is not true (not checking VLAN)
>     because __netif_receive_skb_core() "unpacks" the VLAN header via
>     skb_vlan_untag(). This looks correct so I removed that part from the
>     commit message since it should the right thing here. However it is
>     still not verified.
>   - The selftest has been updated to verify that SRC-MAC and the HSR
>     sequence number is the supplied one if the HSR header was supplied.
>=20
> v8=E2=80=A6v9: https://patch.msgid.link/20261002-hsr_ptp-v8-0-60dabc07e55=
4@linutronix.de
> - Use skb_postpush_data_move() for the data move
> - A few patches got their description updated so that the bot does
>   hopefully not complain about a few things that are meant to be (such
>   as skipping PRP).
>=20
> v7=E2=80=A6v8: https://patch.msgid.link/20260928-hsr_ptp-v7-0-d55d304d9a7=
e@linutronix.de
> - Use __u8 instead of uint8_t, add header file for in hsr_ptp.h
> - Add header file to if_hsr.h for struct ethhdr
> - Remove the inline keyword from hsr_ptp_test.c=20
>=20
> v6=E2=80=A6v7: https://patch.msgid.link/20260923-hsr_ptp-v6-0-6ea07b3fb8a=
8@linutronix.de
> - Change the logic in hsr_create_tagged_frame():
>   - Don't update ->csum_start (the cloning takes care of this)
>   - pskb_may_pull() does not need to include HSR_HLEN (it only copies
>     'movelen')
>   - Set network header to 'movelen' which takes VLAN into account
> - Drop also PTP packets which were received on HSR_PT_INTERLINK (not
>   just HSR A/B).
> - Move include HSR header to include/uapi/linux/hsr_ptp.h, so it is also
>   available in userland.
> - selftests:
>   - Add hsr_ptp.sh alphabetically ordered to the Makefile
>   - Use "$0" in hsr_ptp.sh
>   - Drop unnused arguments in open_socket()
>=20
> v5=E2=80=A6v6: https://lore.kernel.org/r/20260527-hsr_ptp-v5-0-158a7633ea=
c0@linutronix.de
> - hsr_ptp_test: Let it wait up to 100ms for a packet. Otherwise it will
>   complain if the recevied packet is not already in socket.
> - Use TEST_GEN_PROGS instead TEST_GEN_FILES, the test can not run
>   without additional arguments.
> - Make the inline header mandatory for sending ETH_P_1588 packets via
>   the HSR device.
> - Use kfree_skb() instead kfree() for the skb.
> - Rephrase the commit message saying that skb_clone() shares
>   skb_shared_info and does not copy it.
>=20
> v4=E2=80=A6v5: https://lore.kernel.org/r/20260508-hsr_ptp-v4-1-aa19aa7c6a=
71@linutronix.de
> - Split the patch into smaller pieces
> - Added a test for the added inline header (which signals the port while
>   sending packets).
> - Replaced __pskb_copy() with skb_clone() + skb_cow_head() in
>   hsr_create_tagged_frame() to preserve timestamp request.
>=20
> v3=E2=80=A6v4: https://lore.kernel.org/r/20260429-hsr_ptp-v3-1-afbf8f200f=
48@linutronix.de
> - Removed skb extention. The information within HSR is passed via
>   struct hsr_frame_info. Driver with HSR-offloading capabilities need to
>   know the HSR mode (HSR or PRP) and parse the skb to decide what needs
>   to be done (whether to send on both ports and if adding a header is
>   needed).
>=20
> v2=E2=80=A6v3: https://patch.msgid.link/20260309-hsr_ptp-v2-0-798262aad3a=
4@linutronix.de
> - Remove af_packet changes entirely.
> - Add an internal header to pass additional information for HSR-PTP
>   packets.
> - Remove PRP, userland will use slave devices directly.
> - Drop all received PTP packets. Userland needs to use the slave device
>   for RX.
>=20
> v1=E2=80=A6v2: https://patch.msgid.link/20260204-hsr_ptp-v1-0-b421c69a77d=
a@linutronix.de
> - Added PRP support
> - skb extention is used instead of extending struct skb_shared_info
> - in af_packet
>   - packet_sendmsg_spkt() is no longer extended
>   - jump labels are used to avoid the overhead if there no socket that
>     is using this HSR extension.
>=20
> ---
> Sebastian Andrzej Siewior (8):
>       hsr: Add header_ops::parse_protocol
>       hsr: Use skb_clone() while adding the HSR header
>       hsr: Add a magic header for sending PTP packets
>       hsr: Drop received PTP packets
>       hsr: Use the port and header information in hsr_forward_skb()
>       hsr: Assign a socket for cloned skbs
>       hsr: Move struct hsr_ethhdr to a global header
>       selftests: hsr: Add test for the inline PTP header on HSR
>=20
>  MAINTAINERS                                    |   2 +
>  include/linux/if_hsr.h                         |   6 +
>  include/uapi/linux/hsr_ptp.h                   |  36 ++
>  net/hsr/hsr_device.c                           |  99 ++++-
>  net/hsr/hsr_forward.c                          |  92 +++--
>  net/hsr/hsr_forward.h                          |   3 +-
>  net/hsr/hsr_framereg.h                         |   2 +
>  net/hsr/hsr_main.h                             |   5 -
>  net/hsr/hsr_slave.c                            |  34 +-
>  tools/include/uapi/linux/hsr_ptp.h             |  36 ++
>  tools/testing/selftests/net/hsr/.gitignore     |   1 +
>  tools/testing/selftests/net/hsr/Makefile       |   5 +
>  tools/testing/selftests/net/hsr/hsr_ptp.sh     | 113 ++++++
>  tools/testing/selftests/net/hsr/hsr_ptp_test.c | 496 +++++++++++++++++++=
++++++
>  14 files changed, 881 insertions(+), 49 deletions(-)
> ---
> base-commit: c189fca927b9daba4e8520239454e925e27c1b85
> change-id: 20260204-hsr_ptp-1f6380f1d35f
>=20
> Best regards,
> -- =20
> Sebastian Andrzej Siewior <bigeasy@linutronix.de>
>=20

PTAL at the sashiko findings. They seem real, possible new with this
version. Notably modifying the skb_shinfo of a clone in patch 6.

pw-bot: cr

