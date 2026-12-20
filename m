Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797755886;
	b=RyZPeHqYciCODGRvE4iqEXGJ6qUS/bUo+SX0xW8M7z7TkzKSp5h9dnccyNZwPddCZV7d
	 Ft7ZbFZ8/ySu+eJ04nemkMAfLsiKVlcKCZCHmhGRB9I6ZewE9zo9UfAjFE988fX3HApQ2
	 aNwqkUY6rFI3XcePBrtQeL4VInG8tbEvL0cQFheHS4On2sabMvP7IAFIrYN4zSoPuU1EN
	 3z8TwdenEcOk/MnDqq7/nZQ4wqv8lU8dZX5JPsAIM47oWL043oT9TGIQxxBqrT4RzVpzw
	 51GEB1UltBVKhcawniIfq+trKtIVX/Iz0ca2LjxmN9BvcQPQqVAV9UklRWtJ03sfsYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797755886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=cvjQ/KpNtZACrY93Ni53L6wvi7XFF2WlmXBSyvduRfQ=;
	b=SwUVc386z8+MgEYFEmrX0fRwjM2zO4IakMag+1K2gewOCIJQlPqMRjCw/mSNKCD2DH4P
	 0C42qq9JyrFcRPWgtOhRc4aXULZsmoikCtWO7eUBRPAWV17NBLwXO8oq0W/XHKJeAAflR
	 ftOi5gKUMINrN48y4r/XY9Q6NOhroZvB/BP8mUdijpG6TI+AouofA6VcL9ZIYJCm+HHj0
	 iNf+sahU4SN4jOjzFWUNz2i+ltO6ZMrDNeza9803kvZ6sQIXBwhZJFz2zG2/h15eRbpVx
	 WOtTHbfsB3ZnlvMPLvtoLY08tzzKUL4+OXTlXreL+ysCylXBaqCkYjlbjSF330xuvBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=gHUZM6ms;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13118606A69B
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 08:38:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13118606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=gHUZM6ms
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f53ee71e36so19902735ad.2
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 00:38:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797755885; x=1798360685; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cvjQ/KpNtZACrY93Ni53L6wvi7XFF2WlmXBSyvduRfQ=;
        b=gHUZM6msdnUjcB+Oy85IM/70grCObBrmCG8ecoyNMbAlQuSX9lIf6w+Yi9zUH3IFGz
         OqLYbOGYSiAf8UfM1L6N/I/VjYWj+pRMQJ/Jw6d/LiDIBO+VUtRt/0ASc+YwvmcYQO6C
         YUbqyqen/bL/9aq+1qpkpnW4ySU/SMIMOB0yhurybKCH2ikx8q8FgDzenSwBK/9uE8zg
         8aY0V5uN3KPhGzsAfDCF9RhLnSG83d5hY0StCDjm8Qv4K/xiiMOTE77d0SoI6bkmx3OM
         ieWBF/uxDAkIP3pN3KsPX35Bn99ccMd2BxnlEBLGWNHtdtG3QaO2YtEsFRJngSlIBKEI
         RuCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797755885; x=1798360685;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cvjQ/KpNtZACrY93Ni53L6wvi7XFF2WlmXBSyvduRfQ=;
        b=MFomth1PIi4jn3JgHaQ55suC2e1U03VIjGq3x2sFfnaLDRxKbyAAHhCotylVXnvtPU
         Rx+Co4I8trMd1LVW4Sju/KkO5S9aAJMwN+dnAv3SvktRSLd0+i5CbqKg379qJwlvV5DK
         Vlpuui47JCDlbJwOe9vX+2tZSHkaj3r1Ej1M2DFBcvlU+z44OsBu+XRgThpn6Ou8+qfJ
         XTnrwcVLV3pSwUG9TUVFtmeZqlDqLMckwAAp6AyOmTLtfJI4iXRXFUBLjxzf8l9tCadW
         c8aEATEOP7GUlH79OskKKweAEk6fQMJglfT/uN/iTs7gvnHXTf2ZwLolJ17WI+v0ucVb
         JubA==
X-Forwarded-Encrypted: i=1; AL+hErGkdHiy1XnOVojpuX6lsccGUIecKLimg1LubQ2amkJ9HOhB7mNHk9uka23tSUpvklYW/umF+Ow=@vger.kernel.org
X-Gm-Message-State: AB4q+uHuNPPM3bDV6jCLgiJqe46Yj1+zkoxPpORhiFyx5iAkZqgEDhKH
	5VWWf+yK/sZMd9Y3/5OHKpQx0O3i1UvW2gw87L/+PW7VeQpKGTeqvmkx/t9ltuf2hVA=
X-Gm-Gg: AZFdTZerCjwIjxjqC2z0uxqVhTELmNkGjr7GUkQ8TFFSS2fwHoXt3ZZMEupC6EE6ydM
	L0B0aIdx+UbospyjovyWPFec519Spy6rzDc2j5HPwrqkpLxMwHQRyjmyLvYN+nx8h+ii0rPGlQB
	6isDF1+1qHQTr/f7SQzL701U2Pp3zZGReZwoHUGF1/hoEMf0eOlz8lMkSpoqLCloss3BB6psLTz
	ra3UlEuYw1zwRyA4fgYqFfOnG9VAeMRJxaPhn5EFaBgCYmAntD2p2EE1hIqtpX4aTVVTv++CLaz
	lZoS91z0gXsW9+K2B8TkNJTwS4NFuORt/qHvCRcVW4s91oQdoPdzyMbDEab3UGmrCHAaGgofitz
	TgEfCndhETFHEUOlyNC+Lt9xBfNptDlpli6P6qY4BMbHi+QaLEHelQQsvlXMD8y5N6Ep4QGUut1
	lm+wfexlbHIepXA5Q/dH1hmyfPvWgARSkuoqSn0gyy6tZxpkVNDMYMTF8IP1kRulKLZj5GKNOE2
	kt6jKFVWxyJANYvNsREvprOG/dkfj0fTZKONSbnLGsAs40il1QWbitbigxX8j/mq3Rp5Os31lKs
	X4WtPGyJ0isuuXIt3TP11OiBM6zs8pPnfAAR1ZtlcvaEBnQhX6QN0gNH4jOLaD0dqgO7wpQ1ub1
	hwmGb6YtZD4N58m9JuSUnlDEKOsPz7SW3DaA=
X-Received: by 2002:a17:903:2986:b0:2f7:1764:8889 with SMTP id d9443c01a7336-2f7176489bamr10219565ad.37.1797755885511;
        Sun, 20 Dec 2026 00:38:05 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59f117a32sm15718625ad.33.2026.12.20.00.38.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:38:05 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: "William A. Kennington III" <william@wkennington.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v3 04/11] net: ftgmac100: Reload nr_frags after TX checksum preparation
Date: Sun, 20 Dec 2026 08:37:55 +0000
Message-ID: <20261220083800.1-5-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261220083800.1-1-william@wkennington.com>
References: <20261220083800.1-1-william@wkennington.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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

