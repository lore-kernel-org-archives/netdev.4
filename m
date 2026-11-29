Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795968058;
	b=Y71B37NPvmf6xE7liRv3EihZ7S0+7xpBJ8XQ0bjbI00H9gmXpttPEHPzF4nFvGG/l/WU
	 f7z2wbMHtYThD0qZwzoM/ugIJmMU4B1hZKfPGNFnGdkTXqefYhrBbZ9Og9RFtKVN6wCsH
	 ELX7zb+L369+TRP9YDrImYoEjIkSHB0pAL0GCVu8+uB9mXaBVDkrJn7lKxcUe8s9QPwW8
	 FXLtovur5OAQxyxM74ko37c3j5zHW/Xdmt/CvN5XwWUT4fuFGG3UiAVZa3Zu1JFPYlUYo
	 t1hqKoLce2uK1EtivsIy0ujYbqXwagiCRuiHZPsLVSdJ5KtvE+MWSiWV5zf16hKs79g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795968058;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EeFQjrr2yGBHlC8k39P/lR9w/fBP3RZ2I4r6W4yKZBE=;
	b=RVEvxLvT09CmNv/lmP+Vez+Ox7JmK9NweRSaO4TGn8YfzQnbZ+29V8Fy5KYt53Rtyxb0
	 +WhXLY6I/p97DaE4NltlhhCUrY22o204V+1Fp2F3vVmx8vf/8pe7zi2XZtDRx+K+uaQHo
	 i977P9JsWHDBi6x2SR7RASWxsr5408mrPlNJCCh3/SH+4lWg6eGgPqcHEVCZDMTMuoVAT
	 XdDnCCvtsn3oSetV8fAvMSFDqf7W7ky93k/jRXkngoubxG2mzxSVLbnWEGoQObHlyUjYm
	 gf5xNs6bomOyy8i/kTHfbaYFZfluFLID32h3VNdXvQq5xZMHpztaktTIpA254mL+V7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="Y/idQMzk";
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB045606A31C
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 16:00:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB045606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Y/idQMzk
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c511c0e2826so1103644566b.0
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 08:00:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795968056; x=1796572856; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EeFQjrr2yGBHlC8k39P/lR9w/fBP3RZ2I4r6W4yKZBE=;
        b=Y/idQMzk5VOtCPDA3PrW5GK1S6mwQO6noK41G1pylJU+o61OHAG26lqIcVT6hzRcZ2
         bz9Bnp3vZkBW3Z5KJFkRamG2CHbfrQhAbbwW8AG3Qy5is7VXn1E9dOqvPu3/Bf6sF9Pw
         NNSb+WlT6X746K7umrWYZY7pdg3IvodwATHfAH/f4x6zBMJty5kayunjsXQZWtlcIBPB
         7HnlseaEOGSwnnTS2zsUT8Aepxc6wLdgyHm2sc+H0WMA1CcxFoV0s7n3tmUcqtC6eCZj
         uGsa/DUs9mKFd//WWIgfni/RAvjFakdERo0zcJc/yUG5LYUpLXDb+Qx7oFSezXntXARQ
         1bSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795968056; x=1796572856;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EeFQjrr2yGBHlC8k39P/lR9w/fBP3RZ2I4r6W4yKZBE=;
        b=juwiKbDw72s0Oi+W7BfIY+RsEEzDtUUntWDFp07inSU53ftVVbofe3NiVX1FCpK7f2
         vx/ciF1uTFCgv92M0Ou2tAdhUGdGajf4FweqF2hix8QtzImU0TepGzt3vdMSVBs2rtdp
         zMZiBEs4CBMCTvauQtZOnENJrkxCLdVOTAamfO9MD2cIDlC3OMGdJp1qWx51dkZSZ3D6
         rv+gHnFd3pBk3C4TZ9FEuAx7LfTz6vmSgcgXQjaUoUCLmaFjocPhu+/BKoVe18XWweuS
         O5SYrR3+A5UFZFbkFoybVgC8FkvOTb8DtIbmgAmefTiHp6ilv8pae2b86dt7nc11nCom
         zWTg==
X-Forwarded-Encrypted: i=1; AL+hErFnqYc0o6uDaAwx8VlVyEZ3GQDJScMcRRMzcaPhslVqnTNzhZ/nzOVNv5OQ0CECC9GhsexNKc0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9LiI66wA0/wlaGcxZGMJ/wPYQN5Op1P/ktGd61l28IJFzzFP/d
	bpLb7jxwc1jahaHcGGi376E4h887OqJPvpNInfoxWGdwVXROkf9YLAfoKcAey6e6tw==
X-Gm-Gg: AZFdTZfPtO3BOnAV/LUSPs7tjIfV843nQXi3WlFzvOUrF6XZvCCMStb0XbIWMwbyizL
	IGwNd/NoQxP9mRRvegay3Iwb2xwI1+F3J/st5TwPmBhGvSqDW6IJ1Drat0214iYOa065NW3lPe8
	zKEt3IspXF97zlEj5SqYme1BroWCx1ZOwhEHfoU05dfGTtlN9f442rIUlOpGXLNbazquPR8tpVJ
	dYddi/peUqBMdjd3+4Nkne1j0ck011Q7Dm8YCjUOfiaUs+1A5l6UjvfGeOikcPdTL4JJoraf0Aw
	+8b8JwE2hG5aV+4ZHHTTQ56fCHnDqU3zlBNWMMQLn/26VzYL/CIcYvmqBICeoJwtqLOzuSFHvDN
	6Yd/bP72DuWRtnwNqO1RRIFybOmSnERFLYj6cdp1jDpT1GljveOkmc1CO2/PdEX2bn8nbp31OaK
	LikwUUqs3CbLecD6ur/WbJUNTJ/vLun1iBWgY1N/L+g/1NYkjM57X2VTK42BWNm14TpN84AFLN0
	9kMr74jbK4DZu4v/+r3jiMQtpdeehAQEZmQ8ZLkeWYoaQtyTrXTAhhiXsS+PqmytHgnRo6LTe0O
	qHi4S5qNwvfveeoflCuci+MXoK++dXe+5kE4GvW9oTY90yAkAPOpz1X79LATyA8vsBRWpmQ1LV+
	z1quESK9adeOBxkbOKqz+Y7CJwF88e111g2h8/Sz04MuJpsGs2Qj+byNbWeDIjEC0QZjLrVFGaU
	DGmEhFIne3rRfLtNRspMGKi7gNElX242TMhllMX0Ry2Z1tWLEk5WSQyf8DJNG5seVQTstN+MRgZ
	HRY5x++10d85yDBR+lg6e3Lq4Wb4FZXUPUhNPboC98SIuvy0ffX6Oq/z51hBfYj4psKuNGqLFab
	V4ygg20GYnZF
X-Received: by 2002:a17:907:a712:b0:c4d:a05:a2e4 with SMTP id a640c23a62f3a-c513a9ae26fmr2260393866b.20.1795968055800;
        Sun, 29 Nov 2026 08:00:55 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([217.26.234.239])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513b022e84sm1077229266b.84.2026.11.29.08.00.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 08:00:55 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Russell King <linux@armlinux.org.uk>,
	Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	Christian Marangi <ansuelsmth@gmail.com>,
	netdev@vger.kernel.org
Subject: [PATCH net-next] net: phylink: fix function name in phylink_replay_link_end() kernel-doc
Date: Sun, 29 Nov 2026 17:00:52 +0100
Message-ID: <20261129160052.3424069-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

The kernel-doc of phylink_replay_link_end() says that it must be called
within the same rtnl_lock() critical section as a previous
phylink_replay_link_start(). No such function exists. The helper that
starts the replay is phylink_replay_link_begin(), and
phylink_replay_link_end() warns when it is called without a prior
phylink_replay_link_begin().

The wrong name came with commit 96969b132bf1 ("net: phylink: introduce
helpers for replaying link callbacks").

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---

Notes:
    The kernel-doc of phylink_replay_link_begin() also names a
    pcs_link_down() method of the split PCS, which struct phylink_pcs_ops
    does not have. That sentence is left as it is: "net: phylink: add
    .pcs_link_down PCS OP" in the fwnode PCS series adds the op and calls it
    from phylink_link_down() [1].
    
    Found by reading the code while porting OpenWrt to v7.4.
    I used Claude (Anthropic) to help write these patches.
    
    [1] https://lore.kernel.org/netdev/20261117123956.11981-13-ansuelsmth@gmail.com/

 drivers/net/phy/phylink.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
index d1f1142a98a..6f5af388210 100644
--- a/drivers/net/phy/phylink.c
+++ b/drivers/net/phy/phylink.c
@@ -4648,7 +4648,7 @@ EXPORT_SYMBOL_GPL(phylink_replay_link_begin);
  * the phylib PHY.
  *
  * One must call this method only within the same rtnl_lock() critical section
- * as a previous phylink_replay_link_start().
+ * as a previous phylink_replay_link_begin().
  */
 void phylink_replay_link_end(struct phylink *pl)
 {

base-commit: f89726ffabef1b08c52e6163b7ab94b0d5f15503
-- 
2.53.0

