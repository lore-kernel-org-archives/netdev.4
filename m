Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797663713;
	b=2V9M+2xCoSui2pse9vSqmWEJFXV22LpQ+ucrBM5fSPHpQfVFqrg/ayDpfWGDQUpoEr/q
	 Q8DDAk8d4O1qLFURo8xsfLOWnLr+c1C/TREBc+0fFqEePVD/PvwsJT1z/laz3neu7Tn2Y
	 /y7bdHImR5A9YM0LfqO6NtbB+f0hqAr/6AJZt8BvJDoFj1yGsMV/CpXR3Ux0OnudEfz7J
	 2q39gtP5Wa5gT51uw35hCmD+8c4oIogwKdmARk9Hmxkmgj50z0f56HSajD2WKHJEcjhzA
	 dhlk1kOqWaaRAnirb+1/0T28aYZy5UrxpfOHoAA5WItcNIYoHTow/yk4iTPN5E5yRDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797663713;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cvjQ/KpNtZACrY93Ni53L6wvi7XFF2WlmXBSyvduRfQ=;
	b=aYYalm5wGQX0RZznCiPsozEZxebngvMoWwfzddZYdUat3PRxpu71hNuDnYXaFtj3j4rI
	 s0hGKlmRGOaz8x5P+xfF1FcxSafCS5acC49Gv1w/cGbn+1O9ZIZfFqKUsK3VcorxehLKj
	 AB6PRQ9pH83AaAsj/Ua8n2EyeNTx4Xc6AfaJkpzmEuyFOgRN1ktVA7KnVV5ZRwxmiJLhg
	 /SXi4wRMr+EkBESpOI55FTB8t5BeikBEDN8+LnDvtgBujybJsBmCe6Ot3croLka+A1lfy
	 8X04VzhrjUdHc4G4c+4BMCx8JbolkuX23Qg1ZeZBL3C+E8lS9AXSXsVyaLW2if7KVKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=jMVShZZa;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64253606A696
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 07:01:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64253606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=jMVShZZa
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f045b921caso15233645ad.3
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 23:01:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797663713; x=1798268513; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cvjQ/KpNtZACrY93Ni53L6wvi7XFF2WlmXBSyvduRfQ=;
        b=jMVShZZaicwhd2qFF8fC5DzF7vZ2/OQ6PDlie/cyEjUzuDwlkw83Ae0sN79hZVnPm3
         Bd4qjshjnR0XEgX+jcFQfEwI2kbJU432AJtOp85RJ+Fwb2WW+sj2wTlzu2BTm90koD6Y
         d3D3fqbrT/mAJVwpkNf6dF3Q0JGw1TVekFzAj8AyR9tXsiXkCgRqyOUYMru6apNAc95U
         bQOd6341/lef7WvvmfVh396++pTsXz2y8Mw4f+nX7B1t1OprXX8iGjlJXcHlfT9B53zs
         Sjk77LuguyZVVsGKhd+o1HiWpy+onojdh3kyJREDa4GITKq7TL7hko5t+JtsrXPsWy9F
         leJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797663713; x=1798268513;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cvjQ/KpNtZACrY93Ni53L6wvi7XFF2WlmXBSyvduRfQ=;
        b=GOK80lHPixtirnybr0PRN+g/DZR2pu4QwUFqgsMXso1BGEf6Kx6YDgup6M16xm6SKq
         dr8LRez0jcEWZOtC3mnBHeh3Xy9v5xOxKh7EmmTkW64fqOFvzDCq7kPZHcyQ2cyIhUbl
         ihFcKm+AE8HZuCysYF/aCFzUwi6cby6UVYPUPDz8Ea8BputuPZuTPoUqwzR070FBlecN
         5Q1qMFchDz2oDRVSqNWkIJaFoGSCHho+xEOdvDrTON6781pNygmydbgJW8s9PvPmjEfP
         2kf+FyQxMY1ceXOO7WNWj/RKkRH9ISD7PlqnX4oVwVQO3ocMSy+6ATHvsapu1CnMxK3Q
         yjCw==
X-Gm-Message-State: AB4q+uGRkcn8T8nc6vPHkwH4EuYFDCKC6vTjMmiUFzUyMc0/CRi12CJ7
	JyQULogC3YeOQNHu28N+pWCawt0Mhjh6sBN0zdq8dOkElfz3478isYIfUp2wa5WEgC4=
X-Gm-Gg: AZFdTZevz9i6RHIeyz2SJFTrfPLBtoqk+gAnSko4MsLKfxhOmgGLv/1QLINGMurvn/Y
	VjUB3nesSjTQNQoNuztvyS1Zm1MqQJqoaQ0F37/TfP/Kzf3Hl1SXGPYbVKq5Q4rDXHfKlrIef/R
	LTugEekX0ihvfD14qpOPsEXvACg03+9zBMsYWeEADJH+BGbqC6vdaDZZqY9LnsR2UGHkBXL88xl
	ocQELvdGnuVqCOZ7wBOTEqa/eB+Hsua9ZWKK9wP06UAuVfshFricV3gSgLtXTO21RqSMNsv98ML
	TEO3aVyidTaO4CM4C4Imzr/Ov8+kmWTeGjyrw3GB/QWITurhTmElCVj8DV8p7htlZgI/5EoETAn
	5te3DOUXn4CB64N/GKRaAXMyPQt0FhS6xFFY/NDrKQrRoruhHoM075R0U6G347WYd5Kv1kYtC/n
	U3qmCb6ObtNzOYM+m6CuhCGfspKjcgLCBGz3Lfo+QPVF2ZijwlUY5zsO7fhWHKgOJ0pLSeuFj+r
	yhkYkdACRUMNyPFBZ8ysjncl5EBYR9jV4l5lunp8MAQcFU993kTv8qhXWjl4Mao61hpKDVEe/SZ
	bkuhw5Wc5CSnfXncEm28PfOU0rLPHzytU6cQgtsfNkxmy2NOiconhGx2epj+HolYZVJiRAZgNFf
	m1qw2yvK6I1Vm1icn4Rz/GpFR9RxsEUy+PRtA
X-Received: by 2002:a17:903:26c5:b0:2f5:2d2f:dc06 with SMTP id d9443c01a7336-2f58cccd104mr7171855ad.42.1797663712508;
        Fri, 18 Dec 2026 23:01:52 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59b4b341esm1470165ad.1.2026.12.18.23.01.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:01:51 -0800 (PST)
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
Subject: [PATCH net v2 04/13] net: ftgmac100: Reload nr_frags after TX checksum preparation
Date: Sat, 19 Dec 2026 07:01:38 +0000
Message-ID: <20261219070147.2228631-5-william@wkennington.com>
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

ftgmac100_hard_start_xmit() cached skb_shinfo(skb)->nr_frags before
calling ftgmac100_prep_tx_csum(). When TX checksum preparation falls
back to skb_checksum_help() (which linearizes the skb, for example on
IPv6 checksums or non-TCP/UDP IPv4) or pulls header bytes, nr_frags
shrinks or becomes 0.

Using the stale nfrags count then iterates past the valid entries in
skb_shinfo(skb)->frags[], mapping garbage or freed pages and corrupting
TX descriptors or hanging TX DMA.

Read skb_shinfo(skb)->nr_frags after ftgmac100_prep_tx_csum().

Fixes: 05690d633f30 ("ftgmac100: Upgrade to NETIF_F_HW_CSUM")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index 8994c06cd8d2e..86aaeb0b46a1e 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -775,17 +775,17 @@ static netdev_tx_t ftgmac100_hard_start_xmit(struct sk_buff *skb,
 		goto drop;
 	}
 
-	/* Do we have a limit on #fragments ? I yet have to get a reply
-	 * from Aspeed. If there's one I haven't hit it.
-	 */
-	nfrags = skb_shinfo(skb)->nr_frags;
-
 	/* Setup HW checksumming */
 	csum_vlan = 0;
 	if (skb->ip_summed == CHECKSUM_PARTIAL &&
 	    !ftgmac100_prep_tx_csum(skb, &csum_vlan))
 		goto drop;
 
+	/* Read fragment count after csum prep, which may linearize
+	 * or pull fragments from the skb.
+	 */
+	nfrags = skb_shinfo(skb)->nr_frags;
+
 	/* Add VLAN tag */
 	if (skb_vlan_tag_present(skb)) {
 		csum_vlan |= FTGMAC100_TXDES1_INS_VLANTAG;
-- 
2.98.0.rc2.307.g244b56dba8-goog

