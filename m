Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551512;
	b=pYSeuYnQksd7lb151GJXCYvrAupx6BOsoSHDeCWEFjoF2CWVqzTtbfbOD4eCQe39FRc2
	 9Nrf8rLQiUMVBUAQFb0EqpoNWErpeElwdvvEouROCsi0lfWSZMW6TAOYjjghLnOyPG8G+
	 bwrrYTUqxBY5DmVxqyFvpPfvv+fLkA7s5ycEUGy4rdkjxi2W4BwWZVn24CVc98UPspHgW
	 K2mffjlYk3wTKwFLvcq7LBwOmWnGqcoJ5nkLOI04CPGxptVmlWW6S37zSbvvIzMMwhjzY
	 RurvHWMyFI273QYSHbnJPRU9cAPwggiD/tHQ9Dxp03NKfXjiJYfjuppP1qUv5obu6qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551512;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=K22uRGT8ZOZScmBQXiXdwNwe0WYMUKvl8Vvd18ACa6U=;
	b=AMhBdgg5ODzWYjmq5hk5942AC6X7tEngLjVTL1Slz+f6yawQ4NJudh31nfC3DbrIetaG
	 lloQcaBC9UR/lndRoPj2zA3tPezRCM/2UwVdGB3W0pXZID9oz4zbH8/MS9CDms4Zzat3D
	 benOx+K/0vZhXtdkTEtfQqQI3hkaQZJFo46ZKro7pA1A5hH2HgQfv+p7RmGVJXlhsni++
	 9w3UjKQkCGfv5Pm5XWJs7sq75NdQa5x0tF0EKnj1SX0OLj7lKomcecNKdPTBfQbtAcVP3
	 yiIYDTiHLlfFAuCnprmSAeXfdS3yuk7T+spygLlkZhgqqKReBPrh1VaydV5VlzmtmZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=fSpEiBzB;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5CA6606A326
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 10:05:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5CA6606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=fSpEiBzB
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5329af5fa7so159612666b.0
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 02:05:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796551510; x=1797156310; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K22uRGT8ZOZScmBQXiXdwNwe0WYMUKvl8Vvd18ACa6U=;
        b=fSpEiBzB+8txl3yOJ/fzNw4VFH8KZmhnp/o3JeEp3fHMajMnuBQLJPZzttPUG+9xDr
         hHaO0Zb8VcJVRCCCuzVGaUY0+vE9e7WnDaaG/fyBjHqNDjjRY6hbfBXgpWp5euT1n7BH
         74ABEwQeS/IwxBP1sGp/FlZ2EyGKvq7O/qECSRoZFsN0ZLEaxDLEL8nXiLlAJv5//gAq
         JI+1FYInAn9caYC5XWw2UynMP9cukopgnglSrW9MaJ+NPqPFUT9OcjoDXHJ1UosaXXwc
         dGgIHva4fU6qFy0dkfHELSMyIWuf3fLrxWWjUGv2mPGx2pIrfreKYqispZn46ktHiQBw
         jSmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551510; x=1797156310;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K22uRGT8ZOZScmBQXiXdwNwe0WYMUKvl8Vvd18ACa6U=;
        b=XBUPkyJVViFKFv/lqYNwmseaX0cJCRw0BqhOOs0OBcU3Pf0uXYZDKkUwC6c8ke6Wuy
         fnALg5KTdnI2CHhBKMM6/uLhoHkSfgcDRNxr6Q4L12sV/R/qnXl0NldVtllaVsG2zw69
         BqHYVrPq1XkUGbaXJxH42m7elJGMcrdy3zjA0uTgnMTosO2/3uALHcYDMsKfNhaatDG2
         qyTjbT/ncRlxzia7oC7Wj3W4ROtRcnGzGw8tVu/CWBCwxWMnWssArxKG4FwVb4zJKs7k
         FvSKHzHQ17z3CBfDiqTk2UgD7OHsKhufVwacBVZHYTkh9L8/47EeTqJekhGTXHhsk4l/
         o0Cg==
X-Forwarded-Encrypted: i=1; AL+hErFEYvi3zXfj8pBEv1nkXcHyDmsvODGMwwQ4Yki0Y+Yg8ECAvCY4t3XF5oxUWRBYlPBu1jS8YYc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8aKPGz5+XqOXQLBqI9uY9OAvygvI5FHqUtVBncGqJXSf5KfTIK
	AFi6EIchk9bM6WBh6Ze+pP4b8od1xEpYvwnSVRaRL7dCBb3susmgGC0ibGzOtq8s4g==
X-Gm-Gg: AZFdTZfiNwfzHM/hpWq7RBZm5YIzHnL07I34nuf+r2ylJkqdbatkiQi6hGZoIlHWG36
	l+wswN+raYe57Zgmy2tuaMqmVbkOm42C927fsErCl7aZaGm1r/dDBxPJpzgCLmWz73j6Dw+xekg
	S4Ns+CteDB/oLWYWO3lrfWK7uqlaGS9qMCllUmFRq5W2vq65VNtNXiOGGiZ8PMr3/mDEiwByy2Q
	TRmF1YlT4FvZYgEWKsMVQCfROfxKqC3gfUJnkePBhdBHAaVWE5qlAPecML5c6zOW1pKxYKDp4Cg
	TSPq1IwvJ/QNUz1fbARNg+pYqKsbXTpb91BiGoANWcxcTTqthF7JVXxiqM1XKMD8fiRJ9lbN1E9
	iAaFOhv3atLD2tLwNoGRJtDu8LZXyNb4MtCz+/taeeUrQrMocjsRirLUGQlZTIG6jYCd9HB4fbz
	6xbf2w5k8DoU4n14Px40Dh1aVMIPJn5gx58t3fGWDsbTx0iB1igFt2E0SYv3Z6GryrOMV2GA7Nf
	7j7sS7PU6NEFjOI7QzuHKD8SSHLcTmYLNyP0BY6vyGYayW2k4QBlIGT+8Sbu/iBBNYYUrHNunrc
	qcwbfIQ3yVc/6vcmTtOlS+rmnnGrIe8H5ImDCEfm4zNghe345+kC+KFDk3uwVkU1g9WfJZ41da9
	z/71+KHRLA8prfIMh3TH2D4bHeIXTvwi5v1LDcWt1PQxDJ9Q2Hr3mzuwBwhOGYURhAUo/NYsb+x
	Msdwx2MV3iRD/7iLuj0hSW2Ma6jDnNA3a0zxo2VOyltK61K8fqUB1bIXY18SZqaihREa7QEcJ9Z
	6oVUY54TZkAbj5S+p2Y2opi5mn/NiYYundZTa7INzf0/gWOxH/8yTYXL2VykH6/6KupiGk/Yi4k
	53rz/sKnD+YsM3er0QNniuuux1cIPPFWt/TaX6wj2w8=
X-Received: by 2002:a17:907:2da4:b0:c55:5609:405d with SMTP id a640c23a62f3a-c555609421fmr27000666b.40.1796551510191;
        Sun, 06 Dec 2026 02:05:10 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54affa7c.dip0.t-ipconnect.de. [84.175.250.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2baac1sm329371166b.1.2026.12.06.02.05.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:05:09 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	=?UTF-8?q?Alvin=20=C5=A0ipraga?= <alvin.sipraga@analog.com>,
	Stanislav Fomichev <sdf.kernel@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Florian Fainelli <f.fainelli@gmail.com>,
	Pawel Dembicki <paweldembicki@gmail.com>,
	Tobias Waldekranz <tobias@waldekranz.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Russell King <linux@armlinux.org.uk>,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 3/7] net: dsa: do not take a bridge number past the end of the bitmap
Date: Sun,  6 Dec 2026 11:05:00 +0100
Message-ID: <20261206100504.1409651-4-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206100504.1409651-1-julius@bairaktaris.de>
References: <20261206100504.1409651-1-julius@bairaktaris.de>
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

The bridge numbers in use are bits of dsa_fwd_offloading_bridges, one
unsigned long, and dsa_bridge_num_get() searches it with
find_next_zero_bit() over DSA_MAX_NUM_OFFLOADING_BRIDGES, which is
BITS_PER_LONG. When every bit is taken, find_next_zero_bit() returns
the size of the bitmap, and only "bridge_num > max" stands between that
and set_bit(). mxl862xx sets max_num_bridges to 48
(MXL862XX_MAX_BRIDGES), so on a 32-bit kernel the 32nd offloaded bridge
gets number 32 and set_bit() writes past dsa_fwd_offloading_bridges.

Refuse a number at or past the size of the bitmap; the port is then
bridged in software, as one beyond the switch's limit is.

Fixes: f5e165e72b29 ("net: dsa: track unique bridge numbers across all DSA switch trees")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2 (v1 5/6): unchanged.
 net/dsa/dsa.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/dsa/dsa.c b/net/dsa/dsa.c
index 9c2cb9ed2966..4e697b8926a7 100644
--- a/net/dsa/dsa.c
+++ b/net/dsa/dsa.c
@@ -159,7 +159,8 @@ unsigned int dsa_bridge_num_get(const struct net_device *bridge_dev, int max)
 		bridge_num = find_next_zero_bit(&dsa_fwd_offloading_bridges,
 						DSA_MAX_NUM_OFFLOADING_BRIDGES,
 						1);
-		if (bridge_num > max)
+		if (bridge_num >= DSA_MAX_NUM_OFFLOADING_BRIDGES ||
+		    bridge_num > max)
 			return 0;
 
 		set_bit(bridge_num, &dsa_fwd_offloading_bridges);
-- 
2.53.0

