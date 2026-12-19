Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797663714;
	b=oFf6gRaP2ghkEx2MbSP5+STLt8pmopPf+sC2AKwWLPkkqlKs7VT1+n44t7s2/mpNb25a
	 Z/iWXkGdgZOZjtMqdpakeCP5lZAv6LUsOoXtPk6wDnc2hxWoejLSzrOvhssUNz3Hjz7RL
	 KBAfk3gqXQyuZd21g1Nr8k0a6SsLHncC7FxU6np7xhTFwbOwUkmT2zEHyIghAgXqG22ce
	 JLh7MNVwLso0U/SdcYM+MGg7r10uQR79qn+7wivY+m7QiQf7Eywf4W3mF8xMZ6doJtBap
	 ViESEgNjiKDx9aWBO3cBmjBR0Kj00bjA3DC7CUxfIelLtD/PAeHYXTRB4cIsZGFC2YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797663714;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aayGQq4GTW0OsS7ZpHtYwKbffmxpPdE/L86aJvTtqpo=;
	b=DvPvrNl0WLkdS0XC5cTh3Wu5vpTsk2QMNn7n1DVLqnZxP1CVUWdYUqajrq24xuPDmL22
	 P0JR+VqwmlLrYqRUhlFsdHsTPFr7fBNrPOL/Lhh30eN+Chhn1npEiuiaoekT3ZydYPkbi
	 bE3R9U69Q5OEv0GQqcXZmpXMuS/gtwBcZZWLwKcfwHK3o5xe+lIoJKyB4Jl5H/byuBNHy
	 REEoe6b128kESeeznJ6EYKlAXkeFS6DgzGIAc3VLzspde3JCCXOOFVal0hb0g4H/jYVcG
	 RwT79CWjHSdrC608mZxejufnSI46IgekXowf1YEI8SOu//eTjA6KTZLNp1dUEiBLqqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=yd9E1qrL;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5393160A2614
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 07:01:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5393160A2614
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=yd9E1qrL
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f55f911e36so9471925ad.0
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 23:01:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797663714; x=1798268514; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aayGQq4GTW0OsS7ZpHtYwKbffmxpPdE/L86aJvTtqpo=;
        b=yd9E1qrLn8MC9V44r//l3FJRoL1LZA/IGOrbWnLGUOFkp4avU5q80iO15mZ5KRjz0n
         nZvt32L+Gg3NugE3yVjqerrVlizSZ7BPSnyaOpfFg6GPvI8tLx8NojCnBZdIX+v5/+dA
         NDPP24ogZxSsYMOXcKL0h5YkTrhgmkJjiP0n+mtx4fX61rn6LSkneE1YdAyDac2YY1qY
         poQaNAtn/GqGec2O8aPYZLisgsG+Momoxy0eoKUPCVQKgYGyoZmwynss6Y5KIHYrINnO
         hae8FLHWBUvOZ4axBDmIxAMN9u2rVKEMLfnR/bV2+C9hdSC0b0Kj+R9sj/fMO6SZCNT5
         Cuwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797663714; x=1798268514;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aayGQq4GTW0OsS7ZpHtYwKbffmxpPdE/L86aJvTtqpo=;
        b=YhVkKuoX0oaX8uHnjK1sl45d5ym0GAlU53I4RRgMlhc6YRd3G+Rxx7NvG+awmWDj4l
         CTSic+CcxF7gc+ycgiz+NR76u6FpmW3C2CqayblZa4zJnx5M58RGFCLNIVBaQ0aaQC/e
         mTCXkVDQ3XhCXOyPFlju7YZWT2Qyltr6xNpBxHHbjd7SoQUL9GigZrg1UIwWwoEZ+/ky
         cSZExf67cAYe3e2/hseKk9oKau9Zcy6Pqd+pNUeAyrR0V3OiKK32g0ui7n2PcPaOGitG
         DAnX/c2Dl2cyuk4Nqvb3HYiPgUncTR6aH3j+RabmWpsZr0DUCvY2PVurWkI6wPOurdml
         0nkA==
X-Gm-Message-State: AB4q+uHRAytRyh1YUaY/Fmw+ZAjwkvfXusYMmJcOPJpZu8RfSDYhv2jZ
	fEvqUgne+Q2PjCZScnnorgTeGylJI3dgrT/bUrr+XKGjWUwyoMbv943I76Pvrc+a1p4=
X-Gm-Gg: AZFdTZdn/GlDIKN2sePsClXaM7TKO0cRizCelT55xvwck73XOqfs+Ws79mKrFA1waxL
	N8+sL3iONNCQwB0gN6GB/5yCzO4ET3B/zJOiQIIzG2H70Nn1qWFVMZyQTUT9ttiZXZOE7RJVfUi
	jvHjpgbkx36D+FmmjYxcl4pxCrgd64n2MWnAk63TuHaHxm1IpfWoMGLpbIEp19+sHo/doZ8o1eq
	7AubdQVy3FM3T/Md5TOGmKuRERVR82b3DzBN8VktL3gjZEH3du7xKzg1VIG9XPG63ZFmUyYXcDJ
	fTsd8/uSDxB4yUASKE8ECc3aFxMp9xYsLCH270KEd6vuIBDN0MneAGtIJFLqwlB/Kgy2Y4c8ka0
	cclroIvpkgu3lj+CVFgctj46n59ch9N2hSflzk1TZI0MoZFs98inuY06gSdR3nkX/InTCo1u1Rf
	7LhuB9v9pTL4o2671Wo2nhYGS/PZx3D8zwcKX4JxFUyisKqsr7JGUBSHoavhD2LNFyDuAxeTgTu
	pp5AATnHWLdtmCWwga2ufI4JcusAwEEKTKRS/ToZOlqcPA1KrR5x2BrHTo0Hrvss3tyaTFsXK6d
	fBiIhV+Jc0248b+v5ehHk3Qt1fkBm8g1buOb13leAGU1FIPNefTG/Hc5/1y3MkhqLCLzbywUeAp
	LBZoYGM5+QYmwkgVarXoyfBf8rkm8AWSoQyxjwbKJFjmwlg8+R75mC+GaXQ==
X-Received: by 2002:a17:902:cec1:b0:2ed:1cb7:79a2 with SMTP id d9443c01a7336-2f58ccd1a74mr5722695ad.25.1797663713455;
        Fri, 18 Dec 2026 23:01:53 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59b4b341esm1470165ad.1.2026.12.18.23.01.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:01:53 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 05/13] net: ftgmac100: Validate IP header before reading protocol in TX csum
Date: Sat, 19 Dec 2026 07:01:39 +0000
Message-ID: <20261219070147.2228631-6-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261219070147.2228631-1-william@wkennington.com>
References: <20261219070147.2228631-1-william@wkennington.com>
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

ftgmac100_prep_tx_csum() reads ip_hdr(skb)->protocol directly without
checking that the network header offset is valid or pulled into the
linear head. On non-linear scatter-gather skbs whose IPv4 header lies
in paged fragments or on malformed frames, this can read past
skb_headlen(skb). In addition, ftgmac100_hard_start_xmit() ran
eth_skb_pad(skb) before ftgmac100_prep_tx_csum(), zero-extending short
frames to 60 bytes and hiding truncated IPv4 headers from
pskb_may_pull().

Run ftgmac100_prep_tx_csum() before eth_skb_pad(skb) (still reading
nr_frags and skb_headlen(skb) after both), and validate
skb_network_offset(skb) and pull the IPv4 header with pskb_may_pull()
before reading ip_hdr(skb)->protocol, falling back to
skb_checksum_help() otherwise.

Fixes: 69785b79ca9b ("net: add Faraday FTGMAC100 Gigabit Ethernet driver")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 28 +++++++++++++++---------
 1 file changed, 18 insertions(+), 10 deletions(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index 86aaeb0b46a1e..4619678dac1d5 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -736,8 +736,14 @@ static void ftgmac100_tx_complete(struct ftgmac100 *priv)
 static bool ftgmac100_prep_tx_csum(struct sk_buff *skb, u32 *csum_vlan)
 {
 	if (skb->protocol == cpu_to_be16(ETH_P_IP)) {
-		u8 ip_proto = ip_hdr(skb)->protocol;
+		int nh_off = skb_network_offset(skb);
+		u8 ip_proto;
 
+		if (nh_off < 0 ||
+		    !pskb_may_pull(skb, nh_off + sizeof(struct iphdr)))
+			return skb_checksum_help(skb) == 0;
+
+		ip_proto = ip_hdr(skb)->protocol;
 		*csum_vlan |= FTGMAC100_TXDES1_IP_CHKSUM;
 		switch(ip_proto) {
 		case IPPROTO_TCP:
@@ -762,12 +768,6 @@ static netdev_tx_t ftgmac100_hard_start_xmit(struct sk_buff *skb,
 	u32 f_ctl_stat, ctl_stat, csum_vlan;
 	dma_addr_t map;
 
-	/* The HW doesn't pad small frames */
-	if (eth_skb_pad(skb)) {
-		netdev->stats.tx_dropped++;
-		return NETDEV_TX_OK;
-	}
-
 	/* Reject oversize packets */
 	if (unlikely(skb->len > MAX_PKT_SIZE)) {
 		if (net_ratelimit())
@@ -775,14 +775,22 @@ static netdev_tx_t ftgmac100_hard_start_xmit(struct sk_buff *skb,
 		goto drop;
 	}
 
-	/* Setup HW checksumming */
+	/* Setup HW checksumming before padding so header validation sees
+	 * the real unpadded packet length.
+	 */
 	csum_vlan = 0;
 	if (skb->ip_summed == CHECKSUM_PARTIAL &&
 	    !ftgmac100_prep_tx_csum(skb, &csum_vlan))
 		goto drop;
 
-	/* Read fragment count after csum prep, which may linearize
-	 * or pull fragments from the skb.
+	/* The HW doesn't pad small frames */
+	if (eth_skb_pad(skb)) {
+		netdev->stats.tx_dropped++;
+		return NETDEV_TX_OK;
+	}
+
+	/* Read fragment count after csum prep and padding, which may
+	 * linearize or pull fragments from the skb.
 	 */
 	nfrags = skb_shinfo(skb)->nr_frags;
 
-- 
2.98.0.rc2.307.g244b56dba8-goog

