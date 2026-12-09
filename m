Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785638;
	b=AA7A+eaAXCNj5Er49dJ00CHDlBSQHvcKyi7UkOPE9liQd4BUiiaYI8tAwimgM+i8XuwR
	 k1OWUqyukchaIfzFz/WxmCrJDFOIqvQvx+QnYwVkLAzp++lkMLqj1ob8VIh0kD4YoV2RA
	 Q+8Vmb6xlcF7yEjDS0LTDvaXtGcmi7oK/OvWcp+zG9SgRcyqt0sFJCrqTzc96Qn9TwzXv
	 hdoqLaTK6rkUqusPXMP7y1x1pY4k4wJXg8orIO64JgqJvrIBEzl9U1zpqmkF1SUTsZIG3
	 a+0OYbJM9wQTqjIY3ZP3St3JIIUz551itlMG2iY4Su2SZvo1E1ewB0SpgWgKmTYuxGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785638;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=uedQiBcKQ8q/xBa6ai/EEMb58koAHmi2CCt2LHKAw3w=;
	b=s8ZjlGrwaLdO7AsUWsB+dahKFbxjA7BW0oj7MtWcZRxhm5Ng65HZl72VFtNoDc00SoG5
	 A+sgjR+FI87YuGkLvtLMjajvUF49eQJ4lvabuzwxoV4fp0oElYS9YUHxUjLtvHpyLDQtg
	 gRzVSWeT8f7lkbi9v0lP9aOsA8aa3F0auWfojL+OPzhswspMf+UdI+oMB5rsiKKK9MMXn
	 D4YFQpzeWIIS2+xsOhYtk3EZrzqGaUI5N5grls3QndyRBlBo7W34n+7xa+6tIXh/qJ4JW
	 4rus/YGoZav0QKnZDsntYrzRHLwxheUb/eYwEP+OlC8aFNOrHAe0FSGkswCt+sWJEVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tavip.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=F9tLzLGG;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 309FA606A336
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 03:07:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 309FA606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tavip.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=F9tLzLGG
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4fb73e868aaso560361b6e.0
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 19:07:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796785637; x=1797390437; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uedQiBcKQ8q/xBa6ai/EEMb58koAHmi2CCt2LHKAw3w=;
        b=F9tLzLGGGRZ5+LLP1HiVQqr8sVbWyfSmdJUkwY4YsQhzNguHueDM16Szdsvmu2hl8I
         vS/LAbYiILZoc8bcQj/mPcCFmSPi8v6OpR5HhFA1Y4b0LI6kJXmddeuYMtPlyntE776G
         nGOMX6ON9BAYvoq2ECzoOsIbSpSkgFkpcgHgRplrmkWPFsnz3jsZtX8WPo3DmgPm2XbZ
         CQpkHTPtS+dkUomDLJEfLeH/C3TpvOWMriI+8TV4h/HKOSA8eIS80HdyFkbBHP3h1MRL
         YmljKESyivAZx2Y8OT2Svqj++0a5SWbV7La+2cTJowWtnwEePJuK71qZpKywrvkH55ZV
         1Q9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785637; x=1797390437;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uedQiBcKQ8q/xBa6ai/EEMb58koAHmi2CCt2LHKAw3w=;
        b=FzCS6CaVMUzPipUHD1za5BCCXfReiimBCu82oAcWTtyJqIGH3Mp2ESXXK/aXeKgkfU
         xO86nczMZlsNBizkgRwwmiUC7+XlbXbjP6x95vgH/whkP2AUvgqNdF1aqT0qo9tGi4qX
         /n6BGeB6y6a1rYSaDIkP9tYkboq14WEBovFEU8CdBtzkaqHzK0z5Jr71QwhtICqNtN+p
         lxmtu91Tm8xzvwCX6959X7d0G0uVghS+0iIkCDggHXcLhAefOc4xArE/c0DHCaws+elf
         xg2zKreYi3lI8d8CF4PMhlTYVsQd3FaJxFjMi8PiZw7Uop5qqNKr7jZL6JV2H6C7d6Bk
         o67A==
X-Gm-Message-State: APuU4Z8lp2FvCxrCJKH6UAnRcFNTHVPVN9FGLthNNnKjqAixU5rpAsuN
	iZ3BmNxVf/MAcqpqNV6Q7M4N3Rur+GrtR30qQxpwb0UqpoDDZHJnAU+brHT03Vg5dRDmeFGQ3J5
	d8N/Wi6PXhOXGLBDxF/dq3B8l3OPTJtlbUNPMSKdkqiOOgHRA52uOcZAvVfBasKa3YSgH++lffF
	uwAMiqgenatwj7MtixKNLSxgiVwRPBokQ=
X-Received: from iojj9.prod.google.com ([2002:a05:6602:8209:b0:9ea:3f2b:3781])
 (user=tavip job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:199f:b0:503:8f9d:f11a
 with SMTP id 5614622812f47-57f93e7328dmr1239716b6e.29.1796785633706; Tue, 08
 Dec 2026 19:07:13 -0800 (PST)
Date: Wed,  9 Dec 2026 03:07:00 +0000
In-Reply-To: <cover.1796769075.git.tavip@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1796769075.git.tavip@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <f38ba057d5684bed667334d5880835d9f1335ad3.1796769075.git.tavip@google.com>
Subject: [PATCH net v3 5/8] net: skbuff, skmsg, strparser: reject unreadable frags
From: Octavian Purdila <tavip@google.com>
To: netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Cc: Mina Almasry <almasrymina@google.com>, Narcisa Vasile <narcisav.kernel@gmail.com>, 
	Stanislav Fomichev <sdf@fomichev.me>, Kaiyuan Zhang <kaiyuanz@google.com>, David Ahern <dsahern@kernel.org>, 
	Ido Schimmel <idosch@nvidia.com>, John Fastabend <john.fastabend@gmail.com>, 
	Jakub Sitnicki <jakub@cloudflare.com>, Jiayuan Chen <jiayuan.chen@linux.dev>, 
	Sabrina Dubroca <sd@queasysnail.net>, Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
	Jesper Dangaard Brouer <hawk@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Edward Cree <ecree.xilinx@gmail.com>, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

__skb_to_sgvec() and __skb_send_sock() assume paged fragments are
CPU-accessible struct pages and pass skb_frag_page() to sg_set_page()
and bvec_set_page().

With queue-based devmem RX (NETDEV_CMD_BIND_RX + flow steering),
unreadable net_iov skbs can reach these paths via kTLS TLS_RX or a BPF
sockmap attached to the receiving socket:

- kTLS TLS_RX calls skb_to_sgvec() via tls_decrypt_sg().
- BPF_SK_SKB_VERDICT redirect panics in skb_splice_from_iter() via
  __skb_send_sock().
- BPF_SK_SKB_STREAM_PARSER hits skb_to_sgvec() and livelocks in
  sk_psock_backlog(), which retries skb_linearize() on any negative
  return.
- strp_recv() maps mid-message pskb_pull() failures to -ENOMEM,
  re-queuing indefinitely, and does not propagate skb->unreadable onto
  head when chaining onto head->frag_list.

Fix these paths as follows:

- Return -EFAULT from __skb_to_sgvec() when the requested range touches
  unreadable frags.
- Pre-validate the requested range in __skb_send_sock() so no linear
  prefix is sent before returning -EFAULT.
- In sk_psock_skb_ingress_enqueue(), propagate non-EMSGSIZE errors and
  return -EFAULT before linearizing an unreadable skb.
- In strp_recv(), abort with -EFAULT when pskb_pull() fails on an
  unreadable skb, and propagate head->unreadable across frag_list
  appends.

Found by code inspection while developing per-socket devmem RX. The
sockmap crash and livelock were reproduced on netdevsim, and the
underlying helpers are covered by the accompanying net_test KUnit tests.

Fixes: 65249feb6b3d ("net: add support for skbs with unreadable frags")
Signed-off-by: Octavian Purdila <tavip@google.com>
---
 net/core/skbuff.c         | 45 +++++++++++++++++++++++++++++++++++++--
 net/core/skmsg.c          | 18 ++++++++++------
 net/strparser/strparser.c |  6 ++++++
 3 files changed, 61 insertions(+), 8 deletions(-)

diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index c854bfa850f35..0bcad36c437b3 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -3340,6 +3340,41 @@ static int sendmsg_unlocked(struct sock *sk, struct msghdr *msg)
 	return sock_sendmsg(sock, msg);
 }
 
+static bool skb_send_sock_readable(const struct sk_buff *skb, int offset,
+				   int len)
+{
+	const struct sk_buff *head = skb;
+
+	if (likely(skb_frags_readable(skb)))
+		return true;
+
+	while (len > 0) {
+		int headlen = skb_headlen(skb);
+		int pagelen = skb_pagelen(skb);
+
+		if (offset < pagelen) {
+			int slen = min(len, pagelen - offset);
+
+			if (offset + slen > headlen &&
+			    unlikely(!skb_frags_readable(skb)))
+				return false;
+			len -= slen;
+			offset = 0;
+		} else {
+			offset -= pagelen;
+		}
+
+		if (skb == head)
+			skb = skb_shinfo(skb)->frag_list;
+		else
+			skb = skb->next;
+		if (!skb)
+			break;
+	}
+
+	return true;
+}
+
 typedef int (*sendmsg_func)(struct sock *sk, struct msghdr *msg);
 static int __skb_send_sock(struct sock *sk, struct sk_buff *skb, int offset,
 			   int len, sendmsg_func sendmsg, int flags)
@@ -3350,6 +3385,9 @@ static int __skb_send_sock(struct sock *sk, struct sk_buff *skb, int offset,
 	unsigned short fragidx;
 	int slen, ret;
 
+	if (unlikely(!skb_send_sock_readable(skb, offset, len)))
+		return -EFAULT;
+
 do_frag_list:
 
 	/* Deal with head data */
@@ -5398,6 +5436,9 @@ __skb_to_sgvec(struct sk_buff *skb, struct scatterlist *sg, int offset, int len,
 		end = start + skb_frag_size(&skb_shinfo(skb)->frags[i]);
 		if ((copy = end - offset) > 0) {
 			skb_frag_t *frag = &skb_shinfo(skb)->frags[i];
+
+			if (unlikely(!skb_frags_readable(skb)))
+				return -EFAULT;
 			if (unlikely(elt && sg_is_last(&sg[elt - 1])))
 				return -EMSGSIZE;
 
@@ -5452,8 +5493,8 @@ __skb_to_sgvec(struct sk_buff *skb, struct scatterlist *sg, int offset, int len,
  *
  *	Fill the specified scatter-gather list with mappings/pointers into a
  *	region of the buffer space attached to a socket buffer. Returns either
- *	the number of scatterlist items used, or -EMSGSIZE if the contents
- *	could not fit.
+ *	the number of scatterlist items used, -EMSGSIZE if the contents
+ *	could not fit, or -EFAULT if the range touches unreadable fragments.
  */
 int skb_to_sgvec(struct sk_buff *skb, struct scatterlist *sg, int offset, int len)
 {
diff --git a/net/core/skmsg.c b/net/core/skmsg.c
index 4089901a95812..9818f1703c267 100644
--- a/net/core/skmsg.c
+++ b/net/core/skmsg.c
@@ -554,16 +554,22 @@ static int sk_psock_skb_ingress_enqueue(struct sk_buff *skb,
 {
 	int num_sge, copied;
 
-	/* skb_to_sgvec will fail when the total number of fragments in
-	 * frag_list and frags exceeds MAX_MSG_FRAGS. For example, the
-	 * caller may aggregate multiple skbs.
+	/* skb_to_sgvec will fail with -EMSGSIZE when the total number of
+	 * fragments in frag_list and frags exceeds MAX_MSG_FRAGS, or with
+	 * -EFAULT when the range touches unreadable fragments.
 	 */
 	num_sge = skb_to_sgvec(skb, msg->sg.data, off, len);
 	if (num_sge < 0) {
+		if (num_sge != -EMSGSIZE)
+			return num_sge;
+
+		if (!skb_frags_readable(skb))
+			return -EFAULT;
+
 		/* skb linearize may fail with ENOMEM, but lets simply try again
 		 * later if this happens. Under memory pressure we don't want to
 		 * drop the skb. We need to linearize the skb so that the mapping
-		 * in skb_to_sgvec can not error.
+		 * in skb_to_sgvec can fit within MAX_MSG_FRAGS.
 		 * Note that skb_linearize requires the skb not to be shared.
 		 */
 		if (skb_linearize(skb))
@@ -1028,8 +1034,8 @@ static int sk_psock_verdict_apply(struct sk_psock *psock, struct sk_buff *skb,
 		/* If the queue is empty then we can submit directly
 		 * into the msg queue. If its not empty we have to
 		 * queue work otherwise we may get OOO data. Otherwise,
-		 * if sk_psock_skb_ingress errors will be handled by
-		 * retrying later from workqueue.
+		 * if sk_psock_skb_ingress errors it will be handled
+		 * (retried or aborted on hard error) from workqueue.
 		 */
 		if (skb_queue_empty(&psock->ingress_skb)) {
 			len = skb->len;
diff --git a/net/strparser/strparser.c b/net/strparser/strparser.c
index 9c1559d7923f2..a278902c6697a 100644
--- a/net/strparser/strparser.c
+++ b/net/strparser/strparser.c
@@ -115,6 +115,11 @@ static int strp_recv(read_descriptor_t *desc, struct sk_buff *orig_skb,
 				return 0;
 			}
 			if (!pskb_pull(orig_skb, orig_offset)) {
+				if (!skb_frags_readable(orig_skb)) {
+					kfree_skb(orig_skb);
+					strp_parser_err(strp, -EFAULT, desc);
+					return 0;
+				}
 				STRP_STATS_INCR(strp->stats.mem_fail);
 				kfree_skb(orig_skb);
 				desc->error = -ENOMEM;
@@ -203,6 +208,7 @@ static int strp_recv(read_descriptor_t *desc, struct sk_buff *orig_skb,
 			head->data_len += skb->len;
 			head->len += skb->len;
 			head->truesize += skb->truesize;
+			head->unreadable |= skb->unreadable;
 		}
 
 		if (!stm->strp.full_len) {
-- 
2.56.1.987.g2ec0ab4260-goog

