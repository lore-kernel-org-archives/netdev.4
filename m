Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796691895;
	b=mp+7PQtQ2PfzosVqWlj9FUiU7UrwU+XL4vQ58NAOK9ZcPFU1pQqEwAWGHK6SOVA0uovf
	 Pp44/LHkufWw7oWXYBJcZxB6OnIbB3xAg5ERpZ08JrYchBAf/kYwZzZZU6yn4ePHmUL2A
	 EDGkk0mlDN6+uHVcp1EpIHFovHgboa4l/uwDGXcMRIZXb/P6HJ90d09fZXsA3AxYj621I
	 IEK1z0lIpBTiIddhVaACEiuCTzJ8cHoBldFrorSPGdLF6oCcRYr4mjiqmoiEVdaInVDIM
	 i9ZU+qDimpFUI2YfDqhb2y8srKFWGqFMerm55abPWA7YSx7dWizHNJvoAyOj0D3Sjmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uNBORuDiGSVGuUOIXn7BbAu7MHN3Q5Zp2XhkKw3PhSM=;
	b=AWPVuQwHKkk7ZiX3R5ve7uMNYU62aRUegItmINFP0lj2rwVFA8U0+0GpFjxxvNU50662
	 F0UTN3lL/dt00AL/qhDS3WJbiL9dI/dQjm6IRW8Dmw0c+DwFQhFeHP5cmuMGCC2OvNvmA
	 Ch55db0m3KKkUPVC5PeWzcxw4BnUEa+q1+nAm8qVkCT5VHqM6rj0Un7tirHiKK0PvkAfB
	 1up71otg//uv2SUiB4yGEYv8cQOoqWE7p/VZhXPJOS5ppHdOTtw78pu0KZb1yELHl/exp
	 0ZzpEvM81b5v7l4TCJHjvnB+3d5wevmkf+evJEGxvgus3B4CUJCNWWv+Ul9PVLjGLeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xeJpv4Vt;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE224606A33A
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 01:04:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE224606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xeJpv4Vt
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38190551625so5258400eec.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 17:04:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796691894; x=1797296694; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uNBORuDiGSVGuUOIXn7BbAu7MHN3Q5Zp2XhkKw3PhSM=;
        b=xeJpv4Vts8Hbsg5BcXx/m/i8E+jEFg8OwVvk5WGOC4Pi2mlNPLcaFa9Sg35yXAx4J3
         plShSXTpJGpndrHHaOMr3m9is0bs3UOAtCWTpoPteWQxY8L3knfOyD087EbHg8Ug9Xhv
         LsErMO9uxXvZszAC/uRJMFjrX5jqpaFLkx4QFPTQib7jVPbdQ72JnCgVKnvuSJEMTT32
         ZOLTAWK4rYPN8LJ/zlobjNHvLkH9TIFXr2PMgAKvLjKKnKIKWHCs8pbOqjVg/6M1ouMS
         Cv70y8M64BHOIUiletVUTvmzxD7cxDiDUzLRStdsfpZ8eTGnTzVileT6FCVXhdxv4Sqn
         CdPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796691894; x=1797296694;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uNBORuDiGSVGuUOIXn7BbAu7MHN3Q5Zp2XhkKw3PhSM=;
        b=VXhc0BKIqV2MqLZoOnST2Qe7zkpiCwv5ljp78Y2ruZaQPmXaFfC+cQqc27igbStJ6A
         GGkywzxdlvNPfliY6gRDz1olWr+r5vCFvfvaCKGN2htgp5skSIqVE3fz4sYQVVa+E9Ss
         pXQiZyZ2LwDrm+TJZIErfXQIMPHuPFf4sxrK6vrlHrLoyx/g+KGrlXZZ2lY5lOxLtiMI
         g0+3Cz9ukJvYbs3ZfVtkxTB58gqZGGPHoLvmA+dE9vdD26pZZpWlZHZTtUiHwwZcg5KD
         BgzEIRTIZn9XLPfBUOeRcwTJsb025A9rhAHM0AdIEuK0zIYngMTfgpYPh1adCrjbhMes
         fGkQ==
X-Gm-Message-State: AB4q+uF8ubgLTSbmmWAmF1nXkH3WsXcpu+G6Xwa3PyGmWFqZ+z168Y7u
	STXtDHYNVZWZ+32aJZInldhMdw33GHBSomK93fgBBXMRQ6uMCG5D6YA1SF4QpQ==
X-Gm-Gg: AZFdTZdC54c85s6LEvWk+aVLZc+YV3P4LFyIF0ns7ipnLjY2RQSpPpO+zBlARY+3GtE
	wFkiPWLUsFYOr/Mgu8LzQi0kN10xYgAme3b8rrU9/DfTm6DOBn3Wv9jXuJTm9K1CY98ScEcPq4f
	JZqXRqVbET+qQVEPm+pVGyqXBEyF2I8IFfIikFpkhUHCFh6jCkLUEYtz+idEar2vHrrmlPgg8vP
	6z3kSp1AFPeONrxLNiyKYbaTOMzdM+26bRJWSBAjsLc8Fgbcd8zAYv1KCAkzxExHFmoh3/rp3ti
	a0qNgdHAK8HjM2XLIzESYCJiaRm3uxLff9RnqtPKqbHtdyCDVi2tY9br9FgIMbyrPst7Kn1QqW3
	nKavIwAYu4Y8J1IF+2c8TfAmyfyqKoFHUR+E3KnZfUEoyNruHig+dgTiLkMmEeKzhAC54pbioMR
	mDJXrm70sy1kgw927gzRD5TRKA8qwvYWsqjVr2jKFRdpsT3uNR+aIVi+880eZ5XEdH1UYZUXtMV
	Jq6ctzRg2s7ZB9xtCvbJXR/VEO0pdxHmk8f9M84E+nSFQe4dnnODQzgkSKvv3LesR3drV1uhK+f
	YNOF3y4GI/vMox0OLjLz6BXoV1qO2w==
X-Received: by 2002:a05:7300:2d06:b0:386:a7f2:88e2 with SMTP id 5a478bee46e88-387521bed53mr16968036eec.23.1796691894010;
        Mon, 07 Dec 2026 17:04:54 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm47846271eec.8.2026.12.07.17.04.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 17:04:53 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Jijie Shao <shaojijie@huawei.com>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	David Yang <mmyangfl@gmail.com>,
	Herbert Valerio Riedel <hvr@gnu.org>,
	Danny Kukawka <danny.kukawka@bisect.de>,
	Mugunthan V N <mugunthanvnm@ti.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	linux-kernel@vger.kernel.org (open list),
	Manuel Lauss <manuel.lauss@gmail.com>
Subject: [PATCH net v6 01/10] net: au1000: recycle RX descriptors on allocation failure
Date: Mon,  7 Dec 2026 17:04:39 -0800
Message-ID: <20261208010448.2916600-2-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208010448.2916600-1-f.fainelli@gmail.com>
References: <20261208010448.2916600-1-f.fainelli@gmail.com>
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

An skb allocation failure retries the same completed descriptor forever
in hard IRQ context. Return the buffer to DMA and advance the ring even
when the packet must be dropped.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
Reviewed-by: Simon Horman <horms@kernel.org>
---
 drivers/net/ethernet/amd/au1000_eth.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
index 8682323d693f..cd25248f4e3a 100644
--- a/drivers/net/ethernet/amd/au1000_eth.c
+++ b/drivers/net/ethernet/amd/au1000_eth.c
@@ -788,7 +788,7 @@ static int au1000_rx(struct net_device *dev)
 			skb = netdev_alloc_skb(dev, frmlen + 2);
 			if (!skb) {
 				dev->stats.rx_dropped++;
-				continue;
+				goto next;
 			}
 			skb_reserve(skb, 2);	/* 16 byte IP header align */
 			skb_copy_to_linear_data(skb,
@@ -820,6 +820,7 @@ static int au1000_rx(struct net_device *dev)
 				pr_cont("\n");
 			}
 		}
+next:
 		prxd->buff_stat = lower_32_bits(pDB->dma_addr) | RX_DMA_ENABLE;
 		aup->rx_head = (aup->rx_head + 1) & (NUM_RX_DMA - 1);
 		wmb(); /* drain writebuffer */
-- 
2.53.0

