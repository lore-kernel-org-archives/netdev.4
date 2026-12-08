Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796750901;
	b=bJqVM1hOqMVZYyYZTqKB/L/cT3l7wjmPHLVYBow8nnPaEtMl8V22wLg2Q5eYBO9D1R+E
	 WfJzmFw/QmHrZ2CpPgVY5B4gst4AFuk6cTWnb1XKUx9tU8yfABYcZHKmYmdIutZ2Ymxi7
	 7dzukTzFOVGEmF4KxPjxYRiFiDxkQfbHrlI8tkuCo8HmkYOz/EeVUAn8QJOJ+MZM4IO6g
	 NagkjylKPVR9i0jQvvk+/BHsKL0xJPZ8ZKSmjIo79K7/fuEzumkeAS+Ja2ObWExLUtNVV
	 hln5HGQRAz+ePBmDxC6DKcg12jzGqEHv4B5mhivSLId9k7ahx5EPDLmRn6uVmIn3DpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750901;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=wwhvU1XuUJ/MQSd1AayJb75vkbFIhi97H81rdbRvT6c=;
	b=FZs39IQ1aSGC2yTZDZsbEH/yjYf2V/i53TqcJ+oEH+SnhH1DL5EFhgSoKJh4jc5HdC5Z
	 qKmUnse6EcZIMsC1/eRlMkNuNwz2Mun+FojZ9xs19IrDjiOe322xqybizSkhfaL5nYtmI
	 Z6rHiP8/gxdFB2baldFayS4/Gf9Abpoi5zIhSD4ioZ9BmjVEWc5JxKFK2ZMmCjF7W2r0X
	 nWb/NiJgTwl7Z5kG0XCRudcW+lCNMvMMCq1wL/yyNtmr+7JXqUuI9ALsmrhzEvKSZERy4
	 N7T/V9MGicyl5nBd48Bd0RZX29eJBUkRsHDGK8ZEK46ByMMrfLDzyaJ9YRqTf+qfJAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jannau.net;
	spf=pass smtp.mailfrom=jannau.net;
	dkim=pass header.d=jannau.net header.i=@jannau.net header.a=rsa-sha256 header.s=fm2 header.b=mklTWe7L;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=RI69a97o;
	arc=none smtp.remote-ip=202.12.124.158
Received: from fhigh-b7-smtp.messagingengine.com (fhigh-b7-smtp.messagingengine.com [202.12.124.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6AFB606A688
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 17:28:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6AFB606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jannau.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jannau.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jannau.net header.i=@jannau.net header.a=rsa-sha256 header.s=fm2 header.b=mklTWe7L;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=RI69a97o
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 779717A0313
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 12:28:20 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-01.internal (MEProxy); Tue, 08 Dec 2026 12:28:20 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jannau.net; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796750899;
	 x=1796837299; bh=wwhvU1XuUJ/MQSd1AayJb75vkbFIhi97H81rdbRvT6c=; b=
	mklTWe7LiaFFVQRjhJBtYeFTHcrp3sA3+4xuan8wIk9Vyc7TD6IY/ITaEhC84zlB
	0y7KIsJ/KMt22Cq9lCnWG9cSZbQmF1zmf+0XSmDNDy0Y/CEWfffw8CT1k1fRxnZQ
	IuGxUSUt3CUbhPIKT5HW6iQZJ8Pgqfjg/z2J5ego1GCjyDsnOSHW04b4aTqc1ZVp
	09anG12VdDP26O4+2n8VpZ8DMj/L2ibMmEXwJ5P3Dgkoq8LydFA5r6CQUIVI1xv+
	ibPnYtTQ+gQloEWkt6bkj1gwdhWWnlz8lTJaIsYQuo7mYe3ULLTauqAC8C90F1a3
	4epQneGgy7jnw6lK13nUEg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796750899; x=
	1796837299; bh=wwhvU1XuUJ/MQSd1AayJb75vkbFIhi97H81rdbRvT6c=; b=R
	I69a97oFj6Yn+mVQNy7YY2ZMKtlTak7iuG5jyZBI9FXKeoHsoD4Vxe+iTWhzBXuD
	uISq7us0tHpusdy5+mqrFud77M5CngsWrDcjCo7aPRas8rojgDKb2Br3vkCI67qR
	oLLf25zHnyn+fqzGjPcTkm/4SNTSBHYu6dmVk68svgGyBV4LVJDIfVDbwKxyzzYa
	m9OtNvjOhSoA06Hw3RoD0qSBkPNa6h5mKD0DgPart/wvYlWhfgSPsDZwXz40Uyr4
	mLcwQb/Tdq22ECYEtc4aqNzki3xD/uGtxJPfHHOdNNDVSFnSXXncAasvslI3GusX
	qAEU0SBHYmTkdR3DQu3gw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=jannau.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796750899; d=jannau.net;
	mf=PGpAamFubmF1Lm5ldD4=; rt=PG5ldGRldkB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:A4lba9itRpKDk8HsaL8XL+7Cmtyvm/UaWR17pyDDIIbSsV5
	Tmi/9kkLs++EX/gNh7LrgxqZ14KWLB4tkz7GlOnn2ZfQSx0R+pZYA9btQqIBWq/Q
	jC7rKhL4+Jyjc5kDIZpfIvFyDJwWXjoX9FQLjrJWKDwGt7fB8dMC2s7JKuKcFjQl
	TZrRhO59S672KJFx/VzPX1nDaxHWkhNORjMQKDniWByXCM2w47dzPHHduEmr/jIg
	h0JPpUsAP48dMjU6qyCXdembC1QJMiIOs7mJKR1UURM+fQhoQkhcBdXPv4hVfHc2
	bIvU9bUWREZtdZzcEOFgcUR1ifJttTz/fZa5bbQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:68vn9XUoEspBwosE8m/LABT0IP40CHHg4ifbOdCkxYc=:0j0fE3iQcE3zVTDpJlmX/Xdy4602lPSvulx0wcmb0VE=;
X-ME-Sender: <xms:Mz4Ya3rtuGHMRXm2z3OfgnB2z1l1onRk_FAZQ5xTWbsb5CtZPDeUug>
    <xme:Mz4Ya3owk1JtNC8xH1XmDgj4BWOWBpuLVPu5e7p9eWo8lCLQrp_cEVZVhQ_3UeNj_
    oQl7h20DIluoOzPQOvPQx2udh5Q9k6dc4QKLKu__exbVkB2Pk6guvYg>
X-ME-Received: <xmr:Mz4Ya_CocXYCvw49D5YnN2kXRp7gkTRSne1K5-zdVDor_GV0p90pqTLjO-xHFQasClOuKbw67c5olkwKzFb2jd4Zta7ZA5wjC5K->
X-ME-Proxy-Cause: dmFkZTGjjQMBcxG1+ftBUNBrhrwfRKrv8LfH3gtUpyWhj13dVj3AOHMVEeEF9h1QN9UaOI
    r/S5mi1GBG9TP9SOL3XuIGg5OdvHCp9j1lE07VpDnJVOZ2evlh4d7zmfX9a5G4AeM2F0HS
    neaqbRZ0BT+TDsCCExrsRSuQt/f0vGEZtB/GPLKNJF6Mz+/EiEZxEYmOaxHcysihOH4I/K
    oRvppnk5NQh8qPJyyXVh+LFgzj8Fq/T2kVL5YaVl7lsIuZOIzCo9BkVy8/OciDY58fx1fx
    ngphOF1hs88mr2nS+7e6Q8J4pH8EkLLCwdy21PApSuggo0NR48l0o2QSdiHoihFz905pUG
    3Z5t8aZfEPDcrTvgqxUgq8VBwhQ1wfGeCp0L+RihTL6AWQhQB7ZU8cvxasNrld9teCwb9G
    bj3O4YxoVfe3ZejPcm+D8CFDMHrSSLj1pEHI3zg7ZlGwmJiNOT8+vBYMmF5z9jfJAsGF/Y
    h8fksHB3jA2xPlLiaxbw6cAMy4Hvcd8YK3xelkw4Ts9Ys9uUA9p2RQZ0oatwoD46dsfvZT
    YUQ1gPgJqKLXMlyciWqxjllXPSmCGRR/JCSgtgnxIh9YqQ/K97IMxo3XBzkwlxx7qZaP4b
    SS8u+zUp/l7fIMkZeM3m7mtEe8k2qbJjefaCat6ZE4QirakuR8sjVWTnbNnA
X-ME-Proxy: <xmx:Mz4Ya9ue3itIId2UL6m_L1E4SDDrBuTG-uYrjl7yQuyFTvq4VxSn3w>
    <xmx:Mz4Ya2In4ZUmx1pwGJczOZcutCvAJyuJauGqVeUs90nbLIFD_OlqGQ>
    <xmx:Mz4Ya8ZWEMdmu5A3x1oqQtRHZkgAGx3K8lccwYnVmbAkCOqymZFnHw>
    <xmx:Mz4YawAawRkc2i3F2_KxEUtBC00ZvBpUVPtMNfq5B7lS5jCNOMF81w>
    <xmx:Mz4Ya7mJ_f_NZcqFmlU7dHBfC3JPLsBkeB4YoRO07uM3z0HgPQ00NSU3>
Feedback-ID: i47b949f6:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 12:28:18 -0500 (EST)
From: Janne Grunau <j@jannau.net>
Date: Tue, 08 Dec 2026 18:28:00 +0100
Subject: [PATCH v5 3/3] net: atlantic: AQC113: Fix
 hw_atl2_hw_packet_filter_set for L2 filter base index > 0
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-net-atlantic-aq113-apple-l2-filter-slots-v5-3-0eba42c741ed@jannau.net>
References: <20261208-net-atlantic-aq113-apple-l2-filter-slots-v5-0-0eba42c741ed@jannau.net>
In-Reply-To: <20261208-net-atlantic-aq113-apple-l2-filter-slots-v5-0-0eba42c741ed@jannau.net>
To: Sukhdeep Singh <sukhdeeps@marvell.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Janne Grunau <j@jannau.net>, stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=4965; i=j@jannau.net;
 s=yk2025; h=from:subject:message-id;
 bh=0j0fE3iQcE3zVTDpJlmX/Xdy4602lPSvulx0wcmb0VE=;
 b=owGbwMvMwCW2UNrmdq9+ahrjabUkhmwJO1XlLpvwupOcO8rsRHkW9fleir7wsuzsnTuyfwUed
 RxfZWbZUcrCIMbFICumyJKk/bKDYXWNYkztgzCYOaxMIEMYuDgFYCI5IYwMtyQ7Iq8Iri3vuq6S
 a7dQajPb/nUr3I4710+6WhtcdW8TJyPDJVlu7fdR4Rt0phbO0Vwjveb5pfjAa8FHN9e7T8teY6f
 GDQA=
X-Developer-Key: i=j@jannau.net; a=openpgp;
 fpr=8B336A6BE4E5695E89B8532B81E806F586338419

hw_atl2_hw_packet_filter_set() wraps hw_atl_b0_hw_packet_filter_set()
which has no concept of `l2_filters_base_index` and enables/disables
filters from `HW_ATL_B0_MAC_MIN` (1) to `HW_ATL_B0_MAC_MAX` (33). After
commit 6c1ca112a6e4 ("net: atlantic: fix AQC113 HW init: ART, L2 filter
slot, MAC address") this may result in disabling filters set in
hw_atl2.c including the l2 filter for the MAC address.
When `l2_filters_base_index` is much larger than 0 (like 9 on AQC113s
used in Apple silicon Macs) this results in all network traffic filtered
out.

Factor the multicast filter and promiscuous mode config out of
hw_atl_b0_hw_packet_filter_set() and call it from both atl_b0 and atl2
hw_packet_filter_set ops. hw_atl2_hw_packet_filter_set() handles the
non-zero and limited number of L2 filters complexity on its own.

Fixes: 6c1ca112a6e4 ("net: atlantic: fix AQC113 HW init: ART, L2 filter slot, MAC address")
Cc: stable@vger.kernel.org
Signed-off-by: Janne Grunau <j@jannau.net>
---
 .../ethernet/aquantia/atlantic/hw_atl/hw_atl_b0.c    | 17 ++++++++++++-----
 .../ethernet/aquantia/atlantic/hw_atl/hw_atl_b0.h    |  4 ++--
 .../net/ethernet/aquantia/atlantic/hw_atl2/hw_atl2.c | 20 +++++++++++++++++++-
 3 files changed, 33 insertions(+), 8 deletions(-)

diff --git a/drivers/net/ethernet/aquantia/atlantic/hw_atl/hw_atl_b0.c b/drivers/net/ethernet/aquantia/atlantic/hw_atl/hw_atl_b0.c
index 639ec472aa0d..f69d6cd3fe56 100644
--- a/drivers/net/ethernet/aquantia/atlantic/hw_atl/hw_atl_b0.c
+++ b/drivers/net/ethernet/aquantia/atlantic/hw_atl/hw_atl_b0.c
@@ -1038,11 +1038,10 @@ int hw_atl_b0_hw_irq_read(struct aq_hw_s *self, u64 *mask)
 
 #define IS_FILTER_ENABLED(_F_) ((packet_filter & (_F_)) ? 1U : 0U)
 
-int hw_atl_b0_hw_packet_filter_set(struct aq_hw_s *self,
-				   unsigned int packet_filter)
+void hw_atl_b0_hw_packet_filter_set_mc(struct aq_hw_s *self,
+				       unsigned int packet_filter)
 {
 	struct aq_nic_cfg_s *cfg = self->aq_nic_cfg;
-	unsigned int i = 0U;
 	u32 vlan_promisc;
 	u32 l2_promisc;
 
@@ -1063,7 +1062,17 @@ int hw_atl_b0_hw_packet_filter_set(struct aq_hw_s *self,
 					      IS_FILTER_ENABLED(IFF_MULTICAST));
 
 	hw_atl_rpfl2broadcast_en_set(self, IS_FILTER_ENABLED(IFF_BROADCAST));
+}
 
+#undef IS_FILTER_ENABLED
+
+static int hw_atl_b0_hw_packet_filter_set(struct aq_hw_s *self,
+					  unsigned int packet_filter)
+{
+	struct aq_nic_cfg_s *cfg = self->aq_nic_cfg;
+	unsigned int i;
+
+	hw_atl_b0_hw_packet_filter_set_mc(self, packet_filter);
 
 	for (i = HW_ATL_B0_MAC_MIN; i < HW_ATL_B0_MAC_MAX; ++i)
 		hw_atl_rpfl2_uc_flr_en_set(self,
@@ -1074,8 +1083,6 @@ int hw_atl_b0_hw_packet_filter_set(struct aq_hw_s *self,
 	return aq_hw_err_from_flags(self);
 }
 
-#undef IS_FILTER_ENABLED
-
 static int hw_atl_b0_hw_multicast_list_set(struct aq_hw_s *self,
 					   u8 ar_mac
 					   [AQ_HW_MULTICAST_ADDRESS_MAX]
diff --git a/drivers/net/ethernet/aquantia/atlantic/hw_atl/hw_atl_b0.h b/drivers/net/ethernet/aquantia/atlantic/hw_atl/hw_atl_b0.h
index 5298846dd9f7..ef53c4026ba4 100644
--- a/drivers/net/ethernet/aquantia/atlantic/hw_atl/hw_atl_b0.h
+++ b/drivers/net/ethernet/aquantia/atlantic/hw_atl/hw_atl_b0.h
@@ -69,7 +69,7 @@ int hw_atl_b0_hw_irq_enable(struct aq_hw_s *self, u64 mask);
 int hw_atl_b0_hw_irq_disable(struct aq_hw_s *self, u64 mask);
 int hw_atl_b0_hw_irq_read(struct aq_hw_s *self, u64 *mask);
 
-int hw_atl_b0_hw_packet_filter_set(struct aq_hw_s *self,
-				   unsigned int packet_filter);
+void hw_atl_b0_hw_packet_filter_set_mc(struct aq_hw_s *self,
+				       unsigned int packet_filter);
 
 #endif /* HW_ATL_B0_H */
diff --git a/drivers/net/ethernet/aquantia/atlantic/hw_atl2/hw_atl2.c b/drivers/net/ethernet/aquantia/atlantic/hw_atl2/hw_atl2.c
index b6d16ea1e670..75e383c43674 100644
--- a/drivers/net/ethernet/aquantia/atlantic/hw_atl2/hw_atl2.c
+++ b/drivers/net/ethernet/aquantia/atlantic/hw_atl2/hw_atl2.c
@@ -759,9 +759,27 @@ static int hw_atl2_hw_ring_tx_init(struct aq_hw_s *self,
 static int hw_atl2_hw_packet_filter_set(struct aq_hw_s *self,
 					unsigned int packet_filter)
 {
+	struct aq_nic_cfg_s *cfg = self->aq_nic_cfg;
+	struct hw_atl2_priv *priv = self->priv;
+	unsigned int num_l2_filters, i;
+	u32 base_location;
+
 	hw_atl2_hw_new_rx_filter_promisc(self, IS_FILTER_ENABLED(IFF_PROMISC));
 
-	return hw_atl_b0_hw_packet_filter_set(self, packet_filter);
+	hw_atl_b0_hw_packet_filter_set_mc(self, packet_filter);
+
+	base_location = priv->l2_filters_base_index + 1;
+	num_l2_filters = min_t(unsigned int,
+			       HW_ATL2_MAC_MAX - base_location,
+			       priv->l2_filter_count - 1);
+
+	for (i = 0; i < num_l2_filters; ++i)
+		hw_atl_rpfl2_uc_flr_en_set(self,
+					   (cfg->is_mc_list_enabled &&
+					    (i < cfg->mc_list_count)) ?
+					   1U : 0U, base_location + i);
+
+	return aq_hw_err_from_flags(self);
 }
 
 #undef IS_FILTER_ENABLED

-- 
2.56.1

