Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798394531;
	b=uwRRxii2iBpddU8AatBulpk86U4Vcn4ZupR8cX59jBLts1teXjAr0f8ogxGPvrS7hZoK
	 d3BUMxu0abrB6w2Jl6tDlOo4kD4rDyOS2TrNaXz4oXy9cAQN6OdJ+knF1WzfFQpyFhAEp
	 N4ddib73+n8zyX20wh0u1J6tu2mjFJXi18KHmGpB+kgrA6qYqVeqScmw7lcjCZFsUk7W/
	 I6pZ2R2ZmFevUmed41yTuvka9f48XzPvfcstRmYNoPnd4R/jCNsKdoE9kRqb/7BcpuuSD
	 b4u3N5Cp40yNiWU5KRXfFe94hIxjdtRD9nPRQZNl2GEoCdpr8DRjDBNxSkaDe/FZ24w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798394531;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2zkXqrOhTn+OcZtuRtULClYTGT9wBFGVu4hlgflMvX4=;
	b=snONIIBQ+EmAJzVBq8abu9z5e7f0pfUiPtiTniGTPfI3n6RmrneKJ0fqjawPOW+49cIM
	 TsA8i9mX0kIDWsHBfBoYQdU5Uwg/33D4n3wGeldQmt6ORa6vrKLbXfZqBO3rlKu2W3Tzv
	 GMMl+8MA0epAZhEuJvF16xq5zd6bRNLnG44+VTcoyl7bEoZPWw5GbfGc+kZFM0HGFTwm1
	 IhhiRg90K/HUuPBYBqqg/a4Y+0q6V2dbsfqp1KN7DyvHxAHM+I27diaqJsoRsk5RqPhiK
	 a1QKJF6H1zL24+tU6ISCn9Cr3YZf7dTwhy8P6NQJhGBrkGgMuJXBtqBmFO2wyRS7nhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rxculmrz;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97ADD606A31A
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 18:02:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97ADD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rxculmrz
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38d03109f4cso698516eec.0
        for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 10:02:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798394530; x=1798999330; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2zkXqrOhTn+OcZtuRtULClYTGT9wBFGVu4hlgflMvX4=;
        b=RxculmrznJQK/KcCH6meRsbT2e70kKHMKfjf3O7n+yw0LhN6LLFeHo3JS2+GP/oDEm
         1EgO5peCHo71rADTuf2soksvN/uxQFO4t/Xvcp2l+Mh2Cfe3lhGGqPXjMmLwjI32Ox2I
         IAj7mh5Mpjg89IbgfFUaZoX0791+VmNIxhJ5mciH7N6eEzfoStAbrhI0X6selJFNQKdZ
         /sa+bRwmymvSEcxYOR75gBwttV92yamfIXC7FF04sH/MBN+c2mymi85AGEcsONLBGJA6
         KBVCOlu/VltqWgWrVGya3NU6WPP9WU3sPSA/BhmWk3PikNXmR5MaJy3CB7KoARiDhM90
         IGBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798394530; x=1798999330;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2zkXqrOhTn+OcZtuRtULClYTGT9wBFGVu4hlgflMvX4=;
        b=N4U3G1jrROPiVAxNFzN2dO/ntUefGT7/rath3zh8TstZve1Y7e6tVgNnJ7trouIEN6
         RdLJKH78NyiOeGVkTCW4/ypNrIkKFkILb3zp73slhGKhC6AwNCsi9nGP7U1asSss9glG
         Ix64v4fH5J8RHFqYZC0jBFL2EGEsJwpKwn1zPZwRriAGGhEejQ/4IQFC2WEq88ysv05u
         /Vj1xolfDmSyfBAtwCbBSwpoiTdFfi3u3IJnwk7h+NepUPw0bv6uX8PnmjxH/80B9GHe
         lotM9HLMZfpghYUEFhv537chD2UTvXyZq0rW+9lr4qhMY0cy5RbPbt91jpmAFqctMLYt
         qWFg==
X-Forwarded-Encrypted: i=1; AL+hErHtQ3x5NE5nl/L4cJ7HwyznwYcfANEFSN524t8Q8ixx8hbbbL3i0MUWWLBc03MSqzAhcY34bCo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFAuStrgHv6j6GD2+nfU+JhQbNkH8MGLs1RjJG5/xRkTHnU2/XR
	VCx5Y+gB/W6025CRQbHl1hC+nTtVJQw49ZKanhJSBj+o0umeGaOSPtfx
X-Gm-Gg: AZFdTZdwAtYWKXtfzqSr+XLnPdU6Ml2BmHnGzgKhMscgSm8jSrn5aAbS8Fu+30N8nlg
	Dpg1u2/tfyDXqDzlOFbAkpDO/T2Kmz9nBSHogSibIEgtmgrQYJy97eApEBw8MQZ9Z2HEvOJXlVK
	mJLbRoYlJkwdmpyNsj7owrforHQ7Ib4fdvR9+VvUAy211uty3w0wu+QjZplgBI0h8Vjhy6Qwe5v
	lbmKWYyPU7HkKM71S0xeBONczMw+7fL1kvFmvW9zIQ3PRiFQgQme+gMeLYYcJxCU2z8ZgZu4CS0
	PTGPptWlX+tucdG8dyJIPH65UTdk2I8qnFgnjfqqUZhdAmJBrY52/HfaPE7jKmk8A4r8tWFys8D
	FEvidEIpwFJ8/R4RgqVUeYMMkLDRV19DGlQmmT6hmpXf/ClwOYtMBAKlhif8oeOtrcl9xTa1uf1
	LhT/pNp9MkL4kEbp4tn8H5YsaFIuANon9wsUfqjoEJrp87sM4wWH0CXrElnDou9kmfarteqwTfl
	pj2rsoW4aHRy1Nuvtw29lFsJJ6y6MQ6SXCbgZVglddowPy8o+pvZFal1O8Z67y+/w6qD35zHhLl
	uSNcSGbSI7VA2NH0L+ZhXTcf0U8q+GgDqDf+gtiQrWVP+CCSSwgJVJMtdz1qpeoCBE2Bpsom688
	R
X-Received: by 2002:a05:7300:546:b0:389:c26b:7cd2 with SMTP id 5a478bee46e88-38b27827efemr26813963eec.28.1798394529573;
        Sun, 27 Dec 2026 10:02:09 -0800 (PST)
Received: from yyh-VMware20-1.. ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d0f373596sm52638819eec.16.2026.12.27.10.02.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:02:09 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Lorenzo Bianconi <lorenzo@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	netdev@vger.kernel.org,
	Yanghan Ye <yyh94306@gmail.com>
Subject: Re: [PATCH net] net: airoha: ppe: filter shared GDM port MTU by PPE
Date: Sun, 27 Dec 2026 10:02:03 -0800
Message-ID: <20261227180203.75095-1-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261225025717.103336-1-yyh94306@gmail.com>
References: <20261225025717.103336-1-yyh94306@gmail.com>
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

Please disregard v1.

Further testing on EN7581 showed that the ingress PPE checks the
MTU configured for the egress port. With GDM2 as WAN and GDM4 as
10G LAN, v1 programmed the GDM4 MTU in PPE1 to VLAN_ETH_HLEN
(18 bytes), so WAN-to-GDM4 traffic still failed hardware forwarding
with EXCEED_MTU. My earlier register checks only verified per-PPE
isolation rather than cross-PPE forwarding.

I have posted v2, which programs the egress MTU on all PPE instances:
https://lore.kernel.org/netdev/20261227180136.75068-1-yyh94306@gmail.com/

pw-bot: superseded
