Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796674135;
	b=K9ChVUlzIWxsz+5xJZ6B20MdsVnVoiAt4FvugwSfMLFKS2tni/jsFoRwJcAAPvX7u+mb
	 ex+7UpQnbuow4U4uLdgr9xrQQaLLcyb814qpdJ14/NY3AnaJD7rSzPcKgt+JfhdPpqGXt
	 CkA/6tqC/ou8hhH4qTAlKkeu+CxKaLPWWlTTkItaXXNE1uKyyljQLAs/zAp6xHVFhrk91
	 WF/YouGHkv0YeiwdmaIcTdzzOStjjf1H9cQS58yAFAYiz3Hv3QyzVgODIKxVWAw/obBS7
	 CfgHIQCmOAy6Sl1+ik6DNu91AqqGWHc+NpmDZtt9tPO1ynlmTqmBnmhG4AJleqletog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=KpsLI5FZcaB7NF5VazhBsmtrGfcOFTDh0AjjfhwEoho=;
	b=asTuuYTN67EL4q+pdmnD9VpW7mE0OhDVwk9V8Kul4zi7eDxpQp2c2frBGwu05e0dnmfu
	 k5ALTzxZwZ36/QG+f2LxpNeEyEFQ76zmZBnkOaZnmha1msNyG+ib2JGZ/Mg8E2t6QttPz
	 JNKvs7Z8im78Kzvb3QfaDqANiPtVsHIlfvUgd4m3NDRoso1rK2Tzn0hnmhiJmw0yLE+L7
	 YjAbAaXf3m5kSm2me81kkNv47yiexbONSscz4bLrGltXg0MeLXJLUHoQ82KjvMXlVaVoW
	 zgYEHxOzkyaRNwjlnTDrNIEDtW8xBjhx4QXhkZ8OY4vWtvDG0Mp4afDDbz1w+NcxOWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tavip.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TgzwymDi;
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3389606A33F
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 20:08:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3389606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tavip.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TgzwymDi
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b4092b645aso70462a91.2
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 12:08:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796674134; x=1797278934; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KpsLI5FZcaB7NF5VazhBsmtrGfcOFTDh0AjjfhwEoho=;
        b=TgzwymDieA9x/bdbrrVdzQTSMlbvcNwDHTk6WqpM4zuEudXC47AUnmDXLuApgInTIR
         B9r11sz99CmTeb1L0z/US30Ahvn01u/MgGYeUokItDC674JrTHGf/kEpdSPfklXAsNqO
         b4HF1xEyByNEprNr1Tv8utdpvEUeDrrrjOoDgWOLRXHPDf7D13BDTrZAQ/WYadsB/oc9
         lIGdQYWbhDWqlB9Tk2adszzb2pBXHMcO6/7lQP5+ML3G6uQwG7lpkr71op6H6Wb+1nn+
         W8NIbS4zlAm3d6AvLPi07kXLm4uhX5cPNCPdD7N5PwzkbLoOSMBvHB/JTzMoXy6NDzm1
         cetA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796674134; x=1797278934;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KpsLI5FZcaB7NF5VazhBsmtrGfcOFTDh0AjjfhwEoho=;
        b=VL9yKdx9hCHZ7PKXqJxjnETAoGjMeySbG5rLr9UcOTtClTTRX5UCCYq4yWRzA2PX3L
         htfyRlWrZNXDNFL7870++os9Vjik9BfMWQ25BR/EjujSxCNbaTwK2KaNdxcb5wvIXdXg
         NY4x6VWZfg+Zol3uKhbv55i8/7uxrf0RFnJcDgfxH1eAyxdjX7jWyw+wClTNyEqpHphC
         j+fLK+OqZatQWU0C8IakHEt0zUmiJ1aFHdk+t7uz8QwC05chV7+w+h0S8hVa15nNkHSV
         rptzCY+7cJP/o+MBVluyCoinonJ+pJqBHZFoI2oJci9v1d5xeeXBPFTW+DdUYAH4Kef5
         1CyQ==
X-Gm-Message-State: AB4q+uFyVbouGaksicjNp9Tnw3PP2T4DTMHwgWz+vf1miZFNS0bCiQHv
	4wRmGsy7wqzkRKqxkbku5UNtCuHZjgNxnFiXy296lYaMhU+vk1kMhCXhi8Or4ZGfnnlROo+7/HV
	Z3yI9i/VvlDPEA6kHjwgwBHmc1tCjiCc/mTurBHDFzid3WaNOfD3nBDH4cy2dIZ4unT3m5gTE3l
	nL3qSpaXZRWt8HTMyBmUW5PHBgyLW5c2U=
X-Received: from pjbnc14.prod.google.com ([2002:a17:90b:37ce:b0:3b4:33e:4471])
 (user=tavip job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:164f:b0:3b5:4f49:b828
 with SMTP id 98e67ed59e1d1-3b5e06fccb6mr9605584a91.67.1796674133777; Mon, 07
 Dec 2026 12:08:53 -0800 (PST)
Date: Mon,  7 Dec 2026 20:08:42 +0000
In-Reply-To: <cover.1796673102.git.tavip@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1796673102.git.tavip@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <27e1ce48dfbdf09cb07d47546ca697f15de2098d.1796673102.git.tavip@google.com>
Subject: [PATCH net v2 6/8] tls: handle skb_copy_bits() errors in tls_strp
From: Octavian Purdila <tavip@google.com>
To: netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Cc: Mina Almasry <almasrymina@google.com>, Stanislav Fomichev <sdf@fomichev.me>, 
	Kaiyuan Zhang <kaiyuanz@google.com>, David Ahern <dsahern@kernel.org>, 
	Ido Schimmel <idosch@nvidia.com>, John Fastabend <john.fastabend@gmail.com>, 
	Jakub Sitnicki <jakub@cloudflare.com>, Jiayuan Chen <jiayuan.chen@linux.dev>, 
	Sabrina Dubroca <sd@queasysnail.net>, Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
	Jesper Dangaard Brouer <hawk@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Edward Cree <ecree.xilinx@gmail.com>, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

tls_strp_skb_copy() and tls_strp_copyin_frag() wrap skb_copy_bits() in
WARN_ON_ONCE() and ignore its return value. When skb_copy_bits() fails
(for instance with -EFAULT on unreadable net_iov fragments in the
receive queue), tls_strp triggers kernel warnings and advances skb->len,
skb->data_len, and fragment sizes over uninitialized pages allocated by
alloc_page() or alloc_skb_with_frags().

Handle skb_copy_bits() failures generically across tls_strp:

- Return ERR_PTR(err) from tls_strp_skb_copy(), tls_strp_msg_make_copy(),
  and tls_strp_msg_detach() so callers distinguish permanent copy errors
  such as -EFAULT from -ENOMEM instead of misreporting them or
  scheduling tls_strp_wq retries, and clear skb->unreadable on the
  freshly allocated readable copy in tls_strp_skb_copy() after
  skb_copy_header().
- Abort the strparser and return the error in tls_strp_copyin_frag()
  (before advancing skb/frag lengths) and in tls_strp_copyin_skb() for
  non-ENOMEM failures, and propagate tls_strp_read_copyin() errors from
  tls_strp_read_copy().

Together with the existing skb_copy_bits() check in tls_rx_msg_size()
and the skb_to_sgvec() check in tls_decrypt_sg(), this handles
unreadable skbs cleanly without adding explicit readability checks in
TLS.

This issue was found by code inspection while developing per-socket
devmem RX.

Fixes: 65249feb6b3d ("net: add support for skbs with unreadable frags")
Signed-off-by: Octavian Purdila <tavip@google.com>
---
 net/tls/tls_strp.c | 64 +++++++++++++++++++++++++++++-----------------
 net/tls/tls_sw.c   |  9 ++++---
 2 files changed, 46 insertions(+), 27 deletions(-)

diff --git a/net/tls/tls_strp.c b/net/tls/tls_strp.c
index 53d3256d0114a..090756950676b 100644
--- a/net/tls/tls_strp.c
+++ b/net/tls/tls_strp.c
@@ -48,20 +48,25 @@ tls_strp_skb_copy(struct tls_strparser *strp, struct sk_buff *in_skb,
 	skb = alloc_skb_with_frags(0, len, TLS_PAGE_ORDER,
 				   &err, strp->sk->sk_allocation);
 	if (!skb)
-		return NULL;
+		return ERR_PTR(-ENOMEM);
 
 	for (i = 0; i < skb_shinfo(skb)->nr_frags; i++) {
 		skb_frag_t *frag = &skb_shinfo(skb)->frags[i];
 
-		WARN_ON_ONCE(skb_copy_bits(in_skb, offset,
-					   skb_frag_address(frag),
-					   skb_frag_size(frag)));
+		err = skb_copy_bits(in_skb, offset,
+				    skb_frag_address(frag),
+				    skb_frag_size(frag));
+		if (unlikely(err)) {
+			kfree_skb(skb);
+			return ERR_PTR(err);
+		}
 		offset += skb_frag_size(frag);
 	}
 
 	skb->len = len;
 	skb->data_len = len;
 	skb_copy_header(skb, in_skb);
+	skb->unreadable = 0;
 	return skb;
 }
 
@@ -73,8 +78,8 @@ static struct sk_buff *tls_strp_msg_make_copy(struct tls_strparser *strp)
 
 	skb = tls_strp_skb_copy(strp, strp->anchor, strp->stm.offset,
 				strp->stm.full_len);
-	if (!skb)
-		return NULL;
+	if (IS_ERR(skb))
+		return skb;
 
 	rxm = strp_msg(skb);
 	rxm->offset = 0;
@@ -104,7 +109,7 @@ struct sk_buff *tls_strp_msg_detach(struct tls_sw_context_rx *ctx)
 		 */
 		skb = alloc_skb(0, strp->sk->sk_allocation);
 		if (!skb)
-			return NULL;
+			return ERR_PTR(-ENOMEM);
 
 		swap(strp->anchor, skb);
 		return skb;
@@ -126,8 +131,8 @@ int tls_strp_msg_cow(struct tls_sw_context_rx *ctx)
 		return 0;
 
 	skb = tls_strp_msg_make_copy(strp);
-	if (!skb)
-		return -ENOMEM;
+	if (IS_ERR(skb))
+		return PTR_ERR(skb);
 
 	tls_strp_anchor_free(strp);
 	strp->anchor = skb;
@@ -214,7 +219,7 @@ static int tls_strp_copyin_frag(struct tls_strparser *strp, struct sk_buff *skb,
 	unsigned int nfrag = skb->len / PAGE_SIZE;
 	size_t len, chunk;
 	skb_frag_t *frag;
-	int sz;
+	int sz, err;
 
 	if (unlikely(nfrag >= skb_shinfo(skb)->nr_frags)) {
 		DEBUG_NET_WARN_ON_ONCE(1);
@@ -228,10 +233,14 @@ static int tls_strp_copyin_frag(struct tls_strparser *strp, struct sk_buff *skb,
 	if (!strp->stm.full_len) {
 		/* Assume one page is more than enough for headers */
 		chunk =	min_t(size_t, len, PAGE_SIZE - skb_frag_size(frag));
-		WARN_ON_ONCE(skb_copy_bits(in_skb, offset,
-					   skb_frag_address(frag) +
-					   skb_frag_size(frag),
-					   chunk));
+		err = skb_copy_bits(in_skb, offset,
+				    skb_frag_address(frag) +
+				    skb_frag_size(frag),
+				    chunk);
+		if (unlikely(err)) {
+			tls_strp_abort_strp(strp, err);
+			return err;
+		}
 
 		skb->len += chunk;
 		skb->data_len += chunk;
@@ -266,10 +275,14 @@ static int tls_strp_copyin_frag(struct tls_strparser *strp, struct sk_buff *skb,
 	while (len && strp->stm.full_len > skb->len) {
 		chunk =	min_t(size_t, len, strp->stm.full_len - skb->len);
 		chunk = min_t(size_t, chunk, PAGE_SIZE - skb_frag_size(frag));
-		WARN_ON_ONCE(skb_copy_bits(in_skb, offset,
-					   skb_frag_address(frag) +
-					   skb_frag_size(frag),
-					   chunk));
+		err = skb_copy_bits(in_skb, offset,
+				    skb_frag_address(frag) +
+				    skb_frag_size(frag),
+				    chunk);
+		if (unlikely(err)) {
+			tls_strp_abort_strp(strp, err);
+			return err;
+		}
 
 		skb->len += chunk;
 		skb->data_len += chunk;
@@ -299,8 +312,13 @@ static int tls_strp_copyin_skb(struct tls_strparser *strp, struct sk_buff *skb,
 	chunk = min(chunk, in_len);
 
 	nskb = tls_strp_skb_copy(strp, in_skb, offset, chunk);
-	if (!nskb)
-		return -ENOMEM;
+	if (IS_ERR(nskb)) {
+		int err = PTR_ERR(nskb);
+
+		if (err != -ENOMEM)
+			tls_strp_abort_strp(strp, err);
+		return err;
+	}
 
 	shinfo = skb_shinfo(skb);
 	if (!shinfo->frag_list) {
@@ -361,7 +379,7 @@ static int tls_strp_copyin(read_descriptor_t *desc, struct sk_buff *in_skb,
 		ret = tls_strp_copyin_frag(strp, skb, in_skb, offset, in_len);
 	if (ret < 0) {
 		desc->error = ret;
-		ret = 0;
+		return 0;
 	}
 
 	if (strp->stm.full_len && strp->stm.full_len == skb->len) {
@@ -425,9 +443,7 @@ static int tls_strp_read_copy(struct tls_strparser *strp, bool qshort)
 	strp->anchor->data_len = 0;
 	strp->anchor->truesize = round_up(need_spc, PAGE_SIZE);
 
-	tls_strp_read_copyin(strp);
-
-	return 0;
+	return tls_strp_read_copyin(strp);
 }
 
 static bool tls_strp_check_queue_ok(struct tls_strparser *strp,
diff --git a/net/tls/tls_sw.c b/net/tls/tls_sw.c
index efff7a02aef2f..4a04d9242ed36 100644
--- a/net/tls/tls_sw.c
+++ b/net/tls/tls_sw.c
@@ -1527,10 +1527,13 @@ tls_decrypt_device(struct sock *sk, struct msghdr *msg,
 	rxm->full_len -= pad;
 
 	if (!darg->zc) {
+		struct sk_buff *skb;
+
 		/* Non-ZC case needs a real skb */
-		darg->skb = tls_strp_msg_detach(ctx);
-		if (!darg->skb)
-			return -ENOMEM;
+		skb = tls_strp_msg_detach(ctx);
+		if (IS_ERR(skb))
+			return PTR_ERR(skb);
+		darg->skb = skb;
 	} else {
 		unsigned int off, len;
 
-- 
2.56.1.987.g2ec0ab4260-goog

