Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584222;
	b=ipycJdOciT0fNgrEBJpNZQdpsdVsOgJJ8fzHwDf39sTWrzj2X5vcIxfR0RaQvQ5325Bf
	 oF8N7mTU5ofbtTX2h07rPQwvRhfalOVe1GCoyNx9doYZKVdlgLEM4wf5ZG/H8osuCM6B8
	 GzCnfI3gx7i28ws1raPy+7XbjVTSUk08UtLlQwWnlyzWdW5DDOkIj+GQ9eVBMsCs3ft27
	 ItuWFOlj3r019ABX5M2qu2oE8AbX5idd8/ODvywoL/MvGXiOM9k2EmYaMn2kVfNAzqxQ3
	 pQHZlHXVcFKAsT9Nfr+SuDjjKYCMimoCWXda/kGyVwAMovcFkSoiuyeD122z/TqBK1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584222;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Gi80NudRor/yTVrMD/soJzBYMai8rtyVqgaHvZQB/SE=;
	b=ryWCN78LgakGeuoxo3GsC24fUen5jm1jAFg0Z8g8n0pxKLhiAXxoS/yC5JJcNCfa/tB7
	 /qK0oDWH9ZUgUGeSr5WndV91Kn4VL8jEYYwxYsboIN3s0YsmQH2csNXdctQHfq6aWbVU5
	 oh8Og8KOkbD6xQBhNDOX9m1mJF+yI9EV51rku+Z/9si/F2q0x70DPSWvtGc4oRY1vskIu
	 RBTNi6/0zaUZuJxgQZra0nioROJplIHutX8LdbBUqIQlyBBGylG0fXB0cHDl2zfjEzVJW
	 dznpnh4KLPLDVZjTCe4BgYlEmyl05gLiWLdNIX5mZVkGaDmMGJktTrgnn3/cBPWsJAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=J0VVVgIp;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B57E8606A33D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 08:57:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B57E8606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=J0VVVgIp
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce1d4b727daso256439a12.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 00:57:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797584221; x=1798189021; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gi80NudRor/yTVrMD/soJzBYMai8rtyVqgaHvZQB/SE=;
        b=J0VVVgIpt2V/+CBnws5d0XUMyxCxPKclXt51NLVsS/iud/QFgkDcypOlj/2qaUjq5u
         Lkt/qRYOpWop21EyLWGOW5k5N/7OvX7J1HCD0vluIeVRsRl1Kb6dfbMR2qZYaFKG/XgB
         33fCvo9i5iHKwKRL3XHnEM8waHSpUbTCaYlVN+F5qnaYbN62ckTTxqeVe8uWXVLlhsxh
         EHO4V5F4mxhy4AqtIhroyELENy3FpOvnpyEqeXGEZsUlqrnXKqkcAIuTKEZxdqHEFhU+
         x/Mr76Z7phMSKmkD9MedO0UVEsj+RQoKvkHySQsCu0fM0y7CbdjBEETIc3lsGbeel/vw
         Ny4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584221; x=1798189021;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gi80NudRor/yTVrMD/soJzBYMai8rtyVqgaHvZQB/SE=;
        b=Wjas4KX2uRAvupe78yvBDoZzqCylnCTVcnlBLdDy/2r5vF8T81Q69KbARL1xli/i+o
         MIPcbhNtI0fuVDH2gVmuyjtWk9cQ+84Pwk+zwHHNmD6UFwjOvi9x0FHe8XtbYvzd+ZiP
         EYzGCy0Dns6j5oNhXnHOvRfw0bYCH1NzH+tZIgS/qmEqghHQiwGqOANfih9ijVNC/vEF
         MGpCGxOv8aT4cONGd6/DWLmadFJZmwqxCBvjG9QNrFoUKOVQ5CknpI4EpG7G30gw9OJ6
         +2ZP+0NWb/FzD7vB95YlGrLRgKhx2kkKuKOnvo/KoIPvp/Mbql9OOTVdTnr2zJ3qV6+P
         8FlQ==
X-Gm-Message-State: AB4q+uEDWGjheNoiIA1ZRl17maiZJgjF/niOKIagn9+V/kZUHNlP/mHi
	OJRUjVj/jP8lXrfXCxzw8hBGR3KH675AbJciEG97hyTSOzuXNBga//zyF4yrnVabMFU=
X-Gm-Gg: AZFdTZehH+m1dZTcRCsdrD4xbCEcH7ZfiK9dNlivfUUQlDRKrAsIo5scaqaU4h6T7Rz
	6qOB15RYNtppwHbTyEbcGGyQ148kiHDZjnrFbtc/IRNrbmRsMYsf9vmeMa5O5M8MPchB3nFkOuL
	1N4ODgaRfVWdqbRx8sJdiBzeLDy4sNntdIVY/AsKgR18XSyT4jGESePxBZy2CEd3YcNTpNHu1d0
	kF/GMnn6K0HwFGjtBuGMTG5xcIc43l4r6QuRvTavNkU2NOiTTSI/wXXbqpo76Apbf6ELX+FHTl0
	p0T5UK4LIDh2ZD/vrUTYhCufgvp8BCxqSdqyyfiV8DrF+6g8S3E33D2rEkU0Ux5T7Fw8h6XOsix
	oKmg6dSDc4D+hHfTjpGiomx9//snQlA3YMk/e3Vt7emBF5p8q7Ycnh92/MV2ABqP8kJs0aRNdWR
	YfREcwoBKxKmZm88Fpzn8xtriTYKGslePyTmYvbzrvNUbrxO0qh/P7D97Y8Y87Rj3ICONoZGTei
	Yi3Qjj/pPa/8x5yYC6qmBVpnypZFjR1R5PLieodGYz/5j7LRZVW6eBfw83a9pAnQZIhm6s8ofGP
	U6GQ35hP4T+KToXniVeTH/9nQSvzD8owi75TRFZrxnnDjrDZ8xNPdvZANySNh5j+Vz346ctu/Do
	eOwQ81vA883IoVtabtzEquLahw4uCKSfRHgs=
X-Received: by 2002:a05:6a21:4cc2:b0:425:61af:1d1f with SMTP id adf61e73a8af0-4295f55a830mr4727973637.25.1797584221143;
        Fri, 18 Dec 2026 00:57:01 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8fdd5sm8023304a12.26.2026.12.18.00.57.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:57:00 -0800 (PST)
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
Subject: [PATCH net 04/13] net: ftgmac100: Reload nr_frags after TX checksum preparation
Date: Fri, 18 Dec 2026 08:56:47 +0000
Message-ID: <20261218085656.3904602-5-william@wkennington.com>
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
2.98.0.rc1.299.g237ac43ce3-goog

