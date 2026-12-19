Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797704146;
	b=pNtJOXRTABY8sC5sFR06rSX9Nva1AaTpMDD+6VoYh8+0Jakj7aMbcPjDzeYI+PHIVGOs
	 ZL+Rt5AdKx+N5EbaOVHE9o13zDzNPLgeHY5x9rI83dMESRUH34YVirqKg60wQrMW9yp0U
	 RUGqjmPa05GbtzdsjVw0+T1ywPNaZYm70wukWFpmJiRwlDj+xXNgcFGaHZzVLfWV8cTzp
	 gYnEoDwsj5DbBHCDgzL1JQ0vY5jrT5spJ6EM9yKkRQzxt9P5cu/sWZedAUrT2vpuvQG/B
	 hJzTobnuDWRrCxWGF9OprCL1wAQ+fqTMKAebhnP/13VQqUn+ki65YWLCu/GOphy3xxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797704146;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TSjP+6qvJiSpUoccRppSZUaJpK5vtRqKOvDwW+8ZsuM=;
	b=eJ0nVpcyqVz+qxYxCaX3yBCinZtxru1a3ev4+4TFgiyFqZYKs+ihdialjdZ9kAYHHpOs
	 W7z2y6C6q6cKjYMYtt8FD8ez8MQWOF6NhALmzb0ues7cYHJuPdD3Ik5zRHPICQZAFosU2
	 GDS+2jwUPewPXNsA8XaNgmmMR5Xqn7ovNtkF5L5FU1Yc3PrFSSeWu6djHthRJ0JmlWOxT
	 OB3IKmMCsnK43xjVrimCsPxG7EQM9coFjULLme54yv8PqDKEdPklQM9zRc4YE1XvC/xQz
	 hIxuXRd6Ydu1txwc+zOAob9z2zkx9jmSE0ao7/zYBN1Frrr/BWM+BuMglx5ko11Xx/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X7f+ChJo;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93471606A334
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 18:15:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93471606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X7f+ChJo
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38a1c3c51bfso4540172eec.1
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 10:15:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797704146; x=1798308946; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TSjP+6qvJiSpUoccRppSZUaJpK5vtRqKOvDwW+8ZsuM=;
        b=X7f+ChJo63Q3rhJ+lq08/3IPav7kPHjsD0E+1IHwSqW7IGKwEjyrin/1jmsjfESuAx
         ib5EaUzUNp3r+a+h+5DDD310ux2QGvXkRNA6X5uJ7EUIlKqfvLLFE721HQ7T/4VDGwuZ
         OdCmHS/IIUf2sYXPLhe2daZ21NJmD9TwnEwqqVePcRLTAhgUTw0gBnBzbCOqMR2Tx0w5
         VXKwWhNvlyC8YpmL5IEKAWqJ9uTQVAIxbdSgjFk0BXKGFK2ZErJisRGIMI/1Y+vfDsna
         unevbxaC0iVjTduGZOn29MpxFitB1rtal/EW7O8qClSIIBSdU8A/ccxY2ys/ibd4trJt
         YnNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797704146; x=1798308946;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TSjP+6qvJiSpUoccRppSZUaJpK5vtRqKOvDwW+8ZsuM=;
        b=zgEYmO81YywehlURf/y8vORF32wLpeO0MKSoEINYcu8G5NJKFHX2rXx6lnYFBJIi/z
         gk00laoVMWoYM8xU1xDWdKV1WtutJabGZ/u8p0xX6iqw+yf6rRaf70JrVxeGpRUwDYv7
         amsB61akDdIDh6QyirP+29csFXzYlL4HkqT1DySaOBQyLzOYqkuJntFTmb/PKC7JlRG2
         lP4WPvVufRnIhtdsyLtWYefZo+Cs6CLCnZ/KAANVFBIYhHeZgQfKsIJkVgX8EBtmNorB
         UtEcEpdSCt+KzBbrA5yCmq90Ie3tCEFC1IxMP6sfQpKB/is7NoDFu+6iboWsoTDtr1xK
         ZVbw==
X-Gm-Message-State: AB4q+uGdq1qd3d6kF3hDnHirLAEC2EkmPQzbAOdPD4jPhcmwYRvqFUc/
	hnVnrFeUHGJKt8trd96DcaNjooLZp39R/mSFDbrWAM0W9sh9wrvrofhtedIACpwj24k=
X-Gm-Gg: AZFdTZeLC63SCQsBpxfPUnYR+RcTPFIUeguGA9MstrXfmREg8+7utuyqJdT6dIXjrQc
	EUTOIXxP7UcH8752Yk/h3WRbQeKJcIuvm/8Ls14ec3+bp+ZsJSnC5PMYwDjBgvtcCmIJXTpNvuj
	EyeVT7uoglFoTPbbYLhotPN7q75lzf+lM21GIps1gjNXnCGMxKzlr5Vkq8VoP2mgW5+tSdGurVJ
	qCfJdneX13yhKXjoZDAzBYK3cJO7FyiIKt4HGehdpdNC2ANXl+0gx1vPwoyVg/PlXmv8EkHtVyk
	qv8DsR3+NZKFrdamzsKBoduFVtByDyytP9/vQOic/uty3r61/aAh0neC217JZ1WGzYttMWNJQtM
	/iDH9FS3p0s7mKCafEJRmMvfXi0ptvL3s+0IdKxk3tR9atsqTqoK4TKyhdb7BhPuM8VMIKLik/D
	j6I5j3lhebl9o9LSfEtmv1sLBsQGj9vJzI5mYB+pWTd1Eee9D4IVw9ZpnrP5mXbBAV15Chfu4eT
	Sf9nI/OhwKrDon07FAY+RSnK38bIJOR3HOqTU/S33cP530pdeCXp7gwvZ20kI8jspnIrlQPnNXK
	hKWPXerS6mBLGOC/cdGnJSdcMZwOeYGOJ1dZq4lsEOBZawQGFI1RINCeOZRGPRlVWcfnPFXtf0K
	8Nko24W/fsNAmcOKu1G9953qHsgs7m29jM85nDsZjBK/ZSxMPMnvCmlU=
X-Received: by 2002:a05:7300:6da0:b0:387:474a:c46c with SMTP id 5a478bee46e88-38a9d015121mr2616288eec.12.1797704145671;
        Sat, 19 Dec 2026 10:15:45 -0800 (PST)
Received: from LAPTOP-U20H80Q8.localdomain ([117.231.192.228])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a338004sm10125875eec.15.2026.12.19.10.15.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 10:15:45 -0800 (PST)
From: Jishnav Somisetty <deepspace185@gmail.com>
To: netdev@vger.kernel.org
Cc: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Harald Welte <laforge@gnumonks.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	linux-bluetooth@vger.kernel.org,
	osmocom-net-gprs@lists.osmocom.org
Subject: [RFC net-next v2 7/7] net: require callers to use the result of skb_pull_data()
Date: Sat, 19 Dec 2026 10:14:23 -0800
Message-ID: <20261219181423.3038-8-deepspace185@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219181423.3038-1-deepspace185@gmail.com>
References: <20261219181423.3038-1-deepspace185@gmail.com>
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

A failed skb_pull_data() leaves the cursor where it was. Mark its
result __must_check so a discarded result is diagnosed, including
when using skb_pull_obj().

The GTPv0 echo path only advances the cursor. Its caller has already
made the UDP and GTP headers linear with pskb_may_pull(). Use
skb_pull() there, as no pointer to the old data is needed.

OpenAI Codex (GPT-6) drafted this patch and commit message as part
of a request to implement and test a cross-subsystem hardening change.

Signed-off-by: Jishnav Somisetty <deepspace185@gmail.com>
---
 drivers/net/gtp.c      | 2 +-
 include/linux/skbuff.h | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/gtp.c b/drivers/net/gtp.c
index f84a4f37e..1e1dcc611 100644
--- a/drivers/net/gtp.c
+++ b/drivers/net/gtp.c
@@ -480,7 +480,7 @@ static int gtp0_send_echo_resp(struct gtp_dev *gtp, struct sk_buff *skb)
 	seq = gtp0->seq;
 
 	/* pull GTP and UDP headers */
-	skb_pull_data(skb, sizeof(struct gtp0_header) + sizeof(struct udphdr));
+	skb_pull(skb, sizeof(struct gtp0_header) + sizeof(struct udphdr));
 
 	gtp_pkt = skb_push(skb, sizeof(struct gtp0_packet));
 	memset(gtp_pkt, 0, sizeof(struct gtp0_packet));
diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
index e36a0e32b..ed4e930b5 100644
--- a/include/linux/skbuff.h
+++ b/include/linux/skbuff.h
@@ -2856,7 +2856,7 @@ static inline void *skb_pull_inline(struct sk_buff *skb, unsigned int len)
 	return unlikely(len > skb->len) ? NULL : __skb_pull(skb, len);
 }
 
-void *skb_pull_data(struct sk_buff *skb, size_t len);
+void * __must_check skb_pull_data(struct sk_buff *skb, size_t len);
 
 void *__pskb_pull_tail(struct sk_buff *skb, int delta);
 
