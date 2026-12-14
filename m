Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262845;
	b=GMBqZsR5Yq+FRewl7if57UtMbjesFtu3PKhOJwiunv7AOWQSgGYq9aYMq39at+2Ro4Xq
	 B2QPSpCsQ2I20/7nfm++GPh/xkTK8c71WFB9CyBtSRgRMMLPvU8Qo7LvbumHslkbnDl5Y
	 HdCc/a9SfSpNqIlCvPkEYLSWVjLF09M1bVMP1aogEAIcWHcZhFhvwB5L6ydr+MI7x0tK1
	 Prthb+M1kcIoWQpStkODqN794sSOFv+8uFXkpCSKI+LfLccE0SpRYcEuWyq3lQu/8JJ2r
	 m//J/I8aE6888USATwj8U7ftnM9wvyoDwnUbetstzQAAqw0rA5PDTgttHIPVdhUJlFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ca4pTwOPd+eUvk4wREkHmRchn3J/I32u2Ek1k4VHh1g=;
	b=uic7hgzTrENHWZk9MjqY+7yTRtcr9Y6NgLOnkO304cKYrk+lphkqc5l6BAZn4x/5acrX
	 IqP9L98+GCwmVcPNDtHLkZsu/nCaM9Z/2vhQikn4XfWCU0GjBILFxszvuJjOurjwsyiVs
	 xlrkDDDDZHo3ZtDrEJLGuvjfnohcANf+FyhUKd/xWg9H1WI5QZotRMV8wITFFIltgl7Ou
	 6WZs4NgTdQGymd4Kb5d3GdTXExrwmwe+QM5u8VvdKGzMTnMFW0OzsoKJT49v37bkACGBK
	 TP37nznt4FVLjHFy2Z+vvok/VHoGNwp4/z3d32rATiQMZpCD2cA9reP6nEzFsRnSZGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nebusec.ai;
	spf=pass smtp.mailfrom=nebusec.ai;
	dkim=pass header.d=nebusec.ai header.i=@nebusec.ai header.a=rsa-sha256 header.s=google header.b="ULBx2/xy";
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 380A8606A327
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 15:40:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 380A8606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=nebusec.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nebusec.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nebusec.ai header.i=@nebusec.ai header.a=rsa-sha256 header.s=google header.b=ULBx2/xy
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2efddf749e5so778975ad.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 07:40:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nebusec.ai; s=google; t=1797262844; x=1797867644; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ca4pTwOPd+eUvk4wREkHmRchn3J/I32u2Ek1k4VHh1g=;
        b=ULBx2/xymy7AWu44/9rPll5mLV/2CUM8/RcMlGgYoY8SqBoCsIyFfgw4cKeeUVHS8+
         ilu3JPmWof1AVIFBSaDRbB4T6cQuOMPK8QGZb4SP9bsw3Y1ieAquFTUHQgVQpDZtV4/2
         vS14xXsk4P7i+0crbWhE4LSQSEWasoYCv2iKzz+7a+ztfyrajFhL3vCyrwZXsxuxQtVH
         I7dpxtlRgzcXwUyNBtpXQ5DuuidoPBhpACpa23v8SB4e433Q+0gGrZ9i2mbssezsXPHa
         AdUVmi6MulAxs9uovZTe4HSzW0sZaBeVdtqjwfDriqGmfqWAiBK/nHWlQ5L+WTsPRLu5
         gsTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797262844; x=1797867644;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ca4pTwOPd+eUvk4wREkHmRchn3J/I32u2Ek1k4VHh1g=;
        b=snsVqTLqyeVOSVb24S4xazpfkA57eizSFIyAEHZM1Xw3EgjWcQ5WF7TzgWh4ejJyNG
         IeQQJv+AYP0tk/aI98Ns6Jvp5jVF2TIqv/jXJSXmHN3FMHK+WFJb5m4hFaYPDv2Oj9AX
         TWyQDHhYPWjpOsP86b4DwlQg6U2CAtU+qYEWtIIP1dvvdptg5z4FFpk98u2RQ2dTLZ/R
         I7SOV4iZOrJK/iGyBTIHcJ3ZC5TepLARmN9rqMZc6ojgbvE8cUSjjMHdUTijY8aEH9g0
         /wpEBwNZH3eN1cGgdfoRnjnXZvP0CZ8p4++zE7iHDV0HEB0MrDIt92/8tQCOkUipaZO9
         I0AQ==
X-Gm-Message-State: AB4q+uGgak5DuD0iD281obqZafh857yFSOK4925XF42fNKvnRk3abSR1
	qLN2oue+1BWi1bXAtVhxvO+CE2k80Pba4ckjK4VeVOcdUvVuzz1wDZkN8gY25tEq3SFbgSKlJwy
	b/GcwirBt
X-Gm-Gg: AZFdTZfLO/3r8qK0FoQOCGnuuhY7icdayBFp2nhyjjmsucdFILME5qSLKo7mvcjidHZ
	FHo2SmRJ2suLYA6VnQqtHZuPEJzIvF9e6Y7Vi+Epd+aGBYwbElRz7p7hTUauKMfEzxDL+je+WUY
	r/tiQRWR7XKhIBnCplYB8RcfiYc8CO//aV+YwK9fgXia2xYRfg8/IiuuH53/LN/Qn8fq8uOTCRp
	COdSKVWP585RHr4sFe3awgQLVPeRnrIArSggjWxQGk7kBNrKBQ8gKDFQ4GgLgJa0NshQGMs6sBq
	9NtY747r0odXr6Xg11OtIw1dZlHaVa6I+0vriz1soq3ytqJfZkrgQD1CRXfNNEHnfTFV6+Ly0z4
	zbgMfXL1W7VENOnl00f96sMguuaupDK6ExSqQJ1Tg06pBEETF1o0wFIRykwI2skE6o1Ii/YMi3X
	tZn6RrUBk5EKAgEhbGpVipwQHIrFpVZqm3FTklu55xnHYOoy9QQ+WLJUCFkFyUnI/ss6QVECRy5
	btjPHqF5/rVC1rx6yfdUGaGatNq6T6BnRIoogyIasw1DxNrelkMVKYxAsGyEeU0JUp8jrdTjvZX
	QAxkeGE+4flf7gaFtaUNaV4pfQvgbRd7sN0q2mAykrJlSvcgZriYTjGgfjMH/AbQopsXqYIgzcT
	Si44VnwXzq2cSdnfb+/sT
X-Received: by 2002:a17:902:7689:b0:2f4:f0f8:91a5 with SMTP id d9443c01a7336-2f4faf02b66mr2563315ad.7.1797262844261;
        Mon, 14 Dec 2026 07:40:44 -0800 (PST)
Received: from 24c857d0c3be.. ([122.51.212.64])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b2d614ebsm49280425ad.5.2026.12.14.07.40.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:40:43 -0800 (PST)
From: Zihan Xi <zihanx@nebusec.ai>
To: netdev@vger.kernel.org,
	linux-doc@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	kuniyu@google.com,
	rjethwani@purestorage.com,
	brauner@kernel.org,
	runyu.xiao@seu.edu.cn,
	leitao@debian.org,
	jiayuan.chen@shopee.com,
	zirajs7@gmail.com,
	tom@herbertland.com,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	vega@nebusec.ai,
	zihanx@nebusec.ai
Subject: [PATCH net-next v3 1/2] net: kcm: account retained message memory
Date: Mon, 14 Dec 2026 15:40:08 +0000
Message-ID: <554bbafac5b3828dbff07e512a24fdb52f30a1c4.1796951967.git.zihanx@nebusec.ai>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796951967.git.zihanx@nebusec.ai>
References: <cover.1796951967.git.zihanx@nebusec.ai>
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

Charge retained page backing and skb metadata while constructing KCM
messages, and release the charge on send and error paths.

Use exact skb truesize values for admission and wait for the required
write space instead of comparing an estimate with a signed value. Avoid
charging a folio repeatedly within one message.

Fixes: ab7ac4eb9832 ("kcm: Kernel Connection Multiplexor module")
Reported-by: Vega <vega@nebusec.ai>
Link: https://bugtracker.nebusec.ai/f/12034
Signed-off-by: Zihan Xi <zihanx@nebusec.ai>
---
 include/net/kcm.h |   3 +
 net/kcm/kcmsock.c | 586 +++++++++++++++++++++++++++++++++++++++++-----
 2 files changed, 531 insertions(+), 58 deletions(-)

diff --git a/include/net/kcm.h b/include/net/kcm.h
index d9c35e71ecea..3f34a117426f 100644
--- a/include/net/kcm.h
+++ b/include/net/kcm.h
@@ -49,6 +49,9 @@ struct kcm_tx_msg {
 	unsigned int sent;
 	unsigned int frag_offset;
 	unsigned int msg_flags;
+	unsigned int sndbuf;
+	/* Payload, skb metadata and conservative page backing charge. */
+	int wmem_charge;
 	bool started_tx;
 	struct sk_buff *frag_skb;
 	struct sk_buff *last_skb;
diff --git a/net/kcm/kcmsock.c b/net/kcm/kcmsock.c
index ca789812124e..bbb5fdf4a15d 100644
--- a/net/kcm/kcmsock.c
+++ b/net/kcm/kcmsock.c
@@ -13,10 +13,12 @@
 #include <linux/filter.h>
 #include <linux/in.h>
 #include <linux/kernel.h>
+#include <linux/mm.h>
 #include <linux/module.h>
 #include <linux/net.h>
 #include <linux/netdevice.h>
 #include <linux/poll.h>
+#include <linux/random.h>
 #include <linux/rculist.h>
 #include <linux/skbuff.h>
 #include <linux/socket.h>
@@ -28,6 +30,7 @@
 #include <linux/uio.h>
 
 #include <net/kcm.h>
+#include <net/hotdata.h>
 #include <net/netns/generic.h>
 #include <net/sock.h>
 #include <net/tcp.h>
@@ -50,6 +53,195 @@ static inline struct kcm_tx_msg *kcm_tx_msg(struct sk_buff *skb)
 	return (struct kcm_tx_msg *)skb->cb;
 }
 
+/* Return true when @head already retains a fragment from @folio. */
+static bool kcm_skb_has_folio(const struct sk_buff *head,
+			      const struct folio *folio)
+{
+	const struct sk_buff *skb, *frag;
+	int i;
+
+	for (skb = head; skb; skb = skb->next) {
+		for (i = 0; i < skb_shinfo(skb)->nr_frags; i++)
+			if (page_folio(skb_frag_page(&skb_shinfo(skb)->frags[i])) ==
+			    folio)
+				return true;
+
+		skb_walk_frags(skb, frag)
+			if (kcm_skb_has_folio(frag, folio))
+				return true;
+	}
+
+	return false;
+}
+
+static size_t kcm_page_backing_charge(const struct sk_buff *head,
+				      struct page *page, size_t len)
+{
+	struct folio *folio = page_folio(page);
+
+	if (kcm_skb_has_folio(head, folio))
+		return 0;
+
+	/* A page reference pins the entire folio, regardless of @len. */
+	return folio_size(folio) - len;
+}
+
+static size_t kcm_pfrag_backing_charge(const struct sk_buff *head,
+				       const struct page_frag *pfrag,
+				       size_t len)
+{
+	if (kcm_skb_has_folio(head, page_folio(pfrag->page)) ||
+	    pfrag->offset >= pfrag->size ||
+	    len > pfrag->size - pfrag->offset)
+		return 0;
+
+	/* The retained reference pins the whole page-frag allocation. */
+	return pfrag->size - len;
+}
+
+static bool kcm_wmem_charge(struct sock *sk, struct kcm_tx_msg *txm,
+			    size_t charge)
+{
+	int space = sk_stream_wspace(sk);
+
+	if (txm->wmem_charge < 0 || charge > INT_MAX ||
+	    charge > INT_MAX - txm->wmem_charge ||
+	    space < 0 || charge > (size_t)space ||
+	    txm->wmem_charge > txm->sndbuf ||
+	    charge > txm->sndbuf - txm->wmem_charge ||
+	    !sk_wmem_schedule(sk, (int)charge))
+		return false;
+
+	sk_wmem_queued_add(sk, (int)charge);
+	sk_mem_charge(sk, (int)charge);
+	txm->wmem_charge += (int)charge;
+	return true;
+}
+
+static void kcm_wmem_uncharge(struct sock *sk, struct kcm_tx_msg *txm,
+			      int charge)
+{
+	sk_wmem_queued_add(sk, -charge);
+	sk_mem_uncharge(sk, charge);
+	txm->wmem_charge -= charge;
+}
+
+static void kcm_wmem_uncharge_msg(struct sock *sk, struct sk_buff *head)
+{
+	struct kcm_tx_msg *txm = kcm_tx_msg(head);
+
+	kcm_wmem_uncharge(sk, txm, txm->wmem_charge);
+}
+
+static int kcm_alloc_frag_skb(struct sock *sk, struct sk_buff *head,
+			      struct sk_buff **skb,
+			      struct sk_buff **frag_prev,
+			      size_t *min_space)
+{
+	struct sk_buff *tskb;
+	int space;
+
+	tskb = alloc_skb(0, sk->sk_allocation);
+	if (!tskb)
+		return -ENOMEM;
+	*min_space = tskb->truesize;
+	if (kcm_tx_msg(head)->wmem_charge > kcm_tx_msg(head)->sndbuf ||
+	    *min_space > kcm_tx_msg(head)->sndbuf -
+			   kcm_tx_msg(head)->wmem_charge) {
+		kfree_skb(tskb);
+		return -EMSGSIZE;
+	}
+	space = sk_stream_wspace(sk);
+	if (space < 0 || (size_t)space < *min_space) {
+		kfree_skb(tskb);
+		return -EAGAIN;
+	}
+	if (!kcm_wmem_charge(sk, kcm_tx_msg(head), tskb->truesize)) {
+		kfree_skb(tskb);
+		return -ENOMEM;
+	}
+
+	if (head == *skb)
+		skb_shinfo(head)->frag_list = tskb;
+	else
+		(*skb)->next = tskb;
+
+	*frag_prev = *skb;
+	*skb = tskb;
+	tskb->ip_summed = CHECKSUM_UNNECESSARY;
+
+	return 0;
+}
+
+static ssize_t kcm_splice_from_iter(struct sock *sk, struct sk_buff *head,
+				    struct kcm_tx_msg *txm, struct sk_buff *skb,
+				    struct iov_iter *iter, size_t maxsize,
+				    size_t *min_space)
+{
+	struct page *page, **pages = &page;
+	unsigned int frag_limit = READ_ONCE(net_hotdata.sysctl_max_skb_frags);
+	bool pin = iov_iter_extract_will_pin(iter);
+	size_t off, charge, part;
+	ssize_t len;
+	int i, err, space;
+
+	len = iov_iter_extract_pages(iter, &pages, maxsize, 1, 0, &off);
+	if (len <= 0)
+		return len ?: -EIO;
+
+	if (WARN_ON_ONCE(!sendpage_ok(page))) {
+		err = -EIO;
+		goto revert;
+	}
+
+	part = min_t(size_t, PAGE_SIZE - off, len);
+	i = skb_shinfo(skb)->nr_frags;
+	charge = part;
+	if (!skb_can_coalesce(skb, i, page, off)) {
+		if (i >= frag_limit) {
+			err = -E2BIG;
+			goto revert;
+		}
+		charge = kcm_page_backing_charge(head, page, part);
+		charge += part;
+	}
+
+	if (txm->wmem_charge > txm->sndbuf ||
+	    charge > txm->sndbuf - txm->wmem_charge) {
+		err = -EMSGSIZE;
+		goto revert;
+	}
+	space = sk_stream_wspace(sk);
+	if (space < 0 || charge > (size_t)space) {
+		*min_space = charge;
+		err = -EAGAIN;
+		goto revert;
+	}
+	if (!kcm_wmem_charge(sk, txm, charge)) {
+		err = -ENOMEM;
+		goto revert;
+	}
+
+	err = skb_append_pagefrags(skb, page, off, part, frag_limit);
+	if (err < 0) {
+		kcm_wmem_uncharge(sk, txm, charge);
+		if (err == -EMSGSIZE)
+			err = -E2BIG;
+		goto revert;
+	}
+
+	skb_len_add(skb, part);
+	if (pin)
+		unpin_user_page(page);
+	return part;
+
+revert:
+	if (pin)
+		unpin_user_page(page);
+	iov_iter_revert(iter, len);
+	return err;
+}
+
 static void report_csk_error(struct sock *csk, int err)
 {
 	csk->sk_err = EPIPE;
@@ -694,7 +886,7 @@ static int kcm_write_msgs(struct kcm_sock *kcm)
 		}
 
 		/* Successfully sent the whole packet, account for it. */
-		sk->sk_wmem_queued -= txm->sent;
+		kcm_wmem_uncharge_msg(sk, head);
 		total_sent += txm->sent;
 		skb_dequeue(&sk->sk_write_queue);
 		kfree_skb(head);
@@ -750,12 +942,119 @@ static void kcm_push(struct kcm_sock *kcm)
 		kcm_write_msgs(kcm);
 }
 
+static bool kcm_stream_has_space(struct sock *sk, size_t min_space)
+{
+	int space = sk_stream_wspace(sk);
+
+	return space >= 0 && (size_t)space >= min_space;
+}
+
+/* Wait for space without sleeping forever if sndbuf shrinks below head. */
+static int kcm_wait_memory(struct sock *sk, long *timeo_p,
+			   struct sk_buff *head, size_t min_space,
+			   bool memory_failure)
+{
+	int ret, err = 0;
+	long vm_wait = 0;
+	long current_timeo = *timeo_p;
+	DEFINE_WAIT_FUNC(wait, woken_wake_function);
+	struct kcm_tx_msg *txm = head ? kcm_tx_msg(head) : NULL;
+
+	if (memory_failure) {
+		vm_wait = get_random_u32_below(HZ / 5) + 2;
+		current_timeo = min_t(long, current_timeo, vm_wait);
+	}
+
+	add_wait_queue(sk_sleep(sk), &wait);
+	while (1) {
+		int space = sk_stream_wspace(sk);
+		size_t sndbuf = READ_ONCE(sk->sk_sndbuf);
+
+		sk_set_bit(SOCKWQ_ASYNC_NOSPACE, sk);
+
+		if (READ_ONCE(sk->sk_err)) {
+			err = -sock_error(sk);
+			if (!err)
+				err = -EPIPE;
+			goto out;
+		}
+		if (sk->sk_shutdown & SEND_SHUTDOWN)
+			goto do_error;
+		if (!*timeo_p)
+			goto do_eagain;
+		if (signal_pending(current))
+			goto do_interrupted;
+		sk_clear_bit(SOCKWQ_ASYNC_NOSPACE, sk);
+		if ((!memory_failure || !vm_wait) && space >= 0 &&
+		    (size_t)space >= min_space)
+			break;
+		if (!txm ? min_space > sndbuf :
+		    txm->wmem_charge > sndbuf ||
+		    min_space > sndbuf - txm->wmem_charge) {
+			err = -EMSGSIZE;
+			break;
+		}
+		if (memory_failure && !vm_wait)
+			break;
+
+		sk_set_nospace(sk);
+		sk->sk_write_pending++;
+		{
+			long wait_timeo = current_timeo;
+
+		ret = sk_wait_event(sk, &current_timeo,
+				    READ_ONCE(sk->sk_err) ||
+				    (READ_ONCE(sk->sk_shutdown) & SEND_SHUTDOWN) ||
+				    (!memory_failure &&
+				     kcm_stream_has_space(sk, min_space)),
+				    &wait);
+			if (memory_failure) {
+				long elapsed = wait_timeo - current_timeo;
+
+				vm_wait = 0;
+				if (*timeo_p != MAX_SCHEDULE_TIMEOUT) {
+					*timeo_p -= elapsed;
+					if (*timeo_p < 0)
+						*timeo_p = 0;
+				}
+			} else {
+				*timeo_p = current_timeo;
+			}
+		}
+		sk->sk_write_pending--;
+		if (ret < 0 || sock_flag(sk, SOCK_DEAD))
+			goto do_error;
+		if (!txm ? min_space > READ_ONCE(sk->sk_sndbuf) :
+		    txm->wmem_charge > READ_ONCE(sk->sk_sndbuf) ||
+		    min_space > READ_ONCE(sk->sk_sndbuf) - txm->wmem_charge) {
+			err = -EMSGSIZE;
+			break;
+		}
+	}
+	goto out;
+
+do_error:
+	err = -EPIPE;
+	goto out;
+do_eagain:
+	sk_set_nospace(sk);
+	err = -EAGAIN;
+	goto out;
+do_interrupted:
+	err = sock_intr_errno(*timeo_p);
+out:
+	if (!sock_flag(sk, SOCK_DEAD))
+		remove_wait_queue(sk_sleep(sk), &wait);
+	return err;
+}
+
 static int kcm_sendmsg(struct socket *sock, struct msghdr *msg, size_t len)
 {
 	struct sock *sk = sock->sk;
 	struct kcm_sock *kcm = kcm_sk(sk);
 	struct sk_buff *skb = NULL, *head = NULL, *frag_prev = NULL;
-	size_t copy, copied = 0;
+	size_t copy, copied = 0, sndbuf, skb_charge;
+	int wmem_queued;
 	long timeo = sock_sndtimeo(sk, msg->msg_flags & MSG_DONTWAIT);
 	int eor = (sock->type == SOCK_DGRAM) ?
 		  !(msg->msg_flags & MSG_MORE) : !!(msg->msg_flags & MSG_EOR);
@@ -767,35 +1066,80 @@ static int kcm_sendmsg(struct socket *sock, struct msghdr *msg, size_t len)
 	/* Per tcp_sendmsg this should be in poll */
 	sk_clear_bit(SOCKWQ_ASYNC_NOSPACE, sk);
 
-	if (sk->sk_err)
-		goto out_error;
-
 	if (kcm->seq_skb) {
 		/* Previously opened message */
 		head = kcm->seq_skb;
 		skb = kcm_tx_msg(head)->last_skb;
-		goto start;
+		sndbuf = kcm_tx_msg(head)->sndbuf;
 	}
 
-	/* Call the sk_stream functions to manage the sndbuf mem. */
-	if (!sk_stream_memory_free(sk)) {
-		kcm_push(kcm);
-		sk_set_nospace(sk);
-		err = sk_stream_wait_memory(sk, &timeo);
-		if (err)
+	if (sk->sk_err)
+		goto out_error;
+
+	if (head) {
+		struct kcm_tx_msg *txm = kcm_tx_msg(head);
+
+		/* Do not let a message grow beyond its original sndbuf limit. */
+		if (msg_data_left(msg) &&
+		    (txm->wmem_charge > sndbuf ||
+		     msg_data_left(msg) > sndbuf - txm->wmem_charge)) {
+			err = -EMSGSIZE;
 			goto out_error;
+		}
+		goto start;
+	}
+
+	sndbuf = READ_ONCE(sk->sk_sndbuf);
+	if (msg_data_left(msg) > sndbuf) {
+		err = -EMSGSIZE;
+		goto out_error;
 	}
 
 	if (msg_data_left(msg)) {
-		/* New message, alloc head skb */
-		head = alloc_skb(0, sk->sk_allocation);
-		while (!head) {
-			kcm_push(kcm);
-			err = sk_stream_wait_memory(sk, &timeo);
+		for (;;) {
+			int space;
+
+			head = alloc_skb(0, sk->sk_allocation);
+			if (!head) {
+				err = kcm_wait_memory(sk, &timeo, NULL,
+						      SKB_TRUESIZE(0), true);
+				if (err)
+					goto out_error;
+				continue;
+			}
+
+			sndbuf = READ_ONCE(sk->sk_sndbuf);
+			skb_charge = head->truesize;
+			if (msg_data_left(msg) > sndbuf ||
+			    skb_charge > sndbuf - msg_data_left(msg)) {
+				kfree_skb(head);
+				head = NULL;
+				err = -EMSGSIZE;
+				goto out_error;
+			}
+
+			space = sk_stream_wspace(sk);
+			if (space >= 0 && (size_t)space >= skb_charge)
+				goto charge_head;
+
+			kfree_skb(head);
+			head = NULL;
+			err = kcm_wait_memory(sk, &timeo, NULL, skb_charge, false);
 			if (err)
 				goto out_error;
+			continue;
 
-			head = alloc_skb(0, sk->sk_allocation);
+charge_head:
+			kcm_tx_msg(head)->sndbuf = sndbuf;
+			kcm_tx_msg(head)->wmem_charge = 0;
+			if (kcm_wmem_charge(sk, kcm_tx_msg(head), skb_charge))
+				break;
+
+			kfree_skb(head);
+			head = NULL;
+			err = sk_stream_wait_memory(sk, &timeo);
+			if (err)
+				goto out_error;
 		}
 
 		skb = head;
@@ -809,65 +1153,129 @@ static int kcm_sendmsg(struct socket *sock, struct msghdr *msg, size_t len)
 start:
 	while (msg_data_left(msg)) {
 		bool merge = true;
+		bool splice = msg->msg_flags & MSG_SPLICE_PAGES;
 		int i = skb_shinfo(skb)->nr_frags;
-		struct page_frag *pfrag = sk_page_frag(sk);
-
-		if (!sk_page_frag_refill(sk, pfrag))
-			goto wait_for_memory;
-
-		if (!skb_can_coalesce(skb, i, pfrag->page,
-				      pfrag->offset)) {
-			if (i == MAX_SKB_FRAGS) {
-				struct sk_buff *tskb;
+		struct page_frag *pfrag = NULL;
+		struct kcm_tx_msg *txm = kcm_tx_msg(head);
+		int space, msg_space;
+		size_t min_space = 1;
+		unsigned int frag_limit = MAX_SKB_FRAGS;
 
-				tskb = alloc_skb(0, sk->sk_allocation);
-				if (!tskb)
-					goto wait_for_memory;
+		if (txm->wmem_charge >= txm->sndbuf ||
+		    txm->wmem_charge >= READ_ONCE(sk->sk_sndbuf)) {
+			err = -EMSGSIZE;
+			goto out_error;
+		}
+		space = sk_stream_wspace(sk);
+		if (space <= 0)
+			goto wait_for_space;
+		msg_space = txm->sndbuf - txm->wmem_charge;
+
+		if (splice) {
+			frag_limit = READ_ONCE(net_hotdata.sysctl_max_skb_frags);
+			if (!frag_limit) {
+				err = -EMSGSIZE;
+				goto out_error;
+			}
+		} else {
+			pfrag = sk_page_frag(sk);
 
-				if (head == skb)
-					skb_shinfo(head)->frag_list = tskb;
-				else
-					skb->next = tskb;
+			if (!sk_page_frag_refill(sk, pfrag))
+				goto wait_for_memory;
 
-				frag_prev = skb;
-				skb = tskb;
-				skb->ip_summed = CHECKSUM_UNNECESSARY;
-				continue;
+			/* Refill may have moderated sk_sndbuf. */
+			space = sk_stream_wspace(sk);
+			if (space <= 0)
+				goto wait_for_space;
+			if (txm->wmem_charge >= READ_ONCE(sk->sk_sndbuf)) {
+				err = -EMSGSIZE;
+				goto out_error;
 			}
-			merge = false;
+			msg_space = txm->sndbuf - txm->wmem_charge;
+
+			merge = skb_can_coalesce(skb, i, pfrag->page,
+						 pfrag->offset);
 		}
 
-		if (msg->msg_flags & MSG_SPLICE_PAGES) {
-			copy = msg_data_left(msg);
-			if (!sk_wmem_schedule(sk, copy))
+		if (!splice && !merge && i == MAX_SKB_FRAGS) {
+			err = kcm_alloc_frag_skb(sk, head, &skb, &frag_prev,
+						 &min_space);
+			if (err == -EMSGSIZE)
+				goto out_error;
+			if (err == -EAGAIN)
+				goto wait_for_space;
+			if (err < 0)
 				goto wait_for_memory;
+			continue;
+		}
 
-			err = skb_splice_from_iter(skb, &msg->msg_iter, copy);
-			if (err < 0) {
+		if (splice) {
+			size_t budget = min_t(size_t, space, msg_space);
+
+			copy = min(msg_data_left(msg), budget);
+			err = kcm_splice_from_iter(sk, head, txm, skb,
+						   &msg->msg_iter, copy,
+						   &min_space);
+			if (err == -E2BIG) {
+				err = kcm_alloc_frag_skb(sk, head, &skb, &frag_prev,
+							 &min_space);
 				if (err == -EMSGSIZE)
+					goto out_error;
+				if (err == -EAGAIN)
+					goto wait_for_space;
+				if (err < 0)
 					goto wait_for_memory;
-				goto out_error;
+				continue;
 			}
+			if (err == -EAGAIN)
+				goto wait_for_space;
+			if (err == -ENOMEM)
+				goto wait_for_memory;
+			if (err < 0)
+				goto out_error;
 
 			copy = err;
 			skb_shinfo(skb)->flags |= SKBFL_SHARED_FRAG;
-			sk_wmem_queued_add(sk, copy);
-			sk_mem_charge(sk, copy);
 
 			if (head != skb)
 				head->truesize += copy;
 		} else {
-			copy = min_t(int, msg_data_left(msg),
+			size_t padding = 0;
+
+			copy = min_t(size_t, msg_data_left(msg),
 				     pfrag->size - pfrag->offset);
-			if (!sk_wmem_schedule(sk, copy))
+			if (!merge) {
+				padding = kcm_pfrag_backing_charge(head, pfrag, copy);
+				if (padding > msg_space || copy > msg_space - padding) {
+					err = -EMSGSIZE;
+					goto out_error;
+				}
+				min_space = padding + copy;
+				if (space < 0 || (size_t)space < min_space)
+					goto wait_for_space;
+				if (padding &&
+				    !kcm_wmem_charge(sk, txm, padding))
+					goto wait_for_memory;
+			} else {
+				copy = min_t(size_t, copy, space);
+				copy = min_t(size_t, copy, msg_space);
+			}
+			if (!sk_wmem_schedule(sk, copy)) {
+				if (padding)
+					kcm_wmem_uncharge(sk, txm, padding);
 				goto wait_for_memory;
+			}
 
 			err = skb_copy_to_page_nocache(sk, &msg->msg_iter, skb,
 						       pfrag->page,
 						       pfrag->offset,
 						       copy);
-			if (err)
+			if (err) {
+				if (padding)
+					kcm_wmem_uncharge(sk, txm, padding);
 				goto out_error;
+			}
+			txm->wmem_charge += copy;
 
 			/* Update the skb. */
 			if (merge) {
@@ -890,9 +1298,57 @@ static int kcm_sendmsg(struct socket *sock, struct msghdr *msg, size_t len)
 
 		continue;
 
+wait_for_space:
+		kcm_push(kcm);
+		space = sk_stream_wspace(sk);
+		if (space > 0 && (size_t)space >= min_space)
+			goto start;
+		if (kcm_tx_msg(head)->wmem_charge > kcm_tx_msg(head)->sndbuf ||
+		    min_space > kcm_tx_msg(head)->sndbuf -
+				   kcm_tx_msg(head)->wmem_charge) {
+			err = -EMSGSIZE;
+			goto out_error;
+		}
+		if (kcm_tx_msg(head)->wmem_charge >= READ_ONCE(sk->sk_sndbuf) ||
+		    min_space > READ_ONCE(sk->sk_sndbuf) -
+				   kcm_tx_msg(head)->wmem_charge) {
+			err = -EMSGSIZE;
+			goto out_error;
+		}
+		if (head &&
+		    READ_ONCE(sk->sk_wmem_queued) <=
+				kcm_tx_msg(head)->wmem_charge) {
+			err = -EMSGSIZE;
+			goto out_error;
+		}
+
+		/* The unfinished message cannot make its own space available. */
+		if (head && msg_data_left(msg) &&
+		    kcm_tx_msg(head)->wmem_charge >= READ_ONCE(sk->sk_sndbuf)) {
+			err = -EMSGSIZE;
+			goto out_error;
+		}
+		err = kcm_wait_memory(sk, &timeo, head, min_space, false);
+		if (err)
+			goto out_error;
+		goto start;
+
 wait_for_memory:
+		wmem_queued = READ_ONCE(sk->sk_wmem_queued);
 		kcm_push(kcm);
-		err = sk_stream_wait_memory(sk, &timeo);
+		/* A synchronous push may have already restored write space. */
+		if (wmem_queued > READ_ONCE(sk->sk_wmem_queued))
+			goto start;
+
+		/* sndbuf can shrink while page-frag allocation moderates it. */
+		if (!head ? min_space > READ_ONCE(sk->sk_sndbuf) :
+		    kcm_tx_msg(head)->wmem_charge > READ_ONCE(sk->sk_sndbuf) ||
+		    min_space > READ_ONCE(sk->sk_sndbuf) -
+			   kcm_tx_msg(head)->wmem_charge) {
+			err = -EMSGSIZE;
+			goto out_error;
+		}
+		err = kcm_wait_memory(sk, &timeo, head, min_space, true);
 		if (err)
 			goto out_error;
 	}
@@ -939,10 +1395,10 @@ static int kcm_sendmsg(struct socket *sock, struct msghdr *msg, size_t len)
 out_error:
 	kcm_push(kcm);
 
-	/* When MAX_SKB_FRAGS was reached, a new skb was allocated and
-	 * linked into the frag_list before data copy. If the copy
-	 * subsequently failed, this skb has zero frags. Remove it from
-	 * the frag_list to prevent kcm_write_msgs from later hitting
+	/* When the skb fragment limit was reached, a new skb was allocated
+	 * and linked into the frag_list before copying or splicing data. If
+	 * that operation failed, the skb has zero frags. Remove it from the
+	 * frag_list to prevent kcm_write_msgs from later hitting
 	 * WARN_ON(!skb_shinfo(skb)->nr_frags).
 	 */
 	if (frag_prev && !skb_shinfo(skb)->nr_frags) {
@@ -950,6 +1406,7 @@ static int kcm_sendmsg(struct socket *sock, struct msghdr *msg, size_t len)
 			skb_shinfo(head)->frag_list = NULL;
 		else
 			frag_prev->next = NULL;
+		kcm_wmem_uncharge(sk, kcm_tx_msg(head), skb->truesize);
 		kfree_skb(skb);
 		/* Update skb as it may be saved in partial_message via goto */
 		skb = frag_prev;
@@ -961,9 +1418,14 @@ static int kcm_sendmsg(struct socket *sock, struct msghdr *msg, size_t len)
 		 */
 		if (copied)
 			goto partial_message;
-		if (head != kcm->seq_skb)
+		if (head != kcm->seq_skb) {
+			if (head)
+				kcm_wmem_uncharge_msg(sk, head);
 			kfree_skb(head);
+		}
 	} else {
+		if (head)
+			kcm_wmem_uncharge_msg(sk, head);
 		kfree_skb(head);
 		kcm->seq_skb = NULL;
 	}
@@ -1696,6 +2158,7 @@ static int kcm_release(struct socket *sock)
 	struct kcm_sock *kcm;
 	struct kcm_mux *mux;
 	struct kcm_psock *psock;
+	struct sk_buff *skb;
 
 	if (!sk)
 		return 0;
@@ -1705,13 +2168,20 @@ static int kcm_release(struct socket *sock)
 
 	lock_sock(sk);
 	sock_orphan(sk);
-	kfree_skb(kcm->seq_skb);
+	if (kcm->seq_skb) {
+		kcm_wmem_uncharge_msg(sk, kcm->seq_skb);
+		kfree_skb(kcm->seq_skb);
+		kcm->seq_skb = NULL;
+	}
 
 	/* Purge queue under lock to avoid race condition with tx_work trying
 	 * to act when queue is nonempty. If tx_work runs after this point
 	 * it will just return.
 	 */
-	__skb_queue_purge(&sk->sk_write_queue);
+	while ((skb = __skb_dequeue(&sk->sk_write_queue))) {
+		kcm_wmem_uncharge_msg(sk, skb);
+		kfree_skb(skb);
+	}
 
 	release_sock(sk);
 
-- 
2.43.0

