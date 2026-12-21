Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847638;
	b=FO0N/4KZ8k9NdcdeHp6QUHDFi9IIIS9UsPrJWulSZGtObHRB3jnushrt07+VpCVI+7Nz
	 bUlo/fQbAy9f1LMxmI6pTjE+RfZK4maRrZ4oqfQRprt1q31HBragX9rqXFQzHZeLKSMab
	 KkeUTpHGbGMQxir8YotFa0r75LMVJwNMi20fnJnYb7Z6/ZzcZSUG/phNeaPDix7zF8U5I
	 xZhkaXgSGGDLY2CRCgR/1LbtGrLrHZOQf8YDxO8rpy4CdlcKpRALiZZ1QLjWwqZPRHkDN
	 +1dIvQT/7DLYe6vOdXqjuk6UrJLcjORC360la9zafqz0hp3n1cUQ4dR48KsrzR3nzEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847638;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=KjfezwJzTr2Q2UL7kgRYd5/4GO+KhMQxisK2Pd9q54o=;
	b=IPOnmAFTZZPB9engmsH2xwA0kbKjJldUtOZ0x1Y0XZRH0wcLwUFiXjFMFskx9INPdlqS
	 hI3dnFXqd7ay65OK+7LFsk5WDJuYMefiE8aEa9Tz7Dig5EjoB4q4vK6W+FEuMvIQz2hjk
	 neFzR6rDjclNfTb87096BLbQPSvlF4Zl/b9AdwIPcB+bK6Y09qxs/NrvuCMdN7QiK1T+R
	 tAitw+gZe7vCRTKKDv9kigv06PlAK4kSFFlYWuwGoK78mqjmt4RfqBOonLBJgmNZ9TTCw
	 YH3PIo9wZKD61cwsk2IV5SWmqOlrjTBPFSjg4Dbe0ou5Jtjc7DOqZ1VdVkBDAhw4inw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UlQu9PoX;
	arc=none smtp.remote-ip=209.85.160.69
Received: from mail-oa1-f69.google.com (mail-oa1-f69.google.com [209.85.160.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21BC2606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 10:07:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21BC2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UlQu9PoX
Received: by mail-oa1-f69.google.com with SMTP id 586e51a60fabf-45e6091d8a1so3074007fac.1
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 02:07:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797847637; x=1798452437; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KjfezwJzTr2Q2UL7kgRYd5/4GO+KhMQxisK2Pd9q54o=;
        b=UlQu9PoX7c83GtUIvnhZD7rbUgyy+kllID2XX6qudsJYowK40rn9Mn3JTnIiUk7tPz
         esl+McPZ5Y5dmz5gU209M6RLkHPWOEcB3BtEFCd/T8MXcOLZn3Wdi4fc4KXC/OIyAuyD
         MyFHqC5x0IprHXAK/PP400/BY53i4yJSQun3M24PencwjgDcl7Vg6JXVbkUAJz2D2NKr
         w4a2fJR+1b7X77y+7+WzeR98/OUJAOZJAPfaKeQzNDvjVFeg3rGLju0z44/4KR2TwfIH
         82RzmVPebyNXfAX9m5xHJDR5NdrJW/Llc3mmSnvwhyIWsBFZBZdVp59URRbFATD3cpVP
         j1tA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797847637; x=1798452437;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KjfezwJzTr2Q2UL7kgRYd5/4GO+KhMQxisK2Pd9q54o=;
        b=2LjvLkJ5zDgaGojGcwCnowdPn8tEiJ4a43UVjc1QmpGG/qg707LYWIb+qCWrKxnRpJ
         HZh0dUyAXYZYVw9moZyC5fs28ha0LzLXhXPvEq9036e5hUzBVsJvHIy3cqHzTdtZlNFp
         OGaKnHjs5kYj88uvD+Dzt5C2vKnxV9sAS60ELPjwu0AbisoumbP/h5dI+yBkMeez0wGk
         8PWxZ0RMDTi0J6ulay+xx7k/wqE/e6++0VIxxp8TZRK2ygRuuRQEzLxU+YUhl4ymxp3v
         X8fUa+y4kj+b/PPtZTZ4t1Xe0HObyRBUY6kJVx/NT/g4Q+go7Fg6hfnM0P3dTHUQLRDX
         8+Lg==
X-Gm-Message-State: AB4q+uFDr+po9i0zBRZ82/FV3MC/rPfdUW70KYMdgskKnNZVdyfsvG1I
	GgLxBiXlPoHA1EAaz77c2KQ7UY9QETsBf75S4AFnpmFNtSI5Af318N4J083pmXyXbami12Gu1/7
	oDdgQAVSFtzRqFdjsIbjLUHkoOYRrDyl6rtwZ+PoIKlqhF9NdaaIMa7wmB5s9TeeHA+o6Pcb0SI
	9wxXZ5/rtug4xp/ou8mhCcDVkDik0sKmvnuRKAYEPi6mbA6CZ/5odvs1RzdztCHpt3C7Ba
X-Received: from jaic17-n1.prod.google.com ([2002:a05:6638:e0d1:10b0:624:4b09:1a9b])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:448b:b0:581:4c78:292b with SMTP id 5614622812f47-5856b52d504mr5173849b6e.25.1797847636782;
 Mon, 21 Dec 2026 02:07:16 -0800 (PST)
Date: Mon, 21 Dec 2026 10:07:15 +0000
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261221100715.2136192-1-zhenwenliang@google.com>
Subject: [PATCH net] tipc: don't distribute an empty bulk publication list
From: Zhenwen Liang <zhenwenliang@google.com>
To: netdev@vger.kernel.org, tipc-discussion@lists.sourceforge.net
Cc: Jon Maloy <jmaloy@redhat.com>, Tung Quang Nguyen <tung.quang.nguyen@est.tech>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Content-Type: text/plain; charset="UTF-8"

tipc_net_finalize() ignores the result of publishing TIPC_NODE_STATE.
If that GFP_ATOMIC allocation fails, cluster_scope stays empty, and the
next peer that comes up makes tipc_named_node_up() run
buf_msg(skb_peek_tail()) on an empty list in named_distribute(), a NULL
pointer dereference in softirq.

Return early from named_distribute() and skip the transmit when there
is nothing to send.

Reproduced with failslab on tipc_nametbl_publish() during
"tipc node set address" in one netns, then a TIPC link to a peer netns
over veth: Oops in tipc_named_node_up(). With this patch the same
injected failure is harmless and the link comes up.

The problem was found, and this patch prepared, with the help of a
formal analysis tool we are developing that uses AI assistance; I have
reviewed the analysis and the patch.

Fixes: cad2929dc432 ("tipc: update a binding service via broadcast")
Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
---
An empty cluster_scope is a valid state, and retrying the publish in
tipc_net_finalize() would not help with a list that is empty for other
reasons.

 net/tipc/name_distr.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/net/tipc/name_distr.c b/net/tipc/name_distr.c
--- a/net/tipc/name_distr.c
+++ b/net/tipc/name_distr.c
@@ -192,6 +192,8 @@
 		skb_trim(skb, INT_H_SIZE + (msg_dsz - msg_rem));
 		__skb_queue_tail(list, skb);
 	}
+	if (skb_queue_empty(list))
+		return;
 	hdr = buf_msg(skb_peek_tail(list));
 	msg_set_last_bulk(hdr);
 	msg_set_named_seqno(hdr, seqno);
@@ -219,7 +221,8 @@
 
 	read_lock_bh(&nt->cluster_scope_lock);
 	named_distribute(net, &head, dnode, &nt->cluster_scope, seqno);
-	tipc_node_xmit(net, &head, dnode, 0);
+	if (!skb_queue_empty(&head))
+		tipc_node_xmit(net, &head, dnode, 0);
 	read_unlock_bh(&nt->cluster_scope_lock);
 }
 
