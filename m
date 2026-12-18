Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584222;
	b=rlTn2uRJsdEP4wkeT/+Ka0AtvV+EoR4Di5oPkKh3v8Qa3rkivDz2krapqm8cFHG/BM1v
	 YVobBrbI7Dpoo5dhw3b9TA+ASj1Z/foDPiAu9jFeA545AMu2A5q5fsZ9A4Iqj4yHHwVY8
	 S1XipECqGvXGQoGMJvJ1fR0OhYw0GJ93Nj3vRnRW/VJCtG57a36JyjBGVdEM+dgMIV4Q1
	 EPp54X1yjsCeMP6G9BiTBpf7v1FqMTZNgloOtI+wsiNl69eT9iwUyvH1S+Yr8aoxxgtKr
	 kyYRM/2y/T3gOE+R0neY3qQgfspY5+s+T4ao6FxkQlLu9DcmaKaPx0J2heEd/sVjLCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584222;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2PDjCPKBaTJKPHBEIqYuSG1wR4QP2upCWay1Z/dh9zw=;
	b=c90TK6LWUkJbuRKQfQmukUNTkd1y0wwuqc1mH0HTtP9hC/ZMrGO6JWHQcVh1VmjAvGVH
	 0b91AW3Sxiqr0yuvtb2xeYOfzITkSI0CaVibark25+8GCh/8nJIHqkKxRC03/y5xmTka/
	 cZhF2x3V7vQfjw2a4saMTxVxIDCXCVM9F6kBMUYUSF46soA8Eck+lPf0AuHpSxxA+eV+h
	 +no3s+im0uvCqL2fqDsE4Hohv/icOfBMCrU6/ZcdWlk6QEcVJBSm3Ry5vDB5youCOHG3d
	 +Cw/uH/YjEOD8/j0Gc7f5X1CQ9yAwESYI4TLkG4sIWVZioN1tzDXOoyS5FvbUsRUlow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=wc0XtsEt;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 654C5606A6BB
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 08:57:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 654C5606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=wc0XtsEt
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce1525052a1so712103a12.2
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 00:57:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797584222; x=1798189022; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2PDjCPKBaTJKPHBEIqYuSG1wR4QP2upCWay1Z/dh9zw=;
        b=wc0XtsEt0jrVleXTBA4MsrW4fp2F2gdk2Fv5QRVhKnYG3L2Ce2uJYXznEK1AuCUFII
         Dh8pRWR6alPHrwtxTzQw1JGgwyk5EzOcgmVUcdgDEeM2em+c9Pat78whh6skCTZ7ndkC
         SRvGnDmac0b+/fQT5YqeXE/Ky6j6JjMebrL10dK8Iz/2+J98cOsHeO8ccCvpJiaZ2QFd
         hKGjlcUWbvWyVdJ+KW/2BcQ0JRGihVllhMpreXbbmHNKPlpE0D8uJVKSdUF/BVCGeDAO
         Bcky2qYld37J43O0AWCxQxw7G6H7uudZdhWGwiEzUnet2NlQdIehzpP1RFt7QwHvmv0U
         sE2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584222; x=1798189022;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2PDjCPKBaTJKPHBEIqYuSG1wR4QP2upCWay1Z/dh9zw=;
        b=0PfVtEBCYBCB3TLkJ+tcNpm3ltrTwGikR1CcQFM/ux7Ov+8OFYM2wk/hreBfVTR/+9
         BPKK1dLoxkn89wS4Dyc5OyMNVvAPNllHs6m+2K/48iXZqwe+5uln9N3bPwPP6UtvANAk
         n7XEsPDnuTyEaW2Lz9mdrxc3zi6JMAvaFe0y2U3UoRr7KOfNseLlIoYxsJAFl447vshX
         EhH21o4hVd6drBUQcII3CM5WIQJA/3jWjMTRzk5ShW/1BCXHUbMdxjkFEryYsNqb0DTJ
         UJsRj5P27TzrW7ChvQe7RJeN2nrnKRoGdruqh75Xh7JS4NM7XJw7e8KIRzWUp0WeoIyt
         0lCg==
X-Gm-Message-State: AB4q+uG7NIg8NvqON6yBGd9BORhPuQeiCXXaGoA6vH5aXbq+hME3tUqc
	wlCczfHOL2+1xaOZJtJTEByhuCu/CrdmBGEs4otUp2mEA41FQ/MJfLJtqmaW2lSnIZk=
X-Gm-Gg: AZFdTZfWoABVpCN1S8+SjTmqWoMBbY8CC6n/m5+ZVhRXjaO6mwwu2cQUMek5pX7OtOm
	KbcuIp2G20+04ZOzjgR5YCY3vlfv13TCw9O0o/vRCUeaBahKfnBME9CCh75kj6ATE9tZpa+UsAD
	cjB0uM30Q/He6cF3nDQ+Y2KxIwvhITVhtllv+GpDXk6bGIXeeFrq5VC8Lq+GZX6Wtza1yjbQehS
	dxo+uQrHj5ZXB2KYSHpGnC9Ze267jX2GUkGW2iIZP9xJ0Ah/TYgpEPKVj9HxQEHTF9Fd5U4PFVG
	7cTO5hY2c7024cEoc379gpDUvbwqrpzcXWi9PNYzo7JKp1XsTDv2dl3vupsD4kT7QYQsbzc4sIw
	o9ofB5F40Z/+a/2PahBohYBpGMkoGgypkj0hcVKfxh6Oe24VTZu9U4FVA62j4GVZJ5C05rkiiFK
	JvU9DfgHb/yZu7lfkv24cTEpfU8AxO9N7ZTPEhlwZOPYnjiWamAi2tP6zg0JmP4MCkgZoJNsyCL
	KWC9lgLwCY+iu0AUgiaHVUI/pR9nda1RJkc4UTrTDU2nyj09rXNAOw2RSVDIWnPehO47gVsQPER
	f5YISxifFRNng0KuKG+dAUjWAbu7+3lu5+TL/10zF3OgTnf47hMnAdPoN1MKpBY53nZ6qj7CziP
	WjbROBKhm0OpVSns1Rj3PS70AsDNS22Gw0vs=
X-Received: by 2002:a05:6a20:a11b:b0:3fa:10b3:c8f1 with SMTP id adf61e73a8af0-42b448d4ab1mr1518772637.41.1797584221695;
        Fri, 18 Dec 2026 00:57:01 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8fdd5sm8023304a12.26.2026.12.18.00.57.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:57:01 -0800 (PST)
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
Subject: [PATCH net 05/13] net: ftgmac100: Validate IP header before reading protocol in TX csum
Date: Fri, 18 Dec 2026 08:56:48 +0000
Message-ID: <20261218085656.3904602-6-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261218085656.3904602-1-william@wkennington.com>
References: <20261218085656.3904602-1-william@wkennington.com>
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
skb_network_offset(skb) and pull the IPv4 header with
pskb_may_pull() before reading ip_hdr(skb)->protocol, falling back to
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
2.98.0.rc1.299.g237ac43ce3-goog

