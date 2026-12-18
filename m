Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617322;
	b=1NidELZL7LEzsthqHKpXqkvrtVbTUwRh21CSfpqtewaM6Q9VkmaWuRDbW4cOBHKpksG5
	 Fsb5Ppmj/m6YmHE8OdhqDpoYLRVpIbb5Qqqw5OKxKM+/q3N9HQG+ZgerCXQZSfB6r147U
	 elWTP9uD7l4EzJAhn4ry6daOEJOGIGxeFQlYae9bxtXzh12ulHs6j62wROUu42Mkfnjpa
	 IlnE6bkeDVx9bVtt91wbg+WfcuQRNjZtM6hc572kicz9uBHPCaD7W9EXNWCdrkfqIgZQf
	 99qqrd/sR1l4IE4YEXcP4e9hWRxXi7M8HbJNlrN+Cp32JIoHKUp/Eycbj1x7MrbhvAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617322;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eUZeKYNDkInpkJG1kjf71mlgqiSfShbpuWEZiR1yd60=;
	b=vtr1c+k1515bB8It/dj3G6D8QJ3xt3Y20ue3RjvceFpN9a1q+RsoyNtMNHvv/aIQnIoI
	 mqvt532lZnMUTi3UFRy5jYASVYPPUtna2kALnEyuO5pslSoBHlcvmn8+19LJLn9KgRTgD
	 F9WhXv+e39zKYpg4r3eoBkHJxoWIOLke7ALSJoGKwe06MNZx3Om1NQYcGMnGtUIeC8GUY
	 nqa5zatW16KdDjnSJf95bZYB8iwIe7Pad0bDT5ZwWg2J2O7apvzNL9bM+dky9QWGda9eD
	 2uTCIscOMkS6f53Xvc2KkVJrkr9Fh+d4rgb3FpWODEyA9KyvOmg7kryb4jdrTuM7jsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ic8dJt+n;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29B7F606A332
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 18:08:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29B7F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ic8dJt+n
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1aefd1bf74aso710961c88.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 10:08:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617321; x=1798222121; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eUZeKYNDkInpkJG1kjf71mlgqiSfShbpuWEZiR1yd60=;
        b=Ic8dJt+n4cQoIfzzOOfBPm97Wbh8O7lXf0Pn1VgTXwdomJi3TKMKXEs/Y1wGAN1eH1
         iVp/3y4XFMFqRdZgBDC1CGix2oPIg9iGgPPvLbMcnf3+xWng1wKSW4LNZNtVBoKRtH4m
         b2kvJ1nmkFNB/FAmlzWgFyGzJri3qSrPXi1TOen1JUQrWkhxIN9UtnOIOfM7wWgOSU8f
         SM1j5hjJa19BcvCeq30OxP8PNGQPNohu5/QmOena6FsZX3fPD3eJuWvqODWoQfevBkMc
         qftywyajIt8F8bv975Ayht+bhucuH27lS0wJqG2H+suj7CFa1wsqzVEmCKSRDpZlgYiI
         /Zmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617321; x=1798222121;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eUZeKYNDkInpkJG1kjf71mlgqiSfShbpuWEZiR1yd60=;
        b=DVabFwyrjnGy+e/9FGEHEZWpCrZ88NFFY1mauK+uWfBcq/vB1NV8dX9hO9mn+8r+mt
         7ijRJeSinVYjICs2kcTO4jUWmmnxWho/BXcy/GhRCYSHvZOYxoREIpqV1G6eQorQTb4z
         D7Db3KbJl60uyBr42e8AHGjukODgQJIoOnRp64uZoDnV/waOQy/nSEh/hHyfptCRdqxd
         2vueizLqLpo3A2H/lBcCGQ85gigOjTxwwezXZTq+S8NE7uwlZ9SN+jdKJUh1PA6NyhXU
         SOQOdabgaMc5okZHxwWB8NKAaWKIq9HMIsp9ztYYg4HuiSAIlZijDs3lroYt85w9zD3R
         vZVQ==
X-Gm-Message-State: AB4q+uHhuMKYTuZHgW4Tb8G42KJazOFFNEE4d60DBciTGGcDw2DVEga5
	4WHlPDTwmXtP+px6r3yGcQDyaJgnFERmcVXkoiNtYdD/nc4fHKx3kSeX+gLEu8nUrsw=
X-Gm-Gg: AZFdTZcVRXiU9job1XSy3C0+JiAG6Zin/m9vM39lm3vJOswDzTXoaiumOdI77EEuGsB
	W7488sYTPQRatuvCsAkBUiq8POMOYptEHHnoEpbi4reGQ3NHEtASbGoeXIgeIgY2ZFEQcl+4ZKD
	3uAoHFsy+j/6XDyLe7fiAPwI0Y6BTU7Vbl9EimAiWfi4qZb29AtV2/fcx1mcoFLMNkX2zFquNE7
	acNmtsrdL6Pj3hH//6mxssG2FGJ9ob3ioDepUsEuyYMHoUhfg+M3RLimN5RqMns8qdvRY2Zd/aI
	HsgBJLmAUCM6mO/Tcm8lMuiIis6V6DRvtk3NDYABH7G4esmjR2AQ3fk+puNBL9sNPe6Tw9llpv2
	3wkkQqC3hl005pvKiJYgwzsxiEgQCX00N51cDDDAjJA7k4gNlgbwwz5mnmXjwT+6WZ/vwmY5aWo
	ofz3Ei0ZGj2W9tb53N5HEREqBM8lwXPAbN9xkULpnHAMbzGhbFzRDzni7iyldcJgWIh3l5BtWpq
	GQ14SVFeJE3iNy1SGwz5YurZ8lTigsVclKR/sd4SWYxMZHLhY6szfrqkS+1CdAY1NIpZk01sB6i
	DIY0Gu2lPsZarOGNxrbkHwaV0kUTadqEtGpMhZ4UeQHtUL3cFg86u4IBGuJvYqKnXe0b7DWSXcq
	riV07o0MADmp841H1DWnAmetRJbvDq+/fntk2vfhfAfH+glHRAg==
X-Received: by 2002:a05:7023:c9db:20b0:1b6:f9b:bdf9 with SMTP id a92af1059eb24-1c0731d28bbmr579308c88.11.1797617321120;
        Fri, 18 Dec 2026 10:08:41 -0800 (PST)
Received: from LAPTOP-U20H80Q8.localdomain ([61.1.151.101])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm27377785c88.3.2026.12.18.10.08.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:08:40 -0800 (PST)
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
Subject: [RFC net-next 7/7] net: require callers to use the result of skb_pull_data()
Date: Fri, 18 Dec 2026 10:06:09 -0800
Message-ID: <20261218180609.52-8-deepspace185@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218180609.52-1-deepspace185@gmail.com>
References: <20261218180609.52-1-deepspace185@gmail.com>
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
when using skb_pull_data_as().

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
index 76acaad53..7869b0a38 100644
--- a/include/linux/skbuff.h
+++ b/include/linux/skbuff.h
@@ -2856,7 +2856,7 @@ static inline void *skb_pull_inline(struct sk_buff *skb, unsigned int len)
 	return unlikely(len > skb->len) ? NULL : __skb_pull(skb, len);
 }
 
-void *skb_pull_data(struct sk_buff *skb, size_t len);
+void * __must_check skb_pull_data(struct sk_buff *skb, size_t len);
 
 void *__pskb_pull_tail(struct sk_buff *skb, int delta);
 
-- 
2.43.0

