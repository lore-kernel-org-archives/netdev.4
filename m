Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798800032;
	b=tNmE6XKEPzef6QXO40koWZRRQg1tpwui3W+wyWXQvxEwa7s+DcaIcPIGQWpY0+rjVE8V
	 6ZIpxV18PUtWO/bN6WXyftpakrPzMOUNWVfL7fN8uAgTP9/DBlCnrylmUUuCfwnNw2R4M
	 bWTPpGijzWgaBuCISY7oS3WcJP+dxw3BggOQHz2Jf4wN72MpC1yHkkfK39wu5XMDqd2Dy
	 ybW1BAHpjOvLVLfmSsi4tEJrm1f+lCi5H+9o4ceBPPVs5u+zBkusltK4EStMs/BELSQ5s
	 2As+scvLyxIVkjKxEJxxkQTlK1df1XWqkn7WrcPtjkNzDGUcHWwVWzGyCv6wr4EITLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798800032;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QSqSs9JmKejVZoDeg94eu4+qStKSaumPFNsAyc/TfkY=;
	b=f3Ss9i41oWnm+Ko4NlJVj/fSH8a8Y2CZDrbHrXi3l2oZm3QdSMtCUv3OIpRbu46VKe6x
	 lTe0s8TKB5MuH3DLofbn2lNCymkfyuHLI8hU5yAhdS3LYKfz5mQUUWjImJ7aFTg10HKz2
	 2wggZ2rvui4/JGw1yNLqEYoOqPUWa7SMWekwaYbAsrEdhD9aKpXfKJOhKYqvsP5T9vID6
	 ZsREV8qDbVhO65iQ/gno6ltE1GnOuI7tM9J+RQL04kywZiLcir1SoLydKN2/UJY6JZuJg
	 enV+uXE0AXuLDSTXINuhcv63DnEMT8kyYV/C8hrFn71kY4HabV6mntNhO2nZYSyWiOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G4kL0I0o;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C733B606A31F
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 10:40:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C733B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G4kL0I0o
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce1b6a65227so3465236a12.1
        for <netdev@vger.kernel.org>; Fri, 01 Jan 2027 02:40:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798800031; x=1799404831; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QSqSs9JmKejVZoDeg94eu4+qStKSaumPFNsAyc/TfkY=;
        b=G4kL0I0oObaPFzA7ZHkWPk2XKVnIx7AeEtPKMxDKwtqjFEoQEe066tknK/LlqHpag1
         ozuW636l+i1iyW+HOUHvTM+RksYXbkhrrvUNa1B7K146gUZ4l4rtQ4Ow15VLXdcktf/f
         exyDuyKyfJ/Ll/w7eT2bsOJs3UUWJ2yME1VgPIZZpLP2aS3xBv9mHNFUZXlPmsbTOgGI
         vqIMjOAGmx8AQimQrF5xSLfWaQAHVlxdLuiydWOIx/zgz4W4UVjcsl0LbEgjLrBjjI4f
         6xKeUENQ+NB0p0NVwz6T2e8qPKSD4SdvEQ/WTSpxYVdtjQAp5aWzfG5SAG/U+fDpL8Yd
         cg6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798800031; x=1799404831;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QSqSs9JmKejVZoDeg94eu4+qStKSaumPFNsAyc/TfkY=;
        b=IEwmBwWDMm61wQuyuwrncgzqpf1A0ZvN08VMuS1cylHY6AP3g8+n2kJZoFvcEoHwa/
         XMsRKfzG+whB0InXxmEhJp138v3PHVt46FYaMlMgdtUQKN2ImpPoHLdxfboCuj4s4hFJ
         JLHNKFHiaWz358EDSqcb6MkCTjwwW/fc2REwuxzFKrjxwh6pXl8e92HHVlrFCj/I2v8q
         c7RyEVqHE1pu3TC3rcFc9LsgR84uJeVKibKqF8yL5Y9yR9JM9h5o2WlMSHb8bk3qSOGB
         NeEeFgJx3bwTfPtfL8XWevdfHK/HFnV0nVn3Im++dZKvNd19WrW6clxxte2LLqnBTdvu
         AXWQ==
X-Forwarded-Encrypted: i=1; AL+hErGbgGu/rXDI9x0P09J9u6fGq8l9OCctJP7pZLO8OwVVF9my+XPuXKLQz+IGNjoh7BFJPRCHL60=@vger.kernel.org
X-Gm-Message-State: AB4q+uGcyazwPgBEOacUYCjrryKb/iXciCuOqJMyIt+zIkYtRZynMqqy
	3AzOeuFOZK9AbejnP4NIUZDts1FjjGzoiUebIGYauw3EpR0h7L3Yao04
X-Gm-Gg: AZFdTZffUDiPEEPsl2TbgLks/35yBwRnYuQ/8PBOmGPB3eNLDCI9gYq9m8bZZN9GBnF
	AVRytvI9uH8I9oQONoLwMZS+ytf54Q05eG+QkGK2XUh+f42Mso3wk6ASkJbIBMkwEXAtM909yRn
	D/RdbmLai3wZOWj19nK9wWlAjKCGErYoYVTDPy27+yXI0V5jbKT6HIPWFmeNymW7JvLK074WUpc
	fT9ffn6FgYWyF9eKYzKmahQc7xaezSxdMVcg/0DeZNxcn/W3Xlqm+6bvRQmXJYRFGyYtOwmlIy/
	VysBcXEbgeJs7rIpMLJ6fbDWKxQKSuEWfngbY+h0PV4G4P2ZtmB2I5TGAcSVll6rlA0qnnj7FQz
	RU+jPq6uNANxQFJ7UD5AkLmdqr6DV2ACyQjvf89kJms7dpWpyVzN/F+kX4ymvStPFWEl8ZrhrgM
	3/TGh8xt8Ix5UoZ6GDw7kIQdjTycRuuwZMStpa+tGHgp/BXJqA68Un98uXxnJXIjYUvRe2qJqm9
	z4jZS4MPaBIHIqJ+QswLKU+au2A1Glg8kYo711Wx7Q4/ijSKVQzMpcB4m6NwAv/GFXYf/UZGYzX
	MxzXJ+sUpmTCgFUwymWljcHI+IAHRqV9In/7epC8f9kvvSYzc2eE+XLJTX9KdXWr/CE70aDuR1L
	/TY3hB2zyqQ==
X-Received: by 2002:a17:90b:4a4e:b0:3bc:4920:aa9c with SMTP id 98e67ed59e1d1-3bc4920ac5fmr15982416a91.17.1798800030988;
        Fri, 01 Jan 2027 02:40:30 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbbae813c7sm55399738a91.8.2027.01.01.02.40.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 02:40:30 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Minjun Choi <sbfmt06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net v2] l2tp: fix use-after-free of the route and device in the reorder queue
Date: Fri,  1 Jan 2027 19:40:25 +0900
Message-ID: <20270101104025.1964-1-sbfmt06@gmail.com>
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

The route of a received skb is usually not refcounted. It is only valid in
the RCU read-side section in which the skb is received. But an skb that
arrives too early stays in session->reorder_q until the missing one
arrives. The route can be freed in the meantime.

If the session socket is not bound to a PPP channel, pppol2tp_recv() then
calls sock_queue_rcv_skb(), and skb_dst_force() writes to the refcount of
the freed route:

  BUG: KASAN: slab-use-after-free in __sock_queue_rcv_skb (include/linux/instrumented.h:112 include/linux/atomic/atomic-instrumented.h:1475 include/linux/rcuref.h:87 include/net/dst.h:311 include/net/dst.h:327 net/core/sock.c:513)
  Write of size 4 at addr ff11000014503a40 by task l2ro/57
   __sock_queue_rcv_skb (include/linux/instrumented.h:112 include/linux/atomic/atomic-instrumented.h:1475 include/linux/rcuref.h:87 include/net/dst.h:311 include/net/dst.h:327 net/core/sock.c:513)
   sock_queue_rcv_skb_reason (net/core/sock.c:536 net/core/sock.c:527)
   pppol2tp_recv (include/net/sock.h:2579 net/l2tp/l2tp_ppp.c:227)
   l2tp_recv_common (net/l2tp/l2tp_core.c:692 net/l2tp/l2tp_core.c:740 net/l2tp/l2tp_core.c:1001)
   l2tp_udp_encap_recv (net/l2tp/l2tp_core.c:1105)
   udp_queue_rcv_one_skb (net/ipv4/udp.c:2486)

skb->dev is not refcounted either. A socket filter can read it after the
device is freed, and dev_forward_skb() uses it for l2tp_eth.

An unprivileged user can do this without any capability or namespace, if
another host sends the packets and the routes change in the meantime. A
new address on another interface is enough for that. In a user and network
namespace, the user can do all of this alone.

Drop the outer route, nothing needs it any more. Replace skb->dev with the
loopback device of the same netns, which stays until the tunnel is gone.
dev_forward_skb() still sees the right netns.

Do so for every packet, not only for those that have to wait. All of them
go through reorder_q, and once a packet is there, another CPU can take it
out and deliver it, in an RCU read-side section that may have started too
late to protect the route and the device.

This changes what a filter on a PPPoL2TP socket sees: SKF_AD_IFINDEX,
SKF_AD_HATYPE and __sk_buff->ifindex are now those of the loopback device.
__sk_buff->ingress_ifindex is still that of the receiving device.

Fixes: 9e9cb6221aa7 ("l2tp: fix userspace reception on plain L2TP sockets")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
v2:
 - Say in the changelog that a socket filter sees another device now, and why
   this is not limited to packets that wait (Sashiko). No change to the code
 - The route may have a refcount, fix the comment (Sashiko)
 - Decode the stack trace, and move the note about the AI assistant below
   the ---
v1: https://lore.kernel.org/netdev/20261229015131.152-1-sbfmt06@gmail.com/

The review also lists three possible problems that are older than this patch: a
socket from bpf_sk_assign() without a refcount, packets that are queued while
the session is deleted, and the sequence state, which is updated without a lock.
They are not addressed here.

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU on x86-64, with KASAN, on
net main and 6.18.71.

 net/l2tp/l2tp_core.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/net/l2tp/l2tp_core.c b/net/l2tp/l2tp_core.c
index aec84c8893b..f76ffc81b44 100644
--- a/net/l2tp/l2tp_core.c
+++ b/net/l2tp/l2tp_core.c
@@ -983,6 +983,12 @@ void l2tp_recv_common(struct l2tp_session *session, struct sk_buff *skb,
 	L2TP_SKB_CB(skb)->expires = jiffies +
 		(session->reorder_timeout ? session->reorder_timeout : HZ);
 
+	/* The outer route may not be refcounted, and the receiving device is
+	 * not. Both can go away while skb is in reorder_q.
+	 */
+	skb_dst_drop(skb);
+	skb->dev = tunnel->l2tp_net->loopback_dev;
+
 	/* Add packet to the session's receive queue. Reordering is done here, if
 	 * enabled. Saved L2TP protocol info is stored in skb->sb[].
 	 */
-- 
2.43.0

