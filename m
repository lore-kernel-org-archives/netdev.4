Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462560;
	b=M2pUQD/F/q9mliqvXZ6FcJWChNvi7V1rrqO/DtJPsNupEUGd363t6OphYa743+d2e73V
	 i5EInr9BtIK60R9JZAxzsbmv3bTPEyqi5YkV4bjfZa1ah59LMRHSn+xof+m2YzBURNRuF
	 KaDHuqp9OP/L3Ije5HhpAIl/CMFZpue5H85v+PVMTnM4WPD9aLVUVwZ6HyvoLSLKklxkJ
	 A9+tDKmW9eK0nOt5YwXtHV6tarifnYaDtkKYnxyMwLp3x97QZdcBM7K/WAzJ13UjoF4XN
	 MV43X0F/475oYO9plcZD0YzcRIMxfJOsip2QtTdBJTQNeK85MqOm5wltRESBbvDxhmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=T/Mesl8BzlGIh1zMQRiOQnPbEKORzUnlW89PCqLil3A=;
	b=bcI6kq2FiFEvf3Ng6q22m42UcQWpOr96o3OO2Ve+T5xPkoIrZA+zoyNUMMO5vaf9YWim
	 H/tO/mrcuARRAn/Bx5g5m6iY/e/RFy/WJssbNii3UsAfDJtkUe8aF2mHsB4fHPbSveTNe
	 mqx0J9bFGhAnOwFU6k32fRUtP0AssTqIauCjMptuuc8eWQH2I7XqYLQKQcuP6GtsX01Dq
	 nl1erSsox3WJYI06Vt/iI0uMD1/vTF3REaY8hkPkHzTaHf8nUEEVwharywuf+ytM3V6ug
	 naZX3a09cMNtwASQ/0YDxfpYTzLrCAncR1WIxgxRcGXZl2X5D05ElyOhXdXpFNOI0Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=STyQCN1d;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98C86606A693
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 12:55:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98C86606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=STyQCN1d
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8b4c8b51b58so3469859b3a.1
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 04:55:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798462559; x=1799067359; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=T/Mesl8BzlGIh1zMQRiOQnPbEKORzUnlW89PCqLil3A=;
        b=STyQCN1dYW1qYLz3q5VLiNcyPpely0zeVyP+pSbFtgAq7Ts/gZhrtGigwvBnAvnPJ4
         T4R9VRrngrlpTS0laztjsFsgncCs6tzSv/jHa+T7RQ5IH0qNscaFAYyrYQtNrMU9V3yF
         1cHwFh7aqiUyOPzMmFF1gHKMnlflYHVjxUwfYY2MitU5UlZRsyijn+a+5x1g4dIdpgsh
         rrplx2cO/b5HLpzTvdoQvMFfheM62x6VZHFdpV1/TFFRI6KzVx/qyVeTcPLwduRstM/s
         lnyBwzLQRrGFtAI1wUseW0Q6ltyTnfOey/T9Ksc6lopKvauEcdn7/TGNN9SkiGiiNz3j
         ucOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798462559; x=1799067359;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T/Mesl8BzlGIh1zMQRiOQnPbEKORzUnlW89PCqLil3A=;
        b=nfxeKMuqg6gh/oSs201E7CP1V2LsHLHdTjfZHHL6rGZz5zvw4K33LoElwsBuWAu4P0
         BL629sDuRqCPtVQj37vqvb/0hSDvYvEXfKeRLboLrTpe/NcQZhfi3ssJkWm7+1k/8o5J
         Awn8oJRQykCtGNmfL4jry18d3yVaxrmkzoxwu/KtHbm7qpfBoqaiK3VH/mYp4sSSox24
         gpFRo1wwYqMQNmfpCc1ezJvH8A62Omito/9vcD/9v/duIyt3Y0/czHuRSe42/EArqQwI
         jPQDxK9vW0oObbhwTA8cAhCKTArXz5S+GaNf4IT83qqP+bN7c/L4xoTvY3VimZTAsM3b
         SalQ==
X-Forwarded-Encrypted: i=1; AL+hErG9jopQHA8Qsay9RvdhOnRfDtAoM/7z+ukdYyGFw1zQh2YVuXeWmPO7RtKKstHku2lFUwVWN/Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhW8iW9eVILoLZnzjHBd+5rpUgIq+eoI1WejqmgzlWNqGt8Z2s
	/YG78GYkcnTS5noFoKvhG5n8xho3Y+eWs2njdaFtLOHF0fxzuR78d5f78UvRnw==
X-Gm-Gg: AZFdTZeoEmAMMq7ON9vMoirDiI54sGZcx9LtRtBYKIrZbN2mJBzzJViOuf4UW0olDXY
	FeUiMZywc4EXcs/VnDBQlz4KYL9sVJldhDOflPKywYZILGeDdF0DiZ+4+B5wpj/Du9YQoG9TBow
	7N+q7VsvousWuyXAa3b2uMpS//lTPsHAiewlu/Co9cYheYFMi8VI5x7BHsrdJob2Iq0ZXT4JLk8
	IrAQSpxM1n0msnqkkkrNr4r6Lhm/ExE6ZZKnUfZi81eLQnyhTOACvuLbjHO4rLNbxe0z3PeKYnA
	oYacXFWHGb3/DOwgAWLl2J4/hMyDqlxSnwwKOV2Y9CCwtRWmyVtnVhSRQKuzofq7WNiKT1UK4sj
	541ShLsMw1c+PzNzzlbaXyak90ZfPL1QvSrB9eJIN/o2paD0L646t8OVg7CIX6kZSKdkZCZVi6X
	K+gfIdJCJE6pk1Gl3IRLhxH00fXnlQ8G0ld7y8HY0U85dccu7SIZdwSw9Xxca/4IkUsl5YuzCkG
	1PDeZ7U6sKUn/EMlnIQRiAeaEtHSaFQwgxU8znJtiHlGd8IsbnQNgrTKGFr5pCTcRkkEw9hteJA
	6tq4HtweYegpErdizwPXq3M5t2JnON4Q4hEnDWi7rZZ/Aa0sZsa+eA8HEBH3hZ3d1w==
X-Received: by 2002:a05:6a00:408e:b0:8f2:3ad8:43d8 with SMTP id d2e1a72fcca58-8f274e269f4mr15398383b3a.41.1798462558910;
        Mon, 28 Dec 2026 04:55:58 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cf3csm20353028b3a.39.2026.12.28.04.55.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:55:58 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Minjun Choi <sbfmt06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net] net/sched: act_ife: update the network header when encoding at ingress
Date: Mon, 28 Dec 2026 21:55:39 +0900
Message-ID: <20261228125539.1483-1-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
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

tcf_ife_encode() puts an outer Ethernet header and the IFE header in front
of the packet. At ingress, skb->data points to the IFE header afterwards,
but skb->protocol and the network header are still those of the original
packet. An IPv4 packet is then passed to ip_rcv() with an ip_hdr() that is
24 bytes or more behind skb->data.

pskb_may_pull() counts from skb->data, so the IP code can access more than
it has checked. With a nonlinear skb, ip_rcv_core() reads the end of the IP
header from struct skb_shared_info, and ip_options_compile() writes the
address for a record route option there. The user can choose the address,
and this makes it frag_list:

  Oops: general protection fault, probably for non-canonical address ...
  KASAN: probably user-memory-access in range [0x41414140-0x41414147]
  RIP: 0010:kfree_skb_list_reason+0xc0/0x700
   skb_release_data
   sk_skb_reason_drop
   icmp_rcv

Also, raw_rcv() calls skb_push() with a negative length, which panics. An
unprivileged user can do both in a user and network namespace.

Set the network header and the protocol to those of the new packet, as
tcf_ife_decode() does. act_mirred needs this as well: it compares the
network header with skb->data to see if it has to push the Ethernet header.
Until now, "ife encode" at ingress followed by a redirect to the egress of
another device sent packets without the outer Ethernet header.

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU on x86-64: the
reproducers run to the end without a warning, also on PREEMPT_RT, and pings
pass through "ife encode" at egress, at ingress of a bridge port, and at
ingress with a redirect, and "ife decode" at the receiver. The last of the
three did not work before.

Fixes: ef6980b6becb ("introduce IFE action")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
The reproducer is not posted here, I send it to the maintainers separately.
 net/sched/act_ife.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/net/sched/act_ife.c b/net/sched/act_ife.c
index e04c59291b3..7517e28a890 100644
--- a/net/sched/act_ife.c
+++ b/net/sched/act_ife.c
@@ -869,8 +869,12 @@ static int tcf_ife_encode(struct sk_buff *skb, const struct tc_action *a,
 		ether_addr_copy(oethh->h_dest, p->eth_dst);
 	oethh->h_proto = htons(p->eth_type);
 
-	if (skb_at_tc_ingress(skb))
+	if (skb_at_tc_ingress(skb)) {
 		skb_pull(skb, ETH_HLEN);
+		/* data is at the IFE header now, not at the old L3 header */
+		skb_reset_network_header(skb);
+		skb->protocol = oethh->h_proto;
+	}
 
 	return action;
 }
-- 
2.43.0

