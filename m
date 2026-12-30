Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636800;
	b=0KKRO3h2fftx14STJ8hUhx1uDXO7eOsuypFAeprpRSFLN8Q4UvJWyHLOcamihnj22akO
	 3NL+AIj7FkIq71dSlCK7fUbexAXvxoK4Z4UCAnsoQ78rWqQqG4FCo2nScor5S1KwDviSV
	 bvQN+Yy0YJobJKd4pzMWbqQxDA8xld7qFTLDmQ88OzftzCBRec21kCC24fwGcQ7Nyw7eN
	 y4Zb5/I1n1kz2shHtyKCrVCOc07Bl0Mu1WlFKXlannKSZJ5bjL7ZeROjFTXQql3nAp14S
	 ehbDCxVZuG6apB/3hYRZmneij0MwS1Hg3JIa4A8kvGr04Oq/o3kPBE0BZer4cGOz3MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636800;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wZpzzXwrf2JPJeWkl2ov74FCMrrIsqmvr/gA9VnPbFo=;
	b=e8GmNCgO/HBSLerAMRteDCvs6XGD8ZwYt8RH59/EfUEXDYotb4XdDqZoYPel5iIyllLH
	 3kYaKbxLv0ZG5HlTv1AzKahaL1+dIFTwbYHx5q+YhBDVmnnNQene46/QK/8LmUA4vrUZZ
	 /HSQ3ttuR/7p0zg86P0XZ12EWCL7v3LogGwq4zqB7nBtkDdqNvNyGA6/z5wq6j8EMWTKE
	 mAhAYvDZZyyRWcGF4+z3lqQtybIySNZRxco8v7NAwO+3FoPq4cwRa4H1pNOBCV7mp+AOQ
	 TO0xBzeA1pAeUT2RIBNhC7PTObhTPu/FofHEv0vsBJT9ipW3yQuzzkZaqH2Y3baaXyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BU00AUbh;
	arc=none smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 967C1606A685
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 13:19:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 967C1606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BU00AUbh
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-732d3364b75so4091585eaf.3
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 05:19:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798636798; x=1799241598; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wZpzzXwrf2JPJeWkl2ov74FCMrrIsqmvr/gA9VnPbFo=;
        b=BU00AUbhA8lZjQFxABZfjglEFp+BNkJraxq2+uDU39si8OnMZbVA1mr6yR76Qh7NDg
         +Ww/2jvY2GVE/QO/Fm2g0awjgPXBH1eFFUXXHbo+y90jPAhHrlkgBXv0ULE7B7z+LCT5
         Oig3dbc1DXWsE2CirLqqbMTHSbOk5s7xQ6QE8iCYkqJAMMv2iSZgIxKIVBmfncI0diE3
         7/l0xmEWdB6JeCvnW1VT9KE1vHm+YnpvO4Sj+JT/NKmKiC68vxvpkCtDgGJUkyIYisob
         7SJUeH0KDneRpxV4GnhhLcpo8sB0C4GLGvTcTVVgliP2kN9lJnvM8qhWOVCuJwRw86AW
         jl6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798636798; x=1799241598;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wZpzzXwrf2JPJeWkl2ov74FCMrrIsqmvr/gA9VnPbFo=;
        b=E5HWwHDGCmFRxqWmVly4fnoDMW53huYKxIVXTT4f3dfltds/TWu0o4oxrGvmC9ans7
         RF7FLrX/t/LbG/IWM3Cd54IdvliO92J1ZDRQDH/5WaSZMWMuu5kzVlLqv1gFmy9ehPW7
         vgvu1LpFMTCFxAMGLjDMv/U2ASZqiA16ivn2sUJ059u3f+f8b6weZnVbWfEkTzfwI5tX
         qKk2UMfO41hP14O7Tnvid69Y18ImUmI7UzfPv9PePwGYSvQpQiceZb8+lNEusq6I8uW1
         3P/k8NHsLVEyLDlvRlBKVOH1SHS7rQh852eTGDqrS04+haxllHH3mMBjt61yHZlrf/AE
         d8zQ==
X-Forwarded-Encrypted: i=1; AL+hErFFutEfJd31434UgPef0dYJwN0KiYJLazY5JHJ74zz7Zg881YL3zh5P5gD7WBBFwNlFPX5rre0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFyuJlG5ZMDKC0MM8InW7o2lsnIHgbRcF1mEtY4yb7kz05vo/WJ
	sguMbQHf2WnIRMcRaRaWY473+0jgwDg9+67sET9tCQ08lKmywP6rxnAx
X-Gm-Gg: AZFdTZd+yTsyupZFfPMqZ5nRWYq8Dqg2RCvDWD+9j+04CICveti66/H3tHUy42bBWvN
	5U6O98Jf86MKw1RYD3yTsZu4hPY5xFAhL1u7m/k+SOgpWhmcQs7d8SczVNueo5L8QSReX7r2Yug
	iN2sn+GMhmEkCTWMH9I9pd7M6SXy0b9yH5sYnHCoWDNKgW8lstP4paQy5JN5/QdBu7mH2zOeCCv
	prJozoWXzBZLfrJjTcw+3Alk7nBH0CftIjmw0J71K9wngfJCbJdvTMHSyHx1poFTu3mg/uhg0VN
	QrA4djlZOexH94BOXxmstI3AJaOKttHr52B6X3UOCn2Qqlr3uZo3y1rr+BsFY8G5sLaIZwfGtoX
	COeXgDfGfrMXWBBklPGW9MhSKaLCIqrXIxxfDDj5NYrib6b5wXLYzerGKDQZ6UZmZ/O0dAuCctq
	PNqMr2j4YI3Y049GIZ1vSyY6+rdehkgS4VgdzVxtwzT0C4Cg7EcJmmOPrbYCC7iZ2VR6fapOoj7
	o1DuLCf/XWoKniuRgXcDME4ktzouhWU6WXkLRkhADO3/D1siGrhwmf/bhs1fRU4m8B/cUq6DWOA
	e3MBANfmVojQcROIvPZ9nTEhXK2aMCXO6te/aQaGcfgqD8QDtrP8+3HFGkiMN/faWGxzWWC1q9T
	DlDA4P8d7JUEKTf4cZ18=
X-Received: by 2002:a05:6820:2906:b0:71b:f012:5ad3 with SMTP id 006d021491bc7-73ac6678cc0mr21848224eaf.54.1798636797870;
        Wed, 30 Dec 2026 05:19:57 -0800 (PST)
Received: from archlinux.lan ([136.34.156.120])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5220f0d9bc2sm18162458fac.8.2026.12.30.05.19.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:19:56 -0800 (PST)
From: Danish Khateeb <danishkhateeb03@gmail.com>
To: Willem de Bruijn <willemb@google.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Gal Pressman <gal@nvidia.com>,
	Dragos Tatulea <dtatulea@nvidia.com>,
	Alice Mikityanska <alice.kernel@fastmail.im>,
	Alexander Duyck <alexanderduyck@fb.com>,
	Daniel Zahka <daniel.zahka@gmail.com>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Phan Son <sonunix@gmail.com>,
	kernel-team@meta.com,
	netdev@vger.kernel.org,
	intel-wired-lan@lists.osuosl.org,
	regressions@lists.linux.dev,
	Danish Khateeb <danishkhateeb03@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net v4] udp: gso: Fix checksums of tunneled GSO_PARTIAL packets
Date: Wed, 30 Dec 2026 07:19:54 -0600
Message-ID: <20261230131954.127319-1-danishkhateeb03@gmail.com>
X-Mailer: git-send-email 2.56.1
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

UDP GSO packets sent through a tunnel such as VXLAN can arrive with a
wrong checksum and get dropped. The reporter sees this with QUIC from a
VM on a host with an ixgbe NIC.

The tunnel code and the drivers expect the checksum of a GSO_PARTIAL skb
to cover the whole skb, like for TCP. Since the commits below it only
covers one segment. Intel NICs and fbnic then send a wrong inner
checksum. For NICs that calculate that one themselves, the outer
checksum is wrong.

Cover the whole skb again, and use skb->len for the old length, since
uh->len can be the length of one segment if the skb was segmented
before. In that case, __skb_udp_tunnel_segment() can still get the outer
checksum wrong. That is a separate problem, which this doesn't fix.

Only GSO_PARTIAL needs uh->len to be one segment, so go back to the full
length for other GSO skbs. mpnic relies on the changed checksum, so
adjust it too.

Fixes: 5f17ae0f595a ("udp: gso: Fix handling checksum in __udp_gso_segment")
Fixes: 78effd896eee ("udp: Fix UDP length on last GSO_PARTIAL segment")
Reported-by: Phan Son <sonunix@gmail.com>
Closes: https://lore.kernel.org/netdev/CAMTpurBvr-ebHNMB-KF_JD9O2sWL6ydvoqB45uVw8cfZcA4eRA@mail.gmail.com/
Cc: stable@vger.kernel.org # 7.3.x and older: 335a0378a755: net: gso: clear the GSO state of the last output segment
Tested-by: Phan Son <sonunix@gmail.com> # ixgbe X520, port to 7.0.14
Reviewed-by: Gal Pressman <gal@nvidia.com>
Tested-by: Gal Pressman <gal@nvidia.com>
Reviewed-by: Alexander Duyck <alexanderduyck@fb.com> # mpnic and fbnic
Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
---

Notes:
    v4:
    - Don't cut UDP lengths over 64K to 16 bits: make newlen an unsigned int
      and use udp_set_len(). Found by Sashiko.
    - Commit message: don't claim to fix nested tunnels, and mention the
      remaining outer checksum problem.
    - Fix the order of the variables (Gal).
    - Add the tags from Gal and Alexander. The rest of the code is unchanged.
    
    v3: https://lore.kernel.org/netdev/20261227035219.91079-1-danishkhateeb03@gmail.com/
    - List 335a0378a755 in the stable tag. With this patch but without that
      commit, the short last packet gets the length of a full segment. 7.3.y
      and older don't have it. Found by Phan Son.
    
    v2: https://lore.kernel.org/netdev/20261226032603.36997-1-danishkhateeb03@gmail.com/
    - Always use skb->len for the old length, as suggested by Gal.
    - Only set uh->len to one segment with GSO_PARTIAL. v1 broke the checksums
      of packets that are split because of their frag_list and then segmented
      again in software. Found by Sashiko.
    
    v1: https://lore.kernel.org/netdev/20261224105826.501365-1-danishkhateeb03@gmail.com/
    
    About the netdev bot's review of v3:
    
    - Outer checksum: VXLAN packets that a device passes on after GSO_PARTIAL,
      and that are then segmented again in software, still have a wrong one,
      with and without this patch. I only saw that with a test driver. The bot
      names bnxt VF representors, and from the code that looks right, but I
      can't test it. It needs its own fix.
    - Nested tunnels: VXLAN in VXLAN over veth works with this patch on net, and
      on 7.3.11 with 335a0378a755. On 7.0.14, Son still saw 750 of 825 packets
      dropped, as many as without it. I don't know why.
    - Over 64K: inet_gso_segment() and ipv6_gso_segment() cut the IP length the
      same way, so such packets still don't get through. I only get them from a
      test module.
    
    Tested on net with KASAN and an emulated igb. Of 2490 UDP GSO packets over
    VXLAN, GRE, or VXLAN in VXLAN over veth, 120 arrive without this patch, and
    all with it. TCP over VXLAN and plain UDP still work, and udpgso.sh passes.
    The inner checksum that the TSO functions of ixgbe, i40e, ice, fbnic and
    mpnic prepare is correct in all five.
    
    The tunnel tests give the same results on 7.3.11 with 335a0378a755.
    
    The mpnic part is only needed since its UDP segmentation offload was added
    (6617d7ba6ea8), so stable kernels don't need it. I can send the backports.
    
    An LLM was used to help with this patch.

 drivers/net/ethernet/meta/mpnic/mpnic_txrx.c |  7 +++--
 net/ipv4/udp_offload.c                       | 28 ++++++++++++++------
 2 files changed, 23 insertions(+), 12 deletions(-)

diff --git a/drivers/net/ethernet/meta/mpnic/mpnic_txrx.c b/drivers/net/ethernet/meta/mpnic/mpnic_txrx.c
index c5b606e39090..b3ec16421b80 100644
--- a/drivers/net/ethernet/meta/mpnic/mpnic_txrx.c
+++ b/drivers/net/ethernet/meta/mpnic/mpnic_txrx.c
@@ -255,26 +255,25 @@ mpnic_tx_lso(struct mpnic_ring *ring, struct sk_buff *skb, __le64 *meta,
 	struct skb_shared_info *shinfo;
 	unsigned int l4len, hdrlen;
 	unsigned char *l4hdr;
+	__be16 payload_len;
 
 	if (skb_cow_head(skb, 0))
 		return true;
 
 	shinfo = skb_shinfo(skb);
 	l4hdr = skb_checksum_start(skb);
+	payload_len = cpu_to_be16(skb->len - skb_checksum_start_offset(skb));
 
 	if (hdrs->l4_type == MPNIC_TWD_L4_TYPE_TCP) {
 		struct tcphdr *tcph = (struct tcphdr *)l4hdr;
-		__be16 payload_len;
 
 		l4len = __tcp_hdrlen(tcph);
-		payload_len = cpu_to_be16(skb->len -
-					  skb_checksum_start_offset(skb));
 		csum_replace_by_diff(&tcph->check, (__force __wsum)payload_len);
 	} else {
 		struct udphdr *udph = (struct udphdr *)l4hdr;
 
 		l4len = sizeof(*udph);
-		csum_replace_by_diff(&udph->check, (__force __wsum)udph->len);
+		csum_replace_by_diff(&udph->check, (__force __wsum)payload_len);
 	}
 
 	*meta |= cpu_to_le64(FIELD_PREP(MPNIC_TWD_L4_HLEN, l4len / 4) |
diff --git a/net/ipv4/udp_offload.c b/net/ipv4/udp_offload.c
index 8c77f6f95fb1..590c5643a78e 100644
--- a/net/ipv4/udp_offload.c
+++ b/net/ipv4/udp_offload.c
@@ -483,13 +483,13 @@ struct sk_buff *__udp_gso_segment(struct sk_buff *gso_skb,
 {
 	struct sock *sk = gso_skb->sk;
 	unsigned int sum_truesize = 0;
+	unsigned int mss, len, newlen;
 	struct sk_buff *segs, *seg;
 	struct udphdr *uh;
-	unsigned int mss;
 	bool copy_dtor;
+	__wsum partial;
 	__sum16 check;
 	int ret = 0;
-	u16 newlen;
 
 	mss = skb_shinfo(gso_skb)->gso_size;
 	if (gso_skb->len <= sizeof(*uh) + mss)
@@ -545,6 +545,12 @@ struct sk_buff *__udp_gso_segment(struct sk_buff *gso_skb,
 						  ip_hdr(gso_skb)->daddr, 0);
 	}
 
+	/* The checksum covers the whole skb, but after GSO_PARTIAL, uh->len is
+	 * the length of one segment.
+	 */
+	partial = csum_sub(csum_unfold(udp_hdr(gso_skb)->check),
+			   (__force __wsum)htonl(gso_skb->len));
+
 	skb_pull(gso_skb, sizeof(*uh));
 
 	/* clear destructor to avoid skb_segment assigning it to tail */
@@ -573,7 +579,12 @@ struct sk_buff *__udp_gso_segment(struct sk_buff *gso_skb,
 
 	/* compute checksum adjustment based on old length versus new */
 	newlen = sizeof(*uh) + mss;
-	check = csum16_add(csum16_sub(uh->check, uh->len), htons(newlen));
+	if (skb_is_gso(segs))
+		mss *= skb_shinfo(segs)->gso_segs;
+	len = sizeof(*uh) + mss;
+	if (!(skb_shinfo(segs)->gso_type & SKB_GSO_PARTIAL))
+		newlen = len;
+	check = ~csum_fold(csum_add(partial, (__force __wsum)htonl(len)));
 
 	for (;;) {
 		if (copy_dtor) {
@@ -585,7 +596,7 @@ struct sk_buff *__udp_gso_segment(struct sk_buff *gso_skb,
 		if (!seg->next)
 			break;
 
-		udp_set_len_short(uh, newlen);
+		udp_set_len(uh, newlen);
 		uh->check = check;
 
 		if (seg->ip_summed == CHECKSUM_PARTIAL)
@@ -601,11 +612,12 @@ struct sk_buff *__udp_gso_segment(struct sk_buff *gso_skb,
 	/* Unless skb fits perfectly as GSO_PARTIAL, the trailing
 	 * segment may not be full MSS, account for that in the checksum
 	 */
-	if (!skb_is_gso(seg))
-		newlen = skb_tail_pointer(seg) - skb_transport_header(seg) + seg->data_len;
-	check = csum16_add(csum16_sub(uh->check, uh->len), htons(newlen));
+	len = skb_tail_pointer(seg) - skb_transport_header(seg) + seg->data_len;
+	if (!(skb_shinfo(seg)->gso_type & SKB_GSO_PARTIAL))
+		newlen = len;
+	check = ~csum_fold(csum_add(partial, (__force __wsum)htonl(len)));
 
-	udp_set_len_short(uh, newlen);
+	udp_set_len(uh, newlen);
 	uh->check = check;
 
 	if (seg->ip_summed == CHECKSUM_PARTIAL)

base-commit: a522a9955927556602df5ed2d8be68cd72531f16
-- 
2.56.1

