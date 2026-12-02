Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204051;
	b=SGK27nkjUJ/0v6H1AEaSTq0T2WJzzTQ7v9wSJpMZPT7rGLC8UrOi33KqIpHggO81kXpB
	 kx3mdEqzge2LOwUEKH3+SKglKmW8ob/Jtve42Nbm0F6tV2a5twnghhzUusv3ByGAQ8+4D
	 hJxnitOORdgI2/Z/JqsorOZYb8f327Z9ziJW+o3uWu9yX4WnrnSyr84cziDlT20XAWcPG
	 7JM4kYfVf2WQOIGjeNFgmD4470yRqLZABYJSTd7hnCWbXp9kP++yA9mL+yZMI7GiqWJzg
	 e29Lx7AfZZg+Jxaf5wJT2SuPFK48y3ne0WrkMv6U71dhJq1rfTJfAgIqCd0KysvGIJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=FGHniW8WgJfITzEbsi3PlZFIUvh/Hg+sI6Rk66Xoqfc=;
	b=rlESNc/hUIWiFox9r1LxHA1kbBhByXx/eQSZCV9qgUTZChBEKHCutDpW8PLk6k1ezm2c
	 OiUFB6TkAGU48Fg4k2CWrLXLcbTChjgMMNV5w0ZDz8lHp5XCfA/SDNhPIaGajUgnOdHFW
	 07O9iOt3snBfwmXLGEI4qG2qTubsgNo/JmyFa7mZMRDJ0kPY+4CpBXPO5RvktCvbUYGse
	 3yRVNXC4bU/dPCUJARsm4ogLjRHcT7IWuz2IeP+xKX8cMoNiAEtbDDUE/2QmwImk5PKwz
	 +sYZRb7B07G06eAraXuTepu2lNhNf7X8BzPR+1WHbnp5UnqYPwAA6fl0YLGsap8bohA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KqsKmXa3;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3150606A32D
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 09:34:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3150606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KqsKmXa3
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so107293065e9.0
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 01:34:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796204049; x=1796808849; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FGHniW8WgJfITzEbsi3PlZFIUvh/Hg+sI6Rk66Xoqfc=;
        b=KqsKmXa3OMhwLRreVkQ32hP21BwmtrAibSNcRGhimiQ4qsTCBFxjB6YxdwhyACXXGL
         CB0TXgmgr/VHS4oXV/Y1wvTbivQKPwpCreyitEjk9dIJ2p8EemaGhngEBnz7KXMwu1YX
         LBrvRs5epEmxfGgUjSQ49Mi6oNPxceBkILQYesKnyfwL+7x5eT5G9/rVOyur6DIfHDm9
         Udy7BGHN3AyFAme9hxuGAZqKJtiHCA0c7xgq6YG+uOSJnGtlUi5DEctn+uppf1MoER19
         J6JAE+WE06995yIIKfEQ/Zaz2hPfq7D4QWRywxzkd7oepsxW627je3IrfEfR0eLwJaeJ
         3WCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204049; x=1796808849;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FGHniW8WgJfITzEbsi3PlZFIUvh/Hg+sI6Rk66Xoqfc=;
        b=Almw1w4DuX7txC8cFhMin3kSKnHoMg9LCK24o7kniAHZYIdP0euLooG/VjadM7lJTQ
         F5CTMG07bu7isuE0ss8l2BP+68R/Nk1misoscgj1q2RFMVzj+SJF4rv4CruLZEx2HSeU
         mKnh86FuQ7goUp9uGHXA0v/BQ/rmQftCwL9WktPm1CtshRZetGr2paA6ne4c97w9qTK4
         iokn6wI+Jhe4n1zlJXwox5iBnyhPTsqe1qMXi4W0nqleMK89xpGXkxTz/NB8Ozd2A2dB
         vgjF9v1ezGHJbe+MWdc+JfttenitP1/kl1NFhnNcGMX2ue7V0xPDg2dWipM2NkeGHNZj
         IGuA==
X-Forwarded-Encrypted: i=1; AL+hErFtbUuDvfSWVMdGf9H/sZkGx9IzRYGJK8ai1NVhmjMwlfSCz+X1nLpWd5JO1yyRs3I+c6/0VyM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/iosuyE7j+rp0QA4Q+EdQweDb8M20HlHCrYIj5wBSFyw1xD4mN
	yN90uhVbaONLtKlN/FSHzeoPbwk9JKj3qsAe07ay9kxOS6z35cZk9+iB
X-Gm-Gg: AZFdTZeNLg2DtkrhRLh9tEizqE0iTwJlTlixlWzPF1DhWTFsrMYOtr5FkmqAUMJcPNz
	ISk0GfOkzHqmKDvkKOO7/0HfldbTS68IildF4rHj+/2AXcahRAQmy8PGmSsB4cqcL+xht9+A7qu
	J7blMrPRmqDPkSEmMJla4d5L7aT0aAcQs40Npqd6BF+hfZZGr0PgXrvL2JRvAYsm3sZJOxNfEjf
	7XgOdJBoCJyhmmFnasrl0/tRR1S5LeIq5bab/s9ZHT5KFFlRftPrUfHtvq4rr3J+bXOj+cAfUst
	vtHFGRN/98rt4KnZ1eL5DArQEq8K/33EFsiGfYbBssZmb8TYCBC0OjWmg5p3vpoabmZ46p0Zn1T
	tX24XyicOGYPtzkp4MI5tuVMO+Xfaowf00wpUkSIxPjfu1yWeQSalBlGbJO2ePAOtjMywch/3Cx
	DSBUlVQ8Wj6rdoLXCWRt9iDy06vQiW8s/TcRIq6cf+HhtW5egXD2ZAWMG/2ga5QNfeOfJfQFgqG
	0FwhYyoxEn5GZ2ydEzaIgjpVI/LrfGNU8PLp4mnffiWcCRzfPNw1FiKuf9Rt+vcRuce4IggxD6Y
	sVICjG1DazwtksPDGtJRjZR6CD/t5TP3sECNP5cYNiDxqj1sfYZn8wyjhDfeHD0PuuedyXfCv4G
	tKMhtP8/5quQA0KiYQDrkGZaP+mU5xgxuBC60CpzEddcvb1lmHf/ErMBZC2SM8P/xQbNUG8S1iW
	Q=
X-Received: by 2002:a05:600c:1d8c:b0:4bb:5345:606b with SMTP id 5b1f17b1804b1-4bb8882358dmr782400355e9.31.1796204049312;
        Wed, 02 Dec 2026 01:34:09 -0800 (PST)
Received: from iku.lan ([2a00:23c8:254f:fd01:46f2:a7e1:88ba:8a31])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b8b7888sm76203121f8f.42.2026.12.02.01.34.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:34:09 -0800 (PST)
From: Prabhakar <prabhakar.csengg@gmail.com>
X-Google-Original-From: Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
To: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>
Cc: linux-renesas-soc@vger.kernel.org,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	Prabhakar <prabhakar.csengg+renesas@gmail.com>,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Subject: [PATCH net-next v6 01/15] net: dsa: tag_rzn1_a5psw: Drop redundant ETH_P_DSA_A5PSW definition
Date: Wed,  2 Dec 2026 09:33:42 +0000
Message-ID: <20261202093357.15693-2-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202093357.15693-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261202093357.15693-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Remove the locally defined ETH_P_DSA_A5PSW protocol value from
tag_rzn1_a5psw.c. The macro is already provided by <linux/if_ether.h>,
which is included by this file, making the local definition redundant.

Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Reviewed-by: Vladimir Oltean <olteanv@gmail.com>
---
v6:
  - No change
v5: https://lore.kernel.org/all/20261120002549.1908299-2-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - No change
v4: https://lore.kernel.org/all/20261104182105.1102555-2-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - No change
v3: https://lore.kernel.org/all/20261014131906.990077-2-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - No change
v2: https://lore.kernel.org/all/20261001154326.754314-2-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - Added reviewed-by tag
v1: https://lore.kernel.org/all/20251121113553.2955854-2-prabhakar.mahadev-lad.rj@bp.renesas.com/
---
 net/dsa/tag_rzn1_a5psw.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/net/dsa/tag_rzn1_a5psw.c b/net/dsa/tag_rzn1_a5psw.c
index 734910156dc3..aab0ec143c77 100644
--- a/net/dsa/tag_rzn1_a5psw.c
+++ b/net/dsa/tag_rzn1_a5psw.c
@@ -24,7 +24,6 @@
 
 #define A5PSW_NAME			"a5psw"
 
-#define ETH_P_DSA_A5PSW			0xE001
 #define A5PSW_TAG_LEN			8
 #define A5PSW_CTRL_DATA_FORCE_FORWARD	BIT(0)
 /* This is both used for xmit tag and rcv tagging */
-- 
2.56.1

