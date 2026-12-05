Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491374;
	b=CcXGzoRcneagRUdlNFGQY5t2pCC+xj0HSbIM/jFum7WwSVuQoJR2bIdSM9d9X4qkqOlV
	 sHOS/ljuesoTU6pstWtUoHWB0bytzxN1M4qPNb/MpU+f9Jby9RMSc8seqYT3hG/qPIy0+
	 RbOR00cJzVQPsuD7Pv4SDrZ+692b0XvgY9lOqhWdOknuiMksRnmxW1T/VEvzg0VDQll8T
	 Kl5lt9WNm5enD1Lfp+h86vxULgfhYPm2Q4xFEL+ukmTngwrhrFbenVFbm3iH75O0hmkkh
	 nKTvdx75JpfeGCOOW2REWjPWpu37LUZ9J4wO52RNS7gN4+MyLZeCszSL9p0hC7xqJdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491374;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sMeMzEf7xkuSpWsnUVAXUmg9Tsbi9qlCNNlK1EdMteM=;
	b=MrzxkURW4jnXknQi8OmiOTzRXaO1qRyRC3GBeVnxUmCkJ04JuRFhjh6KA74IdOp97+qJ
	 zB3Vk776kVSdMfBBYTLaKHPRfVhQljQiXBtvkhs7bQsDkv4tqNy3d7Rtzg/wTxFieHbLf
	 GVaEZY/rtCQcegiszGXAxsTKBmFGimwb5x2G9Oba40r3ajCcz/TMNneXE4L+Ctz1XhS6W
	 I6ob2vfqvRevv4v3L6lysZHEzl9wLby7jWcxH4o/TBZbm1EUqgFFznZHL6RlY0KAqtCVe
	 r4lU+n+x0k5KA6Es6NcIXpzFtcFP/K7NZIKIL9zL5KbptW9ruE/aRyDUPIhww9/5+Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="FOc/jDvu";
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54508606A332
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 17:22:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54508606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FOc/jDvu
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b43d30822fso1270130a91.3
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 09:22:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491374; x=1797096174; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sMeMzEf7xkuSpWsnUVAXUmg9Tsbi9qlCNNlK1EdMteM=;
        b=FOc/jDvuPIpbhMSdPjpyNeV2w7RLk2wAfnbKX3dR19KU2UvQQXIHWOOA/MOtuuhBx4
         P61A0H2eLCd3jeNL9O7f6S6CVD1i4GIsDetolN2z1rwXFEhNwEH6X/4bswG7h4JaDN0R
         S4N3ZyUYWRbYiya6AV7+RMZztXa5rT9Q+ndZVU+4CECdI88yE+wKm0aV85P7VMfzngB6
         /adli4PETyfyqHK5DdFVRrErK5sC117jiq9JTyEK5+ZnZRvMRmbMaId634pZ6bY2Ukap
         YILRtaJ7tNsfN9fvg0S/hhlryOWjlEKCCjNK220qBj40uay+HIL4Xg9KYkTH5jIECRgg
         qPeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491374; x=1797096174;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sMeMzEf7xkuSpWsnUVAXUmg9Tsbi9qlCNNlK1EdMteM=;
        b=oTAL55X/R3ImOzc8C6WSu+NgjCybQ3XKRGkk9GPpAaNN/FkN1D9corjxk5k816KZo2
         AX8sKmervQZ7hgG0eSlbJfCM/fE0QEmqSSKnC2lwPj0aI5SctKw4YjmoM+t4FUvdHoGp
         BqKFk7e3UN56RXLdmddRZS43+aRqy2X1WBaf3zp6MLcn+uvy2I0BpdvHYFoQ9XMYmMzR
         JcP3dRBTU+hOagWYMzaV2z3c6/cX3wJu0jnWvjIBrzENh5f8PkuAof5fnWZLlto5uT8N
         Qi9hPUCt6rV+ThKI8KG3SmcSOjm+LtfMqjct4147TiAMsb1Ls3JV3pUMqMiHwjtKgeWv
         tGAA==
X-Gm-Message-State: AB4q+uEDk4xdLhKQTAO45usLWyac2avcuGr6TbeovXOfVu4MPkxcPPqP
	9Evi/pajZGS+UF63QPKCiKyFD63cbBoR1eWsMNnfVI9MHqL5pnbQI7Hc
X-Gm-Gg: AZFdTZdrfi/8BGGQ2R9TDNmOYTlv2GodqhbYUbaDl+eYyKsoJhMmANz60e2WPRB5xUC
	27ACNHLDqOprmLFOKpeafAB2q40noq03xTi11lYSlDNxSy4GZAUXi5n8gwKLduoLoAr/3xHGb3M
	/aqxPwO4XX6mKSXSlp8wjx3EZg5TH4dfD/pXdR1aJ1INRR918wC5ghl5E/aKrEHWLclEz1op784
	OSiJOwBUJqFrApKcETpbxmlK8dlyTDtBHfWsMXs96ltwuooAsQ9s/so3pF3dts6NpquIMbBipdj
	MxUnctD4eULUI1h91zCflkrIq07efLhF5FOHhM1c4/ctPyUoATX+DsfnTxEXGfnDPLmHd5/8qaG
	RFT6bRj/9mGsjDmKw2Dx2ifHs0zD5xgnyef8pvpIXmdslq2UNgBTbJC70zjHbuFMt/JfMfWoY24
	kF/zyaPKD3uQUcM/6ka8rRKkw57zU9nyfLNsDdZanLaE7wnycX7XbR0czGyhsXgsJtJbciR6mt5
	nBIlYExNJph33xQnAOCiwR2As9OX081qL7ZfypG2/3pyuI1NI5kYZOpBhDvOlAcRxjmoZHJKer+
	h6Cmgmjmv34xQ3TCvLeuMq0cbJtA9EIKFYkPpgNIfW6INtCneWkJMLgrMVvIyQ7R4y/FDlT/k7F
	RbIPr3KXDyCOCu+uSUFeKi+VCuncJqsGtnfBIatSRpXN7
X-Received: by 2002:a17:90b:1d45:b0:3a8:495b:d64b with SMTP id 98e67ed59e1d1-3b5e054c21emr5171119a91.4.1796491373749;
        Sat, 05 Dec 2026 09:22:53 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f48e:f199:3436:a1e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm14863602a91.0.2026.12.05.09.22.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:22:53 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	Gleb Pesin <dormancygrace@gmail.com>,
	Ho Jie Feng <hjf3108@gmail.com>
Subject: [PATCH net-next 07/13] net: ethernet: mtk_eth_soc: use BIT_ULL() for the required clocks
Date: Sun,  6 Dec 2026 01:21:46 +0800
Message-ID: <20261205172152.3142989-8-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205172152.3142989-1-hjf3108@gmail.com>
References: <20261205172152.3142989-1-hjf3108@gmail.com>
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

Prepare for RT3883, which requires the fe clock.

required_clks is a u64, but mtk_probe() tests it with BIT().
With fe (11) required, along with top_netsys_warp_sel (43),
the probe fails.

Use BIT_ULL().

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index 4099d7c426..83a829bfa0 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -5266,7 +5266,7 @@ static int mtk_probe(struct platform_device *pdev)
 				err = -EPROBE_DEFER;
 				goto err_wed_exit;
 			}
-			if (eth->soc->required_clks & BIT(i)) {
+			if (eth->soc->required_clks & BIT_ULL(i)) {
 				dev_err(&pdev->dev, "clock %s not found\n",
 					mtk_clks_source_name[i]);
 				err = -EINVAL;
-- 
2.53.0

