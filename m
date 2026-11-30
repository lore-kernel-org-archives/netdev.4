Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063080;
	b=fzAj4B6wfj1kM9osaJ2WihNwl/+gPmDHQ7090uOfWB7wGY2wIuO0as2dRSqT3WkSWy5Z
	 cjs+efITeVvjMamM8c4fu64UYZ66MJFCtJsqWShBrCGc0nZs7LpTi/Ez96D0GN2YDlxM0
	 TygNVLwHxkwTcLy2XsaHxqJoa5Brp3y4fQgNPq/z+Wt9dH5eJafw7qI+vVqaQx69rd2jb
	 XU3UUF6otuC5x/TyuDzocmOpYEEX60OOawwgNdbAV4KtZK1E49jqfmqjvoMkpqPXRFKN+
	 vYAKzWmvlrlrb3IXEoAQaY2iL3iEILcM1FawO7ktdijCUhaoWEHFqG/TxOIY/VNFQVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063080;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GICZLWlllc999lDF+42hGfwN3H0+D2aqzWrbgOp7AlI=;
	b=J5Lecj+Dt65eL+Z7ZU/TCibz6axIKTs7urcg2mzZWLGsf9Lde5VtiXCpQJH7j9FBvqj5
	 yPSi6b1IdH/Xj0Q95FAQiZLoDyWTQdrsoUqpyv4jsBM4PvYFESrkeZBYx5aApUOiYAtoS
	 6bK/Jo9IrDAxnt6cq28cTR9/NLIJhpKiMZhUYRryPujuD11raGO8wpgybmJFgmVREbQ13
	 KowwWBGBAgNJZyA8jq4JSU+gOK7YGj8USFU1UhBqHTI0tyLWe5wg/ylEOQc7wuYZxvAT8
	 tQWIDuJsp3qkCfer34oPa4A237d1HWHd7Hgs8Ko1s6yVRwAIovL3xqlQnmxUTurNKZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=hz40U6K9;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05D7D606A320
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 18:24:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05D7D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=hz40U6K9
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so93858205e9.0
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 10:24:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1796063078; x=1796667878; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GICZLWlllc999lDF+42hGfwN3H0+D2aqzWrbgOp7AlI=;
        b=hz40U6K99FGAK90+EqjuH7EX4dpdfM4eWXvYi6a/txBDYRNerFkxV31s6NNNzj7k6m
         evXNsN6KSqOlkDpzh5PCiEQQwR+8K1IavR8rctZt6jQ7tIOJWgf43EOvtTZK6eVfzqjD
         Y672oqQQpTjKXZElt0185eddU51zplG7PahS70hrmdyid0wzG2Kum0h0/Od+3BWXGlHA
         eNP3aHwBaZOyro51Q6brqd/7AvE1MBKBxi4ii6HEtecNXmwx1bdZvVGIoMauBi/rNxFp
         8makuAk1711YLyYXPlQnJJDDnBAJqjPAQzQrcjnfBeyuv4iT+fb5ydtDbw7nwB1YW7nF
         X2lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796063078; x=1796667878;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GICZLWlllc999lDF+42hGfwN3H0+D2aqzWrbgOp7AlI=;
        b=FXUKVMKenuMH5umPuCmb1GyMzu88J0tPJLJcV+/8qzkuK8GEXtdmeMeVA3bQGC79ya
         bvx03BB+A4mzRKDuVYq34nGubogpJ+TJaud0i5wYtdBXbndA6V7zUquz5pl5iw4XBslh
         5IQS+M/9rePhChLIy2PYikqhCMxEg/INMSRA4zmbvj1a0jlSlgd4PnC+HzKHruXa97Fi
         4fJ5OW72yW6dq3p6gZFwXDgkwTGn+RctVgPmOHlkPUP5uMXYu5x1ww9QPw7/zhhkLWu6
         1DFOfQf2PvGDqgdnEDhAdFEHm9Le/j7sqm6566bQBR4SrBKcKOMnw1xZtDJ9awueFHhG
         cUmg==
X-Forwarded-Encrypted: i=1; AL+hErEiAjyf+HxYde65cUvIgho0EkkMXt9yCLwIta32kNWZ4Ou0Wvsqfoaw9HA3hmnigW+MWAGulOs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9SwCCOfiAhiFd1/K49KtK9XrUs7fW9GmocX7tHkQjHNz12nXzL
	Oh0UlehSWeujSSc0sLw5vNeBqRapvFpDgXqQXgpN0Uv5HlDtbYFq2IwBcnfya8zmI9fGHhmwb/T
	7pgmt5ioyHg==
X-Gm-Gg: AZFdTZdVC9ICJMFhJjIH+3BWPE2gG3TRh+VGLp3jhnWcyCMJOYepJ/NlE1uBWQkkz2+
	M34tHXxwWWQNZKJtAq2wdX/DF+xPBJfkovs9rBc906Bc2bDyW8U8aAL9DXleA0IEfUcrLD+Qjji
	MA4zTS8E/6GEw1TQL4EK2ZkBgZPYN16n+a5R8KOPvPDqD1BmgjRx21V1Tp6v5D/Hz92V3zpuLa3
	5bTbh7e5aDdptws9K01V/3DVtuCLMCcJcvMVry1nyruj2bIBuc9+nYzIrwSUVn+pafhpNDaONbA
	sB1QMHnHphXnJOx6kACwgExVHj6JaEhAvdXVYtQIriH6LldQTNcHHrHVy1Q6CcGZVnyIRiGNllR
	eP+LvVMwKW7K7cGhOQQ6/zCYEq5dGUnerRhH9cSZGMEZb6gm7bfvaiepYUZRJCTgg6Z1L7n1MTU
	CT0fT/PJ2M/Q73e8L2HZ9LMPa5TukBht9jMG3Qmgfio6T0zE7G8Dj04pFcC1aFF8yAgcDZK2VeT
	zUwbYAEdCube41+RvNtGJe7iDmZLapkyFKoinVXrmrwn1XuujV9lyZVJHQOuhL5RYV1mZWfHL4D
	Ce5G/0g+S5JxhG2ddKf8+Ck357jOro5IhNzoQ3YmDaB5/mXaE6Q=
X-Received: by 2002:a05:600c:3ba4:b0:4ba:493b:3401 with SMTP id 5b1f17b1804b1-4bb8880abafmr827028265e9.9.1796063078117;
        Mon, 30 Nov 2026 10:24:38 -0800 (PST)
Received: from localhost (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bb853a9687sm1060929825e9.10.2026.11.30.10.24.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:24:37 -0800 (PST)
From: Nikolay Aleksandrov <razor@blackwall.org>
To: bpf@vger.kernel.org
Cc: Nikolay Aleksandrov <razor@blackwall.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Martin KaFai Lau <kafai@fb.com>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Joe Stringer <joe@wand.net.nz>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	netdev@vger.kernel.org
Subject: [PATCH bpf] bpf: orphan unsafe prefetched sockets in skb_do_redirect
Date: Mon, 30 Nov 2026 20:24:24 +0200
Message-ID: <20261130182424.2879469-1-razor@blackwall.org>
X-Mailer: git-send-email 2.47.3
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

tc ingress can attach a prefetched socket that is borrowed under rcu.
A sync-cookie request can also carry a borrowed listener. Redirects that
queue the skb can outlive that protection and peer redirects can carry
the assigned socket into another netns.

In skb_do_redirect keep the assignment only for tc ingress-to-ingress
redirects within the socket's netns when the skb already owns a reference
to a full socket. Orphan other prefetched assignments before forwarding so
the receiving stack can perform its normal lookup.

The problem was found during reviews of patches that add bpf_sk_assign
egress support and is very easy to hit, here's one way:
 - TCP SYN arrives at tc ingress
 - bpf_sk_assign attaches the listening tcp socket
 - bpf_redirect sends the packet via iface egress
 - The listener closes while the packet is still queued
 - Releasing the packet accesses the freed socket

A resolved trace looks like:
 [   24.345648] BUG: KASAN: slab-use-after-free in sock_pfree (include/net/sock.h:2295 include/net/sock.h:3047 net/core/sock.c:2865)
 [   24.345657] Read of size 1 at addr ffff88810cdf1a12 by task swapper/2/0

 [   24.345663] CPU: 2 UID: 0 PID: 0 Comm: swapper/2 Not tainted 7.4.0-rc4-g7cd8495c0f16 #1 PREEMPT(full)
 [   24.345666] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
 [   24.345669] Call Trace:
 [   24.345672]  <IRQ>
 [   24.345676]  dump_stack_lvl (lib/dump_stack.c:94 lib/dump_stack.c:120)
 [   24.345681]  print_report (mm/kasan/report.c:378 mm/kasan/report.c:482)
 [   24.345684]  ? sock_pfree (include/net/sock.h:2295 include/net/sock.h:3047 net/core/sock.c:2865)
 [   24.345693]  kasan_report (mm/kasan/report.c:595)
 [   24.345697]  ? sock_pfree (include/net/sock.h:2295 include/net/sock.h:3047 net/core/sock.c:2865)
 [   24.345701]  ? ip_rcv_core (include/linux/skbuff.h:1330 net/ipv4/ip_input.c:601)
 [   24.345704]  sock_pfree (include/net/sock.h:2295 include/net/sock.h:3047 net/core/sock.c:2865)
 [   24.345707]  skb_release_head_state (net/core/skbuff.c:1167 (discriminator 8))
 [   24.345711]  sk_skb_reason_drop (net/core/skbuff.c:1187 net/core/skbuff.c:1203 net/core/skbuff.c:1242)
 [   24.345715]  ip_rcv_core (include/linux/skbuff.h:1330 net/ipv4/ip_input.c:601)


Fixes: 7ae215d23c12 ("bpf: Don't refcount LISTEN sockets in sk_assign()")
Fixes: 9aa1206e8f48 ("bpf: Add redirect_peer helper")
Fixes: e472f88891ab ("bpf: tcp: Support arbitrary SYN Cookie.")
Signed-off-by: Nikolay Aleksandrov <razor@blackwall.org>
---
This patch was taken out of the bpf_sk_assign set, re-worked and re-tested.

For Sashiko and the other bots since they will complain:
 Classic mirred redirects, bridge and OVS forwarding and tunnel
 decapsulation can also queue borrowed assignments or carry a prefetched
 socket across namespaces. Those paths need separate handling.

CC: David S. Miller <davem@davemloft.net>
CC: Eric Dumazet <edumazet@kernel.org>
CC: Jakub Kicinski <kuba@kernel.org>
CC: Paolo Abeni <pabeni@redhat.com>
CC: Simon Horman <horms@kernel.org>
CC: Alexei Starovoitov <ast@kernel.org>
CC: Martin KaFai Lau <kafai@fb.com>
CC: Daniel Borkmann <daniel@iogearbox.net>
CC: Joe Stringer <joe@wand.net.nz>
CC: Kuniyuki Iwashima <kuniyu@google.com>
CC: netdev@vger.kernel.org

 net/core/filter.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/net/core/filter.c b/net/core/filter.c
index ea20fd2be65c..9e7d6c03e542 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -2553,6 +2553,21 @@ static struct net_device *skb_get_peer_dev(struct net_device *dev)
 	return NULL;
 }
 
+static void skb_redirect_prefetched_sk(struct sk_buff *skb,
+				       const struct net_device *dev, u32 flags)
+{
+	struct sock *sk;
+
+	if (!skb_sk_is_prefetched(skb))
+		return;
+
+	sk = skb->sk;
+	if (!skb_at_tc_ingress(skb) || flags != BPF_F_INGRESS ||
+	    !net_eq(sock_net(sk), dev_net(dev)) || !sk_fullsock(sk) ||
+	    !sk_is_refcounted(sk))
+		skb_orphan(skb);
+}
+
 int skb_do_redirect(struct sk_buff *skb)
 {
 	struct bpf_redirect_info *ri = bpf_net_ctx_get_ri();
@@ -2565,6 +2580,8 @@ int skb_do_redirect(struct sk_buff *skb)
 	ri->flags = 0;
 	if (unlikely(!dev))
 		goto out_drop;
+
+	skb_redirect_prefetched_sk(skb, dev, flags);
 	if (flags & BPF_F_PEER) {
 		dev = skb_get_peer_dev(dev);
 		if (unlikely(!dev ||
-- 
2.47.3

