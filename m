Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796212403;
	b=tkRB+e/jVM20g7z6JHCzWDWRp7DOI4FBrEi5BLVhT/QVhLHimbzIZWwgUkIbTA226Prb
	 MErW3Xsg8dTySQ9ur4bmAZqBMmomT4F1K5AXabQnTJ4rY8StoGVTj0D7wkg4WgJV0wa5B
	 8P7sG9kqm9cHZaPJvI3x6uVoUYxHyBFi3S65/SwX184QNizijGTHaoSAR2VjcyutPLoKM
	 7T6D76MMYvDH0vLJ7iV7IueIh9C3zkZ0wgqxX2jnO2ats8DwJgJQXFVVT1OfLYU2f8ggk
	 b2tJGRB04OhN7wXrFAkcwJSlxQY2oEHQmq+32V1dPnit+ONIeDdwHoTW91chdg7vkHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796212403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bFGKTfyta+B1pPpyYjqL5ibAn0E5cw19X7nDrYeJDek=;
	b=aOfGDqgTIzPJ+zUBH3lALSgcXBxRl/dCPl88l9LS8FNGYUo6gYFc8dMhmUC9xF299ab8
	 FnSJSbqzq0C0+ccE5NnuAHoHSlEtT4M5j4RkVLG7gdMOlNPjbOe40Y5BEuzTvx+BTFN3K
	 js/H+Ib7PL0c8xAfzkHwWiEgdbOibONe4w9QGlzKlxFcgOmxcb+NrJ2v/Li9g3mVxP9ZO
	 G3dXuhtGGnFXSVsBNq82f+0q85uoLMZbVHHEoXG1W1nkn9inFhuJKhA4iYuRecDqSWi08
	 6Hdy/MzOy036Eex+mi1fbTiCc6dx4dPUCI64qIVZlegoKYvPJKtCX3x1/DfH2eo4V2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JbP62cFU;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1521A606A31A
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 11:53:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1521A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JbP62cFU
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8b66d1a08ccso8983370b3a.1
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 03:53:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796212402; x=1796817202; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bFGKTfyta+B1pPpyYjqL5ibAn0E5cw19X7nDrYeJDek=;
        b=JbP62cFUw4x0Ie30sPMHtSC9N7TvMUfKSLY85vHdvKxmGnoEmR1PYOuY+YtggP0/el
         pTu1V8nEp2dmGzjmXcJxtAWrwhSBOHa6Bw+ap0b3gmwD92MDwHSE1DcVpZxcQtQuaw5I
         FH/uaqQ/id4kMcTwXIV+C0PvWXTGUBVyqPAhIsuOPfRcN7t/lLxSHMclF6U5Tay6XzCS
         HfrkvE4caGmmmd/UrR6Mfc/LGOdOQT3SS/npsSkhIRYFWeQsAUuwNAwd667yx4PLe+pK
         owUe5+3sGis921hyvbtSNFfCpCFXcvKlD+F/Rx7zscqXTBanBVqjXSsfaQ7dkR1lu5nH
         rdgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796212402; x=1796817202;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bFGKTfyta+B1pPpyYjqL5ibAn0E5cw19X7nDrYeJDek=;
        b=npkCP3Knalm9EA0fOuxLoTbY7b4LIvOdhJdXsxKdbUSKoREm73NJkrSOV9D5m3LEvL
         Zfp4V/5cDJe63EYsfODl9ihMRmicbITToUmxSMHsRKJdo9+EvffzoMALYOoNFOF10zaP
         oZE/kmzQrAvpv7d4XM1ROEckssvNYiVAdTJs1Ue7UrlM7+XXfBT7ZjIp1wFO4PA2TXme
         jPjlhrkazga5tH6XiaIPd7jwiHBrJ0UKiFKhbgmobT2QOrsPjA3+0i5424AbG8mTYtn7
         oLmkWUROitrvROYBhTRNB3r7jt8jNuY4Pl+zKnoKqCW0NWvXsbKtuAam/zPS0ert7dcV
         u/0g==
X-Forwarded-Encrypted: i=1; AL+hErGNiqas1bC7qo1Tfcfk1koKXrukW5NzcnwtyAIcdMfMfx995EoDvwmCrZrCOAhkuQiRw+hngmo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/RpepQd8IPp6WnNhFhp701LpEs4H6doDfpY6OjuhGnomg2P47U
	e+XixEmKhBCAyjfIbP1tqqlTIVqUc+HgtIsCaNCdopudj2by2AwWImGk
X-Gm-Gg: AZFdTZe0MBWj7hiMXUNaL8fWFpsnl0bRNeTLyKsir+Cmoma/3x8xEb4AgJ7NAVLxgqv
	ExkhmKT810IkQNRsWtS06uXvP5zqieF8X1G6amPk3mbSQR9+aKxxZgL3P11ViT8nYqx/pdr+U6s
	wlT+431PaF/wpn8zm60GBmsHjv2pABJQMGfbcrIIDxl2gyPV+pbZgqOdLyIuYxRAkRcfZdzT0Bk
	U6o0VT8pGE2DhNO/NegMRahrdkemx/ABpyQhb95pV49c/JsK5E5ih67W1YiUZn4jjmX/Fa5V50e
	gaE7ktr64MgPmTrkrufCE5z8iYeJQh1XDUjrEiCCXKqvlL3hLr/iwRvwHBpg4Xv6ZNvvETgsRFV
	xMHHH3W3ssR7Mur5j5AKc2jIIg5tb0Q/7PyTNmr32Aha+gm9O/QSJxGrNW+GTENjuX78m2RDBJi
	0GvDOAr/ZsH6n+KtYNNLI59mXGq3QTx+ZrQl7DubhojkPT66+aAlHKaYyXVh8wpoTAK7ZpC/LxK
	YPs74ikL6yTZ3m8G6Yrj+8E7KOpy2NhrVykyWr/PLqfXvG8bGjtQjC0O8W4lFPiXC+hJxKKbZtE
	7zVjLwnnxvJHCu0jmteOAwlz1OqR/6YjKFXU999dvpMlO1YCwEz4Npb4ERovvRyX9GXYVW3XDng
	=
X-Received: by 2002:a05:6a00:410f:b0:89e:71df:d6da with SMTP id d2e1a72fcca58-8c8796a7bbcmr35794628b3a.5.1796212402091;
        Wed, 02 Dec 2026 03:53:22 -0800 (PST)
Received: from JIAPENGLIN-MC0.tencent.com ([43.132.141.24])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87343fe6csm22092546b3a.37.2026.12.02.03.53.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 03:53:21 -0800 (PST)
From: Lin Jiapeng <ljp1205831794@gmail.com>
To: dsahern@kernel.org,
	idosch@nvidia.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	aconole@redhat.com,
	echaudro@redhat.com,
	i.maximets@ovn.org,
	netdev@vger.kernel.org
Cc: Lin Jiapeng <jiapenglin@tencent.com>,
	Paulos Yibelo <habte.yibelo@gmail.com>,
	TencentOS Corvus AI <corvus@tencent.com>
Subject: [PATCH net v2] ipv4: validate header geometry before fragmentation
Date: Wed,  2 Dec 2026 19:51:32 +0800
Message-ID: <20261202115307.47810-1-ljp1205831794@gmail.com>
X-Mailer: git-send-email 2.55.0
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Lin Jiapeng <jiapenglin@tencent.com>

Commit 6785011f8b16 ("ipv4: validate checksum_start before completing
checksum") added a checksum-start check before skb_checksum_help(), but
did not validate the IPv4 header it reads. TencentOS Corvus AI found an
OVS fragmentation BUG with a PUSH_MPLS/TRUNC reproducer, and review of
the first fix identified related checksum-order and network-offset cases.

That fix was incomplete. ip_do_fragment() completes CHECKSUM_PARTIAL
before validating the fixed header or IHL, while its fragment helpers
require skb->data to point to a complete linear IPv4 header. OVS
prepare_frag() can also copy and pull more L2 bytes than remain after
TRUNC. The resulting state->left underflow makes ip_frag_next() copy
beyond the logical linear header and then hit BUG(). The enabled 
detector configuration records the failing path:
  kernel BUG at net/ipv4/ip_output.c:725
  Oops: invalid opcode: 0000 [#1] SMP KASAN NOPTI
  RIP: 0010:ip_frag_next+0xa70/0xb10
  Call Trace:
   ip_do_fragment+0xdf0/0x1a30
   do_output+0x33c/0x5c0
   do_execute_actions+0x5d8e/0x76d0
   ovs_packet_cmd_execute+0xd57/0x14b0
  Kernel panic - not syncing: Fatal exception in interrupt

Validate the network offset, fixed header and IHL before checksum
completion, retain the validated header length, and reload iph after the
checksum helper. In OVS, reject negative or unpullable L2 offsets before
prepare_frag() copies or pulls them. Valid packets continue through the
existing checksum and fragmentation paths.

Reproduce with CONFIG_USER_NS, CONFIG_NET_NS, CONFIG_OPENVSWITCH and
CONFIG_MPLS enabled. An unprivileged process creates a user+network
namespace, gains CAP_NET_ADMIN only there, creates an OVS datapath, and
executes a 60-byte IPv4 frame with PUSH_MPLS x4, TRUNC(45), OUTPUT and
MRU=28. Boot with oops=panic panic=1 panic_on_warn=1; no race is
required. The unfixed kernel panics in ip_frag_next(), while the fixed
kernel drops the malformed packet and still fragments plain IPv4 with
TRUNC(45) and MRU=28.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Suggested-by: Paulos Yibelo <habte.yibelo@gmail.com>
Reported-by: TencentOS Corvus AI <corvus@tencent.com>
Signed-off-by: Lin Jiapeng <jiapenglin@tencent.com>
---

v1 -> v2:
- validate the fixed IPv4 header and IHL before CHECKSUM_PARTIAL
- require skb->data == skb_network_header() for the fragment helpers
- reload iph after skb_checksum_help()
- reject invalid OVS L2 geometry before prepare_frag()
- describe the pre-BUG read and remove the incorrect KASAN dependency
- include the panic/oops call trace for localization
- credit Paulos Yibelo with Suggested-by

v1: https://lore.kernel.org/netdev/20261126064445.57665-1-ljp1205831794@gmail.com/

base-commit: 0d39bf81267861742b80d5f1c52e8a63e9ca0ca1

 net/ipv4/ip_output.c      | 27 +++++++++++++++++++--------
 net/openvswitch/actions.c |  7 +++++++
 2 files changed, 26 insertions(+), 8 deletions(-)

diff --git a/net/ipv4/ip_output.c b/net/ipv4/ip_output.c
index d42d776af273..365b9c8b9c9b 100644
--- a/net/ipv4/ip_output.c
+++ b/net/ipv4/ip_output.c
@@ -770,21 +770,33 @@ int ip_do_fragment(struct net *net, struct sock *sk, struct sk_buff *skb,
 	struct ip_frag_state state;
 	int err = 0;
 
-	/* for offloaded checksums cleanup checksum before fragmentation */
+	/*
+	 * Point into the IP datagram header. The fragmentation helpers use
+	 * skb->data as the header base, so reject any other network offset.
+	 */
+	if (unlikely(skb_network_offset(skb) != 0 ||
+		     skb_headlen(skb) < sizeof(struct iphdr))) {
+		err = -EINVAL;
+		goto fail;
+	}
+
+	iph = ip_hdr(skb);
+	hlen = iph->ihl * 4;
+	if (unlikely(hlen < sizeof(*iph) || hlen > skb_headlen(skb))) {
+		err = -EINVAL;
+		goto fail;
+	}
+
+	/* Complete offloaded checksums only after validating the IP header. */
 	if (skb->ip_summed == CHECKSUM_PARTIAL) {
 		err = ip_check_csum_start(skb);
 		if (!err)
 			err = skb_checksum_help(skb);
 		if (err)
 			goto fail;
+		iph = ip_hdr(skb);
 	}
 
-	/*
-	 *	Point into the IP datagram header.
-	 */
-
-	iph = ip_hdr(skb);
-
 	mtu = ip_skb_dst_mtu(sk, skb);
 	if (IPCB(skb)->frag_max_size && IPCB(skb)->frag_max_size < mtu)
 		mtu = IPCB(skb)->frag_max_size;
@@ -793,7 +805,6 @@ int ip_do_fragment(struct net *net, struct sock *sk, struct sk_buff *skb,
 	 *	Setup starting values.
 	 */
 
-	hlen = iph->ihl * 4;
 	if (mtu < hlen + 8) {
 		err = -EMSGSIZE;
 		goto fail;
diff --git a/net/openvswitch/actions.c b/net/openvswitch/actions.c
index 7691f262294d..b65304bb5ab8 100644
--- a/net/openvswitch/actions.c
+++ b/net/openvswitch/actions.c
@@ -818,6 +818,13 @@ static void ovs_fragment(struct net *net, struct vport *vport,
 		goto err;
 	}
 
+	if (skb_network_offset(skb) < 0 ||
+	    skb_network_offset(skb) > skb_headlen(skb)) {
+		OVS_NLERR(1, "Invalid L2 header length for fragmentation");
+		kfree_skb_reason(skb, SKB_DROP_REASON_PKT_TOO_SMALL);
+		return;
+	}
+
 	if (key->eth.type == htons(ETH_P_IP)) {
 		struct rtable ovs_rt = { 0 };
 		unsigned long orig_dst;
