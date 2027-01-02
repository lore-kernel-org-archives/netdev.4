Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798923053;
	b=ehGR4SZMEcZE69r9l+uZt3zv0FgbSBJKQx4BijWZa0X2c6DC3qG3cRtL5jc7gCVTS5aA
	 MTC4EZH1+9vJQtEnpXZGwaF8Vsfxwr5oYIS3iNu50WAF7r04NpMYHKsiIVpqOAYqtxtDg
	 NX/Lx5iC2wS35jApyDauXT3+Hxx+9vGKSKErheRlaQwA2mTycBLxK4m/s+TwWjTzNB1Ik
	 Mm2Aq9Age1wSNYh8vV3T01EbTKP/FwvnTRJbrMKsW2ijjMrrP6FL9kS3sQf9ylqtSMLtQ
	 iLmj4408elFVMEfk+qQokrq3EFuWdT1UuaRX6GYmWN2yE1lUN/JfTQMJESp+pL4EsIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798923053;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=/XERYabh/KPqTg7qrB13LCppnc5ri78Toa4I5C2CS7c=;
	b=LW/+hJKhXicY4vm3c/m/ZYJU56O3CH4hBCYc90hnN+KOfaokEeu+R7Mvw6WjcTFgPADh
	 256K8o56vkCrZXavBc0zhe4vNYHXYqHva7JpfUBiKCyoHaW5A0qRzW8XfC0I39SnanjE7
	 Kl614CAurj06VyNRMn0WItH2nTM3pGEN70xQI94iHeRSeQADKXar0evNdjJyxaIpRD+87
	 snvdhVDvo80Gy8VlwxxHaZ2/jDFpvvNsPc4MOR8kfRUI64vPmNpNxhA7yWsfIl0Z4cqpM
	 yjRrNN0MzducCEP2pFGeOj6WB2AGVsOoxavPdVEF6R0/Jo8oGxTwzx7oLnDESeZkFIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ztj+oQyJ;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A8D0606A31F
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 20:50:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A8D0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ztj+oQyJ
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4eff3b8cf92so5265858f8f.0
        for <netdev@vger.kernel.org>; Sat, 02 Jan 2027 12:50:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798923051; x=1799527851; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/XERYabh/KPqTg7qrB13LCppnc5ri78Toa4I5C2CS7c=;
        b=ztj+oQyJsd/RYO97bPTiqQ6jkmhBSuunhqSPCQ+ycBD1h+8tEcDlEsk8B+JBF/ddeR
         p4Hp74ZbzPLKNOuQrdyVZTlsYR+mG8kOT2DD8dyvsO74dg6Ig975rGkJfXhoKLp1ZvfJ
         z7Z+29Op+SHRulvC9s85kFJwFETcW62ryBfkAXBaOwcXW7k73tZdD+USwg5E462agJ/v
         cGOiNSmorYoEJZ+cQ/L7ulj2nOGegKjKt7zX2VJgQigNZjlcOuMcpBAjJWNOncrh1Dak
         HW0NI8+tVGV2QzGUzEeJSKISGc9JCTtPAqqrW5Aja8imGhbaQorTlGVrfLtjANR/aPAN
         LO8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798923051; x=1799527851;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/XERYabh/KPqTg7qrB13LCppnc5ri78Toa4I5C2CS7c=;
        b=VkAwv1BSgKsfsXTr0LaeTG6vK0JbNWSDfljqB2aa5HT/J+pgBuuEbEsYfrES9BjpPM
         CAoJRkMXAnvwOp98S3/QGXdW1WZvbuDziTmj+BSg7CBL6kBWWxxKcfJ2MBqFexHyEbxy
         4Ny5mio+gKGwJMkyByK5j/PyFdQhp/QpOyeg+PuLnmy+/mu+d66FXNs7Ae1PPgpCID5I
         KYmQBTq0TGXpMaaSuWqyt7Ql+XvtcAiN8QtGTEDWZImIBSLdQkhVaAVz6PNKkIJxxZ1k
         p5tErJBiReKFIk479JBZrzDDwNB8BNly6rfx2gAcYw1E6YJo+nlSqWowDA4YExgkNA/D
         gy3w==
X-Forwarded-Encrypted: i=1; AL+hErHEc6GkxzC2UVhl8MoNPFIcz+lboV6mecmSqoDVM+yxAnovDzsQpg4V6t6lvSxWmYokg0Ly0qw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGz4lLq0LEOjXkUcOMAueEiyy2EOgBZX6i4ewBaWUIU/AUeiBZt
	pvoQFpQ0VC5Ap5rSP7qXFYZYV4x2qHKAHQOQKeoqREmgtPK1w00qzUAq
X-Gm-Gg: AZFdTZcRzAzUVIZq8tHKG+dV5x1Sdu4SNIMhqwlMYHKm2wZVUb5hf8ryRL9TyAqEbIW
	020FDK9WdvhF0TgCm1RkEFnj/Lo9En66x4iETnQWb2mPiHnuJpe2XAvIPBqOHCtI3y1Q1zy34RK
	TExBBdbWlZfSOcsMF/tJtF9Qu3ydbfxsFvYEGziuDwDCD9UXdzySan4r08s+a0w31LE4Nrh88xe
	Lbqrr4Nzz/pj8OhGcNJMK+ky1uS5xZTEEfrAsKAh/qhHdOWa9q+Z+azNP2kDR6rPqbTwIvAo5RJ
	F7RL/Q/YjJEevmAygHGdkOzHe5Eb9BoTwL5TM13Ku7J0bKmHonnilXWQlbr9HjWyicVU8a/haT2
	xbgo1ideTaafXvLsK8frN6bAsWk0d2/DJ9VGTRzmDQ1aUych/HLj814VrURiqrI32F1SPAsp/NV
	1sFYbrkxcudgdQZO89KyM53rZX0GWY/BhP7Q0i+YKMQzxw/pMLtFfZCo0Ej2Qdxh3SW3RWtXKRE
	EqWp0EPeAGXxGIyLZG9Ep+VwBOHWeilD0rrDCjC6QzXAu3vO1UxBLPxX3qowHWsiH1N1NvfISsC
	rzAgt5NxWoGvlo13IwM7Ei+pWUyUTjwwgoopqeVv0PaSjJH+V4V7/yz0DaiMF89dQpdZ7NSaVVq
	Mz3fLMNvMZoUmVaKRLA==
X-Received: by 2002:a05:600c:e554:b0:4bd:ccde:eb3f with SMTP id 5b1f17b1804b1-4bdcf8b8a85mr492647005e9.30.1798923051446;
        Sat, 02 Jan 2027 12:50:51 -0800 (PST)
Received: from Kvothe.localdomain ([213.94.55.172])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f71f3sm1124479415e9.12.2027.01.02.12.50.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 12:50:51 -0800 (PST)
From: Sergio Atienza Pastor <sergio.atienza.pastor@gmail.com>
To: Eric Dumazet <edumazet@kernel.org>, Jamal Hadi Salim <jhs@mojatatu.com>,
 Jiri Pirko <jiri@resnulli.us>, David S. Miller <davem@davemloft.net>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 netdev@vger.kernel.org
Subject: [PATCH net] net/sched: sch_fq: set f->band before adding detached
 flow to band list
Date: Sat, 02 Jan 2027 21:50:42 +0100
Message-ID: <179892304233.1415950.12493517657988414498@gmail.com>
X-Mailer: git-format-patch-smtp
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

In fq_enqueue(), a newly allocated or detached flow is appended to a
band's new_flows list via fq_flow_add_tail(q, f, NEW_FLOW) before
f->band is updated to the current packet's band.

Because fq_flow_add_tail() indexes q->band_flows[flow->band], newly
allocated flows (zero-initialized by kmem_cache_zalloc(), so f->band
is 0) are always enqueued into band 0 (highest priority) on their
initial burst even when classified into band 1 or band 2. Similarly, a
detached flow whose priority changes is initially queued in its stale
previous band and charged against that band's credit.

Assign f->band = band before checking fq_flow_is_detached(f) so the
flow is inserted into the list matching its actual priority band.

Found during static and dynamic analysis with DarwinFuzz, a tool
developed as part of my PhD thesis. Verified dynamically with a KUnit
test on UML (before fix: a new band-1 flow was inserted into
band_flows[0].new_flows and a detached flow switching from band 1 to
band 2 was inserted into band_flows[1].new_flows; after fix: both are
placed in their respective target bands) and compiled cleanly with W=1.

Fixes: 29f834aa326e ("net_sched: sch_fq: add 3 bands and WRR scheduling")
Signed-off-by: Sergio Atienza Pastor <sergio.atienza.pastor@gmail.com>
---
 net/sched/sch_fq.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/net/sched/sch_fq.c b/net/sched/sch_fq.c
index 0a376f92c..b8cc63496 100644
--- a/net/sched/sch_fq.c
+++ b/net/sched/sch_fq.c
@@ -663,13 +663,12 @@ static int fq_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 						 QDISC_DROP_FLOW_LIMIT);
 		}
 
+		f->band = band;
 		if (fq_flow_is_detached(f)) {
 			fq_flow_add_tail(q, f, NEW_FLOW);
 			if (time_after(jiffies, f->age + q->flow_refill_delay))
 				f->credit = max_t(u32, f->credit, q->quantum);
 		}
-
-		f->band = band;
 		q->band_pkt_count[band]++;
 		fq_skb_cb(skb)->band = band;
 		if (f->qlen == 0)
-- 
2.50.1

