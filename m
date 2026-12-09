Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829622;
	b=gHWyy13DuCYR2lA9Cf9Saawt4I20y0eLwa0kV5U9nYU+rLzwUDZUaFv6xAMb14B/Wjgy
	 ilW8DBQz/4Xae1MUi1NAuCMcetwduePX64lGWy/yQgSke0A/aNaMSabjCijo+0lQiSo1x
	 QsO/hXQ2sgAVRWKfnzLmS5p8eLbONtpqpVhhzW9xSJrxEH6n/UggOCQmYDjCEhKp8/cjo
	 9IrHtMagS+sHyCr3XOf0Nx6uIsOA01+Ozl8VSM83qh2Frdg1n33/FLqhNN9S1A7L6r3rF
	 OYQGOoZdr2xyRyx6rSN8PcluXHpwgmUVUNUVZT+thdABNhw/ALphvcul8sorThbXyfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829622;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QsrKNWapEEsF9/WZfZ1chkgAKBuTdbnzMzJcSypwigo=;
	b=MVh8dXTU3Ir9KGM3V7VZ/zfp9NXn5utzSSHvFfdt2tBDRNd6MWZrAaCwuTPw8wNwuSpA
	 zqMpE5pHMqUSBsbFU5hHT/16zheDSJ+Um75esZ/GnZ8sxXgHEWdo8xlGDR3ktvaJwdfzc
	 BHzQaqkxe1HpktUEgRlytbWfY9Kbc5jC7JFLBgZ3NYBL6B1hJW27IFX20W1F4kI/MXZBA
	 E0xVCxIV2x3A/tlUquIZLd8mnDR0gPuktf4UB3uJOdOejk/4H033j9JPuj82C1vPagqRO
	 QU5CLvSHp38Pdphu/gPEc4fQW9LRUVor9UsXKHcIxpnhchsatrJs8vwAlkLoAzCOHeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mjDenuvH;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A049606A687
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 15:20:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A049606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mjDenuvH
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso3799946a12.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 07:20:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796829621; x=1797434421; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QsrKNWapEEsF9/WZfZ1chkgAKBuTdbnzMzJcSypwigo=;
        b=mjDenuvHbv/CUN0JEkIDsYFiqKlnOKODmKDmRrp87DQ6Xicm1SbttWvRXLfKzFf+dM
         VX3VZe1adn9fc47v2jpLFTTzOXYhR2lFIoe9Lufq66pk1rhljy9aHblqfph3O5gyKlyE
         N36zoNHhFZeyl5yzJ0/EvGHV2nbNBIYtdf81qGC4CiILjtZC0YUc/gR2fa6xcADFQpUo
         UI7gv0DVSN+V/qSRqExDGyIxHSkLUPi+4ct6OmAKwLq62Aw/4pzaikZL8Ea21QJauxT8
         4GppNzkY/nDIErWb/2gTBFsuThC/k3NZwdpnie58pTwMBITiDxfr4jaThOXlIV7iOyni
         Au+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796829621; x=1797434421;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QsrKNWapEEsF9/WZfZ1chkgAKBuTdbnzMzJcSypwigo=;
        b=X5sbXiITezxJMeoK5eBObUqO+YA5v1T0LkRkYCZYBsFPiZ6480Z0/kNx9DnYZJtPZj
         1FDg0GGxkXWnI9N4KJ10ZBDwr1OC7QIIsunsSrnhavje5XdKpm1W6/WDQHkmoAUbVZmU
         bviAWvj3vEgGCrxKZm4jl02cfT/EuY0UbsKPsqi7SogDEwlpsVAxAvV7DbDFZ9hqDDZB
         9KvOx0bgUXsw/jtH8Jn4EQhcMK3esH4lHLR0TptR5Er7dCWfmAcC7kwvr53NHsFbuGRE
         6w0jgLQ1YXP/ep+lO/3k+uh15ZXSeFkjWq6QnhvWUHFcgqfxNdSuGtrOoeLvms/voAzf
         g2zQ==
X-Gm-Message-State: APuU4Z/Uxtsx51Ox/KhPbWs0fjYJKtZLN8MedZKTLb/mtyDcHAkchymT
	nacL/6jgeGMxxGVQEji+mW2+8073WSxT+SLmQw1inGdccdCWSk/cR5Y0Pqad9sjD
X-Gm-Gg: AZFdTZegW5JY6LuMuRc4er5+V57I5cwwLQZcYcmK45uWwPoGmOgJApNt7A0yudMUOP5
	AMtZo29eSVyWmdvrQYimd6K7f6CqLNc5V0RM6zCpT0FjhXMMH4f1GQDFjpAhCVQW91gTXefGHAA
	CjyZWLkenKoiGXlxRrD/1Owb6RG31jmlvFGQ9XMHdk/o6h7B+usxOVXRGmP3FHkhzjyPVtZkf9N
	Htq+aUEnkog9nTkaK1b1T2awOrupaclx3UgrJBekhX1ZbwwGzccqxLOdrMOFWNbBVs4BIfzlv4N
	5a0jMkukPis5OK1iaUdNh3uqBjech0Z8vOh5GWUhMnPr2rQLoajYaumucPj0buZqCUM8mzapASz
	uzNVUrBW4/IZKbWaiktcBO8+cis2C2ESnUaXMLahOMeaL+WeO1z7+Vf82I0/bm/1AieHGfTwpav
	X/G5UELR+HVx9zQypiWrKpiFheB/qTWGWIl8MNPM9h98vhpaPwPAtNXD2fujfyyeOybVZujlYtZ
	L8yy/hsCkusyHNMn7+vW9Ylgz8rh1OLqtI/XOW4GG4k7D34n2REEHC76n2K43bSuqj/3UgLyoYF
	u9J7dXzJgvpaRdNcm2bgRAKkseQhMvxi+QqXf4Qa
X-Received: by 2002:a17:907:72c1:b0:c55:45b4:e7b1 with SMTP id a640c23a62f3a-c557677e00amr474993166b.1.1796829620774;
        Wed, 09 Dec 2026 07:20:20 -0800 (PST)
Received: from kordpc.lan ([2a13:e746:396c:c600::8f9])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9a4edsm91119366b.87.2026.12.09.07.20.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:20:20 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	bcm-kernel-feedback-list@broadcom.com,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next 2/2] net: bcm4908_enet: disable BH while open() fills the RX ring
Date: Wed,  9 Dec 2026 16:20:16 +0100
Message-ID: <20261209152016.3293927-3-kudzo51@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209152016.3293927-1-kudzo51@gmail.com>
References: <20261209152016.3293927-1-kudzo51@gmail.com>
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

bcm4908_enet_dma_alloc_rx_buf() allocates the RX buffers with
napi_alloc_frag(), which takes them from a per-CPU cache meant for
softirq context. NAPI calls it that way, but open() fills the whole ring
through bcm4908_enet_dma_init() in process context with BH enabled, so
a softirq that allocates from the same cache on the same CPU can
interrupt an allocation. With lockdep, the lockdep_assert_in_softirq()
of local_lock_nested_bh() in __napi_alloc_frag_align() also warns about
such a call.

Disable BH around the loop that fills the ring, as
__netdev_alloc_frag_align() does when it calls the same allocator from
process context.

Fixes: 3a1cc23a75ab ("net: broadcom: bcm4908_enet: use build_skb()")
Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
---
 drivers/net/ethernet/broadcom/bcm4908_enet.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/ethernet/broadcom/bcm4908_enet.c b/drivers/net/ethernet/broadcom/bcm4908_enet.c
index 21b228c197b1..10f0893fb1da 100644
--- a/drivers/net/ethernet/broadcom/bcm4908_enet.c
+++ b/drivers/net/ethernet/broadcom/bcm4908_enet.c
@@ -376,14 +376,18 @@ static int bcm4908_enet_dma_init(struct bcm4908_enet *enet)
 	int err;
 	int i;
 
+	/* napi_alloc_frag() must not be interrupted by a softirq */
+	local_bh_disable();
 	for (i = 0; i < rx_ring->length; i++) {
 		err = bcm4908_enet_dma_alloc_rx_buf(enet, i);
 		if (err) {
+			local_bh_enable();
 			dev_err(dev, "Failed to alloc RX buffer: %d\n", err);
 			bcm4908_enet_dma_uninit(enet);
 			return err;
 		}
 	}
+	local_bh_enable();
 
 	bcm4908_enet_dma_ring_init(enet, &enet->tx_ring);
 	bcm4908_enet_dma_ring_init(enet, &enet->rx_ring);
-- 
2.56.1

