Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409816;
	b=3iHEDRqjKB6sE7TzULObsqprxqY5fcBV/VO9bp0DLUznQR/m42zKZckj3PVbFcQX0AkY
	 TAuEFBVUED4n+Bc0iN1VEhPum6sQqbxlb1M/89N/bcWCcBe/oyMhjp9YeBOjKRqSG62hQ
	 6kvDGPO1O0XdcGA9I3gH4eldJQXJ1wvZ6wutKvc2T+KQ5vfT5d9MMdZoXMcoGaVcTzeCE
	 2KcoqhcC64J2M23tGisfHCINy4JupS7lDyfcR4Jwkwp1k9GHpa4tqzahBbDO1VseYtiPe
	 CIEetD/GalG/TgUlA8R7n4rcwe8wTyjJzQCH2REhm9gzp84NuIMIJrc9MAQjp3mKDzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409816;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=z9TUp3m1tyMY8Aq8BMUBAloljgFa/HwyKdpTLddIMMo=;
	b=uSnKjgrwDAsuKMGSIuhvM7ZRRa7gKiIFnMz8P2x/A8d0HBMoOJoW1EMzGT3jw0SJ73lm
	 6QODZW1+wzcntSdMBA9dU2iAZ7Pv5qKw238P/5ZZt6WFM1rEtEI3ACB5R3zbw/g8ILzFB
	 AkCGeKfaaouGLwtMHim1UnLb9XIGwLBlIynIQpZgkHAvP2ZlOqjb8/2iZ9cjh3RRclhfP
	 J8poUzWj+tgmfAGe5vUVTjjF2gLKoMI7T5syQMIMfz5rdFOGggzoqMBfgkRUV8+6lJmbU
	 pkEpxI/UmKZnbFOJPl1PqC7wSfwxMVXvoXP30Wicd30k8mzRaDtq+chAIzuiuOqvJwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bm7BUUje;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F77E606A320
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 08:30:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F77E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bm7BUUje
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-3875618ad88so207679eec.3
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 00:30:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797409815; x=1798014615; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=z9TUp3m1tyMY8Aq8BMUBAloljgFa/HwyKdpTLddIMMo=;
        b=bm7BUUjexCgdCds4JjyK05WoucAOWZwq7wS0TuvEDGyAoaZ1Xu/mkieE+rkp0fqYxe
         sFQ5YU6h41qnhMz8qvtwHpt/0gGvppcpNSlDF0Tfvbueb/hyjm07Q37tsat4XfRO2pv3
         rpcMkQGTnXK3EpvfCyISXxPn264a7EI+zqyXL1YoODSD6NYL9UfTNrPSHetlvaktIJ+x
         TJHqM5eAv6nXayusO07YKrJvwfeHdWPm7b+EDul/t3BE91D+cES7aYeQq2yfxy5xuqmF
         AmNH0CO+zsyVuEZTLytLvD/LooTzXyfiRYzMc7XE0/Ece8/KiXvjxcXUHiO3Un6uNUzO
         pLEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797409815; x=1798014615;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z9TUp3m1tyMY8Aq8BMUBAloljgFa/HwyKdpTLddIMMo=;
        b=KmaVxwgSKwiQ7+ahXrUbyeXjmYTHt8iNG32aGXJuHik5VOjyckVS/tSJRHkq1kkTc2
         jY/WcPbbDfy/4yj9o8nWM7aTCxce65eSx8QZYQmAATdqjINjT/3LwSYiT1A7dK71eeL/
         M5tVfuaNKXTKxXkSfEuN7Fo/2dZdJaFd6oWA+UARYzmPvD7i03EKgbTo8xgD2x079YKB
         +HGcfAnDHmjmU4OIxlJ6wK7htUssd1VJPtfK1YCgvIm/cWmzr2M6C2PF/Up3ZRud0aV+
         9tuoV8Pa128Q6x1IXcsKcOZOKQ+nWqZ6+hyfqvar+2Qbg87g9q7uTv5GbNgjwqWWXrTa
         qIjw==
X-Gm-Message-State: AB4q+uGHZJSXCl9ox21Q+hvuY0BhJmf2eO/U4sRHB7ViKkVBih+xcdBW
	UUuALDf5S7/tYC2RYj6PaSKe1rHwaxraxSbnK3MyEdE40LcmWTj90a9q
X-Gm-Gg: AZFdTZdodP5O/nY1iZ7EVcXgmliUCSS1Btr/xMX+/rnFiJDO0UKfBDgFSUW76TeCAC9
	a+UKLM7NttplEj3a/C9ql1rqHFLq7KE50OzoiIRwGdDqMeaPQDOGxzhJB7NDegDjrd7ZhMQoXBX
	FBZWFP41OlQDeFSAnnNeiUv2s3mCWy1SCS4HfHJ+eXhu8z4hC1NNFclvR5lc8ZZSaeIevTou2Dw
	05yMYp8E91mEX9Do5jkMZimAGO1pXZkDDr8uZrX6yC6UhRtImIJDnZASZCrfZuqN0okFgKwL5Rb
	xd5jLFIzZ2iGPV9qwAcm1QOYACQ3qHlXeZZtoUn4ozlfmEw2BpqO8eCUKkEHZ6vBZO5bI/wtg+k
	buzCePkawvA8ORYR+72CLopIUHtoh4IAEFC+LoIi3dgPkqzRPeYexTAeKJnWDfwKwdxVKDLLLQA
	veWOiL+qrfbTnasCZ9HkRQG+cpO8OeSnexG4bYyxUj/Ic8IBNjCWnQ3lAShDKCD2EaCXxsFMj1I
	FDodW2Iguxrxq7V53X0lq/abLqii9JADvk/38qJMFBM9TOQ9dr0VHc6e5Deu7MKSNEiQEfMAEQu
	wBmIMH0cHHUE84TIzj752LPdHov2RUT0GcW5S7Nax5+XMKJkszLPGx/Jrrqv7SeArXAaJW3RRv9
	MGXLX/GMzSWRqt+7aRRT34hw2JJq4uv+pCHrTlU4Embc+0YqGdNZU/chYZDVBOhuTHXidc8GX2C
	MxToQ=
X-Received: by 2002:a05:7300:ce81:b0:386:c9b4:86e9 with SMTP id 5a478bee46e88-38a545d5395mr2581050eec.2.1797409815453;
        Wed, 16 Dec 2026 00:30:15 -0800 (PST)
Received: from localhost.localdomain ([114.205.61.184])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm12073511eec.8.2026.12.16.00.30.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:30:14 -0800 (PST)
From: Sanghyun Park <z2ad0nam@gmail.com>
To: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org,
	Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Paul Blakey <paulb@mellanox.com>,
	Yossi Kuperman <yossiku@mellanox.com>
Subject: [PATCH net] net/sched: act_ct: restore tc_at_ingress after defragmentation
Date: Wed, 16 Dec 2026 17:29:59 +0900
Message-ID: <20261216082959.90885-1-z2ad0nam@gmail.com>
X-Mailer: git-send-email 2.52.0.windows.1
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

When a fragment that is not the first one completes a datagram,
inet_frag_reasm_prepare() morphs it into the head of the queue, so the
skb that act_ct gets back from nf_ct_handle_fragments() carries the
header fields of the first fragment. tcf_ct_handle_fragments() puts
the tc control block back after the call, but skb->tc_at_ingress is
one of those header fields and stays as it was when the first fragment
was queued.

The first fragment may have been queued by act_ct on the other hook.
If it was queued at tc ingress and act_ct on the clsact egress hook
completes the datagram, the skb leaves sch_handle_egress() with
tc_at_ingress set, although __dev_queue_xmit() cleared it before
running the hook. A mirred redirect in a filter of the device's root
qdisc then takes the ingress path: it does not clone the skb, passes
it to the target device and returns TC_ACT_CONSUMED. The qdisc
classify functions do not handle that verdict, so the qdisc enqueues
an skb that has already been transmitted and freed.

Save the flag before calling nf_ct_handle_fragments() and restore it
together with the control block.

This was found with the help of an AI coding assistant. I reproduced
the use-after-free on unmodified x86_64 kernels in QEMU with KASAN,
with a reproducer that I can share privately. With this patch the
reproducer shows no KASAN report, and the reassembled packet is cloned
and redirected as it is when both fragments go through the egress
hook. The existing tc-testing tests in actions/ct.json pass with the
patch applied.

Fixes: b57dc7c13ea9 ("net/sched: Introduce action ct")
Cc: stable@vger.kernel.org
Signed-off-by: Sanghyun Park <z2ad0nam@gmail.com>
---
 net/sched/act_ct.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/sched/act_ct.c b/net/sched/act_ct.c
index 7602733d7f..96df055d80 100644
--- a/net/sched/act_ct.c
+++ b/net/sched/act_ct.c
@@ -852,6 +852,7 @@ static int tcf_ct_handle_fragments(struct net *net, struct sk_buff *skb,
 	enum ip_conntrack_info ctinfo;
 	struct tc_skb_cb cb;
 	struct nf_conn *ct;
+	bool at_ingress;
 	int err = 0;
 	bool frag;
 	u8 proto;
@@ -873,12 +874,14 @@ static int tcf_ct_handle_fragments(struct net *net, struct sk_buff *skb,
 		return 0;
 
 	cb = *tc_skb_cb(skb);
+	at_ingress = skb_at_tc_ingress(skb);
 	err = nf_ct_handle_fragments(net, skb, zone, family, &proto, &cb.mru);
 	if (err)
 		return err;
 
 	*defrag = true;
 	*tc_skb_cb(skb) = cb;
+	skb->tc_at_ingress = at_ingress;
 
 	return 0;
 }
-- 
2.47.3

