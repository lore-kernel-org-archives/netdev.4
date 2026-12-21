Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797851057;
	b=ytDDzVJvjJyD2X+U/XjXQdgvn/8jKBnTJp/UnThpI6/OX8HfZ1FuTrKbjH2wNknbZrrt
	 KqtoacKw2Ppl8Nd0XLEmtppCxtxMKWpnegPe5GWagqLpbV8MzyWV9yUT2KyUqphRufz/E
	 QkmlUP6F1NTE4rTgcZOqqXemEVhNSktryw/Ah9l9XmEU1tymo7Q9BfnIm5+v7Yvaj5Bqv
	 l0ZOtMRREt9RdRidVRX+1KBzuGVFKJSTVo+g2VHehnvQVwsZGFiYtHRK6nuNRomZAEC2w
	 YRk32lNULV8H9X7ZTfJn9yfYyG774myr35A7r6Fn4v+tUiDbpWD1w3242MUat3QeVYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=neXcAuXaco5uuD/RUn5BhQjcno44FaCupATvd8j5c54=;
	b=b1fJPIx1dqhBZ1DV+WB6C5pMRgXXebKMj7tR9qGx+Mg23x3J1KfC/83pqXtju9Ak+2Wf
	 hOy7QaQV9obHrkJtMw9Q6mRxbfJwbhwTBY3O/CsEWaFVbMj1+6yPQB3oKbgnD+AS/AMR1
	 qeH56sdCpZlqKuZVEUtzdbJ6OAs2LXHios5Ez3w9J8jFIqMVvd9p63vEotLFE9X3Yi9Mt
	 KwZpCckjH3TCB82sFw5F+ifYZ1exp7xqfsTJ7gYzqZJPbeVu7AxxqMwCyUBOybKWeJ6TK
	 ZFJVU6xSw5ju6d86p6hsQ57ZfLDABhlcpQzZGJYJMtLSwr336yhBl5XNyL+hKcSC/4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EB3zyUu6;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 900DA606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 11:04:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 900DA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EB3zyUu6
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38ac3ce644dso79146eec.3
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 03:04:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797851056; x=1798455856; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=neXcAuXaco5uuD/RUn5BhQjcno44FaCupATvd8j5c54=;
        b=EB3zyUu6zWJESh9HJgmA4AzB0r/v+u7V0h6BD+931pXIXuUMvpVxsA14XzJkYKgR9b
         encN9ysdK6h4I/8r/VeZ9SuAC2iYTE1x6nldVtdJipf/LkvsWwtOx7W/jnw5uhH8tol+
         B4tXlt42rNVX1N3U1xcDcEyyrSONEAPXu1+5lN2/nSEbCpDUMm+DBQM5aL4XFrhV6FVX
         Kg2jh0ISUSjjh4pMDC0lqb/dPopa6sshIu7zKhlItB/RXdi218MQmsTQM4QnGSMKpaXo
         x4FFErn6EyqyDUKknuMnCfOllhD2jEC6QOukdA5d9pkrMzkLCryk+xu2/NmGcrQgXZZn
         VWuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797851056; x=1798455856;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=neXcAuXaco5uuD/RUn5BhQjcno44FaCupATvd8j5c54=;
        b=aWyypSJrlMr5LNNXhqwoeiM0LnfLb2G/Q7Qp8Wh5uEScDyARNWowow4NksmoJgcdeq
         hNeugiupCJZSqmWwDxUaAmV+jvSCb396ILMnR3/KwG+2kzB/HMZjIIEVEmqLPBCntD1q
         ImhoO+7fskXiidZidBX93CT0YnvwgWRjV2yN67h4vVHXDT0ND0/SCSJiFMSWRx4elbLp
         yaF3wVUtKZSqxUsVng5jBbuAG/6ufwx1xJFL1zDFpN5ZHEYDGI5jq2/aNicCVHKEqMJ6
         k+jHUHbd7VWwRwhUbnBq4+rG9ixnwp+Yw5Lzct0fDmW0JBUGftrEEjRowoVuzt1IJtZn
         0UKg==
X-Gm-Message-State: AB4q+uFW0F8NFt+If4qkQb3H8J4npV0W/JbOq2AiJY+0BV5mTtzzPByM
	QQhAoqvwrBCXjDvrA8hJOOIV5IemYuo4+qxxSVdYMQtOTvcreTY/fHAT
X-Gm-Gg: AZFdTZeIS+JjEiP0/js2/LQjTxbgavlFaKom2uXwoTPiZd8MOI2KObJ19GGD1CJwHIU
	oiem51VUf5BgrjFkvdOORKvFmJUgs4mhm9mAcIp1vKMkBC6/GcSvMySAHvyG/CsPgazH6O1Hu0K
	0RyfTSvQ7mqWvyR7F/BUXbUXnJlwAKrIX5NH728e03W1TerVtNqxskUtxx1mfbOuAFJ1XLQ4rZP
	/LEOGYNZacVbOgf9wnLkxWmammr8IzYitwX6CfoUc1HUHw6kBMSldlCCEWmdosqUbCBMiB6/fzw
	dbc+N3cykGIiJtnekOpjBsQr70dAGwnPbs81zs9fBE1S7VCyiNSrtcf27AjzWpQJ06LLxfsJmbZ
	wPhHFxj8HMtwSfSIVamBz3ODRtAOJ1OJw0IpRM4z+ufedT1GTByfBOOw5AywPrm2jnBLK0F1ZLj
	+O3acpogsLsl34xtAOWZWQyGUorgZScnBQKxau8P3oVwzTBHPzBzrxws5mUZ+94CFkSPgazhFNb
	QEMiCBufL84IYBwanG16CkWsKYW5VAudaT1MubjWjMupewVZE57NWl1Ffy+Jd84X4ZWP5vGTPx+
	ovYH6hyMGTKdPB3JYYuMog3AmgAWsGVXStHklZMXy5p2PP4OiBade7chUA5bLeAHqg6GrufLiT9
	MCsvqQR94M2qFGGI/v2FVz5kAqAHx5AB76Ynaz6AnZZ8YLQeZVcPMN1EI
X-Received: by 2002:a05:7300:72ce:b0:38a:a65b:2922 with SMTP id 5a478bee46e88-38aa65b2c2dmr9575288eec.0.1797851055481;
        Mon, 21 Dec 2026 03:04:15 -0800 (PST)
Received: from localhost.localdomain ([114.205.61.184])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a337b35sm25554566eec.12.2026.12.21.03.04.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:04:14 -0800 (PST)
From: Sanghyun Park <z2ad0nam@gmail.com>
To: David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org
Subject: [PATCH net] ipv4: frags: set the transport header of the reassembled skb
Date: Mon, 21 Dec 2026 20:04:00 +0900
Message-ID: <20261221110400.168736-1-z2ad0nam@gmail.com>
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

ip_frag_reasm() turns the fragment that completes a datagram into the
head of the queue, but it leaves the transport header as it was on the
fragment that was queued first. For datagrams reassembled on the input
path this is normally fine, because ip_rcv_core() has already set the
transport header of every fragment before PRE_ROUTING.

act_ct queues fragments with the same defrag user as the netfilter
PRE_ROUTING hook (IP_DEFRAG_CONNTRACK_IN + zone), and on a tc egress
hook those fragments have not been through ip_rcv_core(). Their
transport header may not follow the IP header, or may not be set at
all. If the netfilter hook then completes the datagram with a fragment
received on input, ip_local_deliver_finish() pulls
skb_network_header_len() bytes computed from that stale value, and the
transport protocol handler reads its header from outside the packet.

Set the transport header right after the IP header of the rebuilt
datagram, as ip_rcv_core() does for packets that are not fragmented.

I reproduced this on x86_64 in QEMU with KASAN, which reports a bad
read in udp_rcv(), using a reproducer that I can share privately.
With this patch the reproducer gives no warning or KASAN report.

Fixes: b57dc7c13ea9 ("net/sched: Introduce action ct")
Cc: stable@vger.kernel.org
Signed-off-by: Sanghyun Park <z2ad0nam@gmail.com>
---
The problem was found, and this patch was prepared, with the help of an
AI coding assistant (Claude).

 net/ipv4/ip_fragment.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/ipv4/ip_fragment.c b/net/ipv4/ip_fragment.c
index 0688be814..9391b6d4f 100644
--- a/net/ipv4/ip_fragment.c
+++ b/net/ipv4/ip_fragment.c
@@ -436,6 +436,7 @@ static int ip_frag_reasm(struct ipq *qp, struct sk_buff *skb,
 
 	iph = ip_hdr(skb);
 	iph->tot_len = htons(len);
+	skb->transport_header = skb->network_header + ip_hdrlen(skb);
 	iph->tos |= ecn;
 
 	/* When we set IP_DF on a refragmented skb we must also force a
