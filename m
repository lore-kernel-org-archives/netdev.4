Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797663715;
	b=Q+oak8HiLbc2GWIh6RotFshghVgIWmY+TrFBh6OX6oY5gfmcoNPAqKcGQMWfYaSk7jFc
	 Sra0sOT6JGB3QWnkUYOiLPTY5KX1mnFa3UrZ5kHC6svucgWJMpAma87oxw8mb3g2tb6V8
	 yXk7r8v2+ityf/XJe7RKkaRdCnmt20p8TyzKr2dfInMuevmHuPyHPdCuRa0VVA/MQpwZs
	 ha4/rm53+UusI7+wJXCwI0BBl+ReNGi3+BZvsvBErN0tcyHWRbt3/fRcTe6zqiyrFPVaD
	 dbWNmyndqkABnBdDE3q15wer3FNL5mTiPA5fnanqVvVL9VPlEWVD/kBvnY4DvzoX6wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797663715;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aKmBQyRrTCtqfxFe4eAKmUFgjuvlk6OctHJAsri3qDo=;
	b=Np9WF/b/HBWvxOsNMDhlk+3gpPZTkawVvwDIUC1X4QTmtFtbyHO4aoYTLXPVbz54yndm
	 swetSlLRewD5Qs4Gf+xFdGb1m4tlllVmACVB8zfSyFBWcwnbhe8LPJapK3GDzmHrSBjNC
	 mnd4qdRhhVtegeMslN8xzYuPwkApmJf9vpdMoC1EXdSu6885MrsX2cT8hBBIYxoIgduCJ
	 GbBtq2+P/3/ASoO0sj8kDZ14sRfI9h+65HFpIOImrWGy8xfb9B/GC7OXqFvtIJZBUWpDa
	 4+33hn6w696QeRLZUz4ysLekRrAOMJqGkbyF7zBBcCS4rcydY8mjbkATpqsVz5vKt0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=MUEEmwVX;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F6CE606A6A5
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 07:01:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F6CE606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=MUEEmwVX
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f59b45ce9cso217685ad.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 23:01:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797663715; x=1798268515; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aKmBQyRrTCtqfxFe4eAKmUFgjuvlk6OctHJAsri3qDo=;
        b=MUEEmwVXkVY7BSQSMGzkapbeXCMcPCtyGBWFGsFrv45xqyQ40J85O3ueQXhaFXFZYY
         JAwyLRHJbDnhpyTtdwlvg6w04K3RjEUTx83sKEvK2KG6RJYaMrJ/kZsj4RayBb9iPAOw
         Oy5y/n4d97zkC0AJomJEpxAK76upLgjRq9N7Q6oHbn7Uf6k0hIwvKTBfGzRymN4sNgZO
         rvp5zkkl6/nQpQzBab+chDKAAejj7iEu4Y3OVGK2r/GM7oouI9CiDm/z5f8lsNFcHv/t
         WJBezmlnWGtNeTp2dc2/SCLsEwZ4vjPbIwaiNg1RspxaLPaM7VFKJZqs+mPa/25k9m2d
         GHrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797663715; x=1798268515;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aKmBQyRrTCtqfxFe4eAKmUFgjuvlk6OctHJAsri3qDo=;
        b=EfW7sXujPnxwAMi6Ez166tkq9mk2c9TP3Ilauzo6SnWJETy/qYQFx8O4jv6ZFvD4ty
         gS8H9T2nlMG/c+LyElwvkZI8Tfzn0OkO6/8T9O564SCufFv0OeHwanHhiqUaRDmXhhhj
         K/bCrkINaU4l9fIev3HHm1RgYjOGOC/R2z1ckcKhfXfpf+42AM0nXDXFjQAnWXf99mpO
         UgdLMsjJR4AjvSnWtNSE2WkxwKM06XU3226+873GxvcTu+llUvCM1x9b7mgTPPs+SPun
         DlF8rQiigEgxOvur7FbagXygUmUajpvRwdTX1CCaxJQgiYt+idU8sGr2KJTaHT1jgMmO
         4F3g==
X-Gm-Message-State: AB4q+uGTPngu3Dyt+eslvLKgj1/x1rm4qcOSrdP3lzhRYQo19y/VmHjw
	khsSd/qWOFTG/yoYVbxXbiC6EqhTYe5YVZxNOP1qKm5xy6zsAdxh52fxKyDy94+KvHHH9cUn3oN
	JBcZ5SnE=
X-Gm-Gg: AZFdTZdnFrgaNbNkr1PkRbh7AsQAjIv0e6qnLuCjYUAaVof8HVFvrZnMdYGtgE2Resi
	NC08gVzirsnjpWskvmZjP+zFDoNDat7u4Cg+xQLOqKo5UFFQJfD66ADVptzgYup5goabu93zAFv
	liR4BbUpF+1L1omTMsIPuJfqpl6gXZ9McPI/UC+6QFw4ZTbCSXu3YIdMjRrEG8oHCDtm7Rnshju
	Bs6mqD53+08nyYH/2sVYu7w1SlhsEFKodypcmheyEgArQRVSdijpwoEFpOVRl4UG4wjfJkIiszc
	NhGuwHpKAeDZJ+68s6+kf2qp1wx1KjKTEGcp5dZTj8/fTwYmknjM7IZyZy8HBM2YO9XKdCFklPg
	cltQRBYEOuEo69E8we+gGs+LXrX1FUlsn8rH3n3bHInlX+83W9kpxnMAivoFPH5IOfFz+E645Y2
	gPOeM59Lrf+SDzaZAuxKhEt4ycCs5UwtE6YlRgZ/aK9rNlLwyoxkA1XlYyE+Kq5BdLOdVCfVioV
	EOfbADpyMl0QcCqwCSBXuHec4g3a4h1d3XqIzuFHNT3oQvQsXV+kvbnfUiPTYROVEuwqmKWpbwH
	l27rqfRUOs72id4FK3BIJSyQcxwwYXkeMBCyCq+B1rloeFk2rDPFscsGGzTTEnUwGcPQQ47UIaP
	XgjgUWVXdWWNQxr1LajIy9PqRjW4YxXut49rt
X-Received: by 2002:a17:902:ec8d:b0:2f5:3a4b:e051 with SMTP id d9443c01a7336-2f58cca1a85mr8493155ad.11.1797663714938;
        Fri, 18 Dec 2026 23:01:54 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59b4b341esm1470165ad.1.2026.12.18.23.01.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:01:54 -0800 (PST)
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
Subject: [PATCH net v2 06/13] net: ftgmac100: Count TX stats once per multi-fragment packet
Date: Sat, 19 Dec 2026 07:01:40 +0000
Message-ID: <20261219070147.2228631-7-william@wkennington.com>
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

ftgmac100_tx_complete_packet() incremented netdev->stats.tx_packets
and added the full skb->len to tx_bytes for every TX descriptor
completed, overcounting packets and bytes by (1 + nr_frags) on
scatter-gather transmissions.

Only update tx_packets and tx_bytes when completing the last segment
(FTGMAC100_TXDES0_LTS).

Fixes: 6db7470445f0 ("ftgmac100: Add support for fragmented tx")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index 4619678dac1d5..dde3ebe055627 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -694,8 +694,10 @@ static bool ftgmac100_tx_complete_packet(struct ftgmac100 *priv)
 		return false;
 
 	skb = priv->tx_skbs[pointer];
-	netdev->stats.tx_packets++;
-	netdev->stats.tx_bytes += skb->len;
+	if (ctl_stat & FTGMAC100_TXDES0_LTS) {
+		netdev->stats.tx_packets++;
+		netdev->stats.tx_bytes += skb->len;
+	}
 	ftgmac100_free_tx_packet(priv, pointer, skb, txdes, ctl_stat);
 	txdes->txdes0 = cpu_to_le32(ctl_stat & priv->txdes0_edotr_mask);
 
-- 
2.98.0.rc2.307.g244b56dba8-goog

