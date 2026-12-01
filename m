Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796107098;
	b=X20pV2qbaQY7LJEs/SuzohAq8CFxt5RL8SCKCWbWxGX6smKENs3qLx5s+pP6avD+v6b2
	 SwJG9MHuQpOGbaq8QyWuDj/ylrCBuqMuZ3dGP60zhhp3Pn4CkM1urmNwijj++VrdD2g1Z
	 /bWoZGt//xqgykNh0DnUPxlcceEvgyq+3I/fGwjUwPf3wnGAxkTcTS75H3jL7eEz11ed+
	 hAYNaZb0hyTo8WE0kXtP335Pv9M0kzq4fhDi87KFfZKHRf5SkpatduVfgdu/ycu5rJZwv
	 bc7fU/wdeE6uOrl+D2Uyr67vm9KtNcXnxeNdSN2g/4C5dx7nNRDNT5dfrgUSnC1VPGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796107098;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IelSdBVt26i82eo+dD9OQgRFWvKpKOFqN1mNaELIkAU=;
	b=aYl+lkyvpZqBIsf8olD6EDGKjpadGQys+r+DOay6ZJ0fZFeUfM7RakY4NwVUnLcOhIhe
	 N/ycP+5bCRZ/uTN/R/puy1WelfQZoDmrLQJZrpa4VJ+opWvf9SSUb3e+h0jAErmwRdhB3
	 I1zoFb2p79d8Gsu+tgEUbvU0rPTw5rwEOIsXRwNqrMQmhotG4uk620Z9TbtmeDaMGcII/
	 PVSaZxnRirN/eQMah0w7J7N/g4AfZlEjnPY/lJjEQ3xXmPMUK/+D/4QMKmA9kSP3iZOHF
	 rFUTGISYAzv5ropWcL+Rxo9FC0f+je3NNdCj7VwzehsH4hmfc/n33RmC69/LRl5JZlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nebusec.ai;
	spf=pass smtp.mailfrom=nebusec.ai;
	dkim=pass header.d=nebusec.ai header.i=@nebusec.ai header.a=rsa-sha256 header.s=google header.b=gaFwnqYO;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C0F5606A32A
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 06:38:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C0F5606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=nebusec.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nebusec.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nebusec.ai header.i=@nebusec.ai header.a=rsa-sha256 header.s=google header.b=gaFwnqYO
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f04244c3d0so88075065ad.3
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 22:38:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nebusec.ai; s=google; t=1796107096; x=1796711896; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IelSdBVt26i82eo+dD9OQgRFWvKpKOFqN1mNaELIkAU=;
        b=gaFwnqYOv5+mlCYMJmNBKJeootSJEjAr7jDvRyfMPCZbwNWcet77WfmAeRaBNNzjjX
         E7JecRZRCOpV5PTtajHU8lGjGB1duhbk3fuZGaa0d7FnJ/33KPIEbnjzPcsqNwVm71Re
         2HMZ3XGkLXMTewnVSFSa2c8iFyrZsv4qZ1Cf3s+dJ4SX6fUQvsat3MIW/SkE4nSKEG36
         12STkQd0R6/PuSXXYVENXwKsfTt0+C4BdJk3iPjAMqSpv3rHI+5wGAO/RcYV+IcEGEZG
         sr9oX01tgvAfsOtLXEleTHrd5ebAOCFxHe0MJTwFJVygvFn/B5l42EgoMuF3lg4snEms
         YOww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796107096; x=1796711896;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IelSdBVt26i82eo+dD9OQgRFWvKpKOFqN1mNaELIkAU=;
        b=DCK/am4ys4SlWkt+rpWXBmvV0Zd9+URH7kmdc6YnLKSy1sV3qm+PRFtLkVe2V6GkoE
         nj+Cu0Q414tXthc+p7w2kqJ0pz1QIX3kL/Mjq5RECjaHhzV3jWUq6i8ZrQhnDQnfDkTX
         H9auN/+FbFD++vjneOr6G5HoZ+JgMh9X9v3HgJGWDHz3PZ3NSnsqWmdX5vDLgtBs/cxP
         OMUKNK+FdKLiAp2HnQ/8f5DHD5AqvtAUweLBN78Qq+DPgZApZsN1N4Mc/+oqxn42dQBJ
         pEnzGYPtpMF3f2Hh1qbwkknZqTKcg+blX1FUyvk8fcZ9tTEALdO+RqKmYDPw5jDwjuWe
         g6oA==
X-Gm-Message-State: APuU4Z/qaXbefvH511QsXe0DEeCt9YVB9lCNTZAVTyhw/eCPra5o6169
	0OTutAcz50RrYMgBchw8ghZULGLB/l6Sdd10szmTsHOJurONJzbNzAcaBqmarV2xu1OPPTU06TJ
	aNloXWTUQ
X-Gm-Gg: AZFdTZfKnNn94jn1Nzy7J8jnyKj+adYRoD3CY5QZkOybpW5qwimvNwTOVtucWpvm3ZL
	W9XeHK+paGyFNvPdPGcHpaWNgVEgfomGYSyfkoV4d2f/EInvZjHJ979Mky1FUFTVzeJIsqSR5Wg
	gW30Sin4WXZ/AFbVhyx6dhEHvRTDb4JUozYqDDnxtMcViSbkNbJs7tI359fQ6euqE1BDPd6rFOY
	FlI2MtSaN73RI7Z3QYJAraRRm9hxmhQrMAlF6DRqkGs3RvzBFfiuxXqGjDXcWBboIpv0aPWLcmt
	NH4m2Lg1RNMk86tc5mQG7KLjRVdPFoBhBC5IB4gsqNRYmmgIFFx9gMQ2JCAyWYWLoVsRr6alhqV
	uxF2RZnCjdJZgp+fNLcTS2rOH+9XDSyc20GC75/LY082L1xMYAzHnPTborj452PD8aqaM0WnECx
	pmb9+xeIfvU+0ECR/5o95Ntru7nDfRSBC9mRch2/xnXCrTSfCnJRZZQGoBH+KOjH7n//IRsS5Rz
	jz+4hT10vmD6uVnMQPHvRg05X05H/1k3XAY1nCpdtTHIzaSm2hPl1/uqL4Sov7Jj+y27a5nNJor
	+ghyggTd5FmaF8eTOePJ1NlUrq9SQa38bBsH64Kyco8DiHC3Aw3RLki//V9BLKlSPbg/7qU1p8h
	/O9Ddsv396CpL48lJU75B
X-Received: by 2002:a17:902:eccf:b0:2e9:77c0:c7ab with SMTP id d9443c01a7336-2f03f1277f8mr374552835ad.29.1796107096339;
        Mon, 30 Nov 2026 22:38:16 -0800 (PST)
Received: from 24c857d0c3be.. ([122.51.212.64])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f08164dacbsm146250455ad.68.2026.11.30.22.38.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:38:15 -0800 (PST)
From: Zihan Xi <zihanx@nebusec.ai>
To: netdev@vger.kernel.org,
	linux-doc@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	rjethwani@purestorage.com,
	zirajs7@gmail.com,
	leitao@debian.org,
	brauner@kernel.org,
	jiayuan.chen@shopee.com,
	runyu.xiao@seu.edu.cn,
	tom@herbertland.com,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	vega@nebusec.ai,
	zihanx@nebusec.ai
Subject: [PATCH net v2 1/2] net: kcm: account retained message memory
Date: Tue,  1 Dec 2026 06:38:00 +0000
Message-ID: <c3949ece3d30e646f24bbd69a8af542a6285ede2.1796043121.git.zihanx@nebusec.ai>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796043121.git.zihanx@nebusec.ai>
References: <cover.1796043121.git.zihanx@nebusec.ai>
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

kcm_sendmsg() charges copied payload bytes, but fragmented messages
also retain page backing and skb metadata. A message made from small
fragments can therefore consume substantially more memory than its
payload charge while staying within sk_sndbuf.

Charge each retained folio and skb to the per-socket write-memory
budget, and release the message charge when it is sent or discarded.
Recheck space after pushing queued messages and preserve pending
message semantics when sk_sndbuf changes. Let splice coalesce with a
full skb fragment array before charging a new skb.

Fixes: ab7ac4eb9832 ("kcm: Kernel Connection Multiplexor module")
Cc: stable@vger.kernel.org
Reported-by: Vega <vega@nebusec.ai>
Link: https://bugtracker.nebusec.ai/f/12034
Signed-off-by: Zihan Xi <zihanx@nebusec.ai>
---
 include/net/kcm.h |   3 +
 net/kcm/kcmsock.c | 494 +++++++++++++++++++++++++++++++++++++++++-----
 2 files changed, 445 insertions(+), 52 deletions(-)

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
index ca789812124e..d97db8adb31d 100644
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
@@ -50,6 +53,129 @@ static inline struct kcm_tx_msg *kcm_tx_msg(struct sk_buff *skb)
 	return (struct kcm_tx_msg *)skb->cb;
 }
 
+static bool kcm_wmem_charge(struct sock *sk, struct kcm_tx_msg *txm,
+			    int charge)
+{
+	if (charge > sk_stream_wspace(sk) ||
+	    txm->wmem_charge > txm->sndbuf ||
+	    charge > txm->sndbuf - txm->wmem_charge ||
+	    !sk_wmem_schedule(sk, charge))
+		return false;
+
+	sk_wmem_queued_add(sk, charge);
+	sk_mem_charge(sk, charge);
+	txm->wmem_charge += charge;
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
+static bool kcm_alloc_frag_skb(struct sock *sk, struct sk_buff *head,
+			       struct sk_buff **skb,
+			       struct sk_buff **frag_prev)
+{
+	struct sk_buff *tskb;
+
+	tskb = alloc_skb(0, sk->sk_allocation);
+	if (!tskb)
+		return false;
+	if (!kcm_wmem_charge(sk, kcm_tx_msg(head), tskb->truesize)) {
+		kfree_skb(tskb);
+		return false;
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
+	return true;
+}
+
+static ssize_t kcm_splice_from_iter(struct sock *sk, struct kcm_tx_msg *txm,
+				    struct sk_buff *skb,
+				    struct iov_iter *iter, size_t maxsize,
+				    size_t *min_space)
+{
+	struct page *page, **pages = &page;
+	unsigned int frag_limit = READ_ONCE(net_hotdata.sysctl_max_skb_frags);
+	bool pin = iov_iter_extract_will_pin(iter);
+	size_t off, charge, part;
+	ssize_t len;
+	int i, err;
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
+		charge = folio_size(page_folio(page));
+	}
+
+	if (txm->wmem_charge > txm->sndbuf ||
+	    charge > txm->sndbuf - txm->wmem_charge) {
+		err = -EMSGSIZE;
+		goto revert;
+	}
+	if (charge > sk_stream_wspace(sk)) {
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
@@ -694,7 +820,7 @@ static int kcm_write_msgs(struct kcm_sock *kcm)
 		}
 
 		/* Successfully sent the whole packet, account for it. */
-		sk->sk_wmem_queued -= txm->sent;
+		kcm_wmem_uncharge_msg(sk, head);
 		total_sent += txm->sent;
 		skb_dequeue(&sk->sk_write_queue);
 		kfree_skb(head);
@@ -750,12 +876,94 @@ static void kcm_push(struct kcm_sock *kcm)
 		kcm_write_msgs(kcm);
 }
 
+/* Wait for space without sleeping forever if sndbuf shrinks below head. */
+static int kcm_wait_memory(struct sock *sk, long *timeo_p,
+			   struct sk_buff *head)
+{
+	int ret, err = 0;
+	long vm_wait = 0;
+	long current_timeo = *timeo_p;
+	DEFINE_WAIT_FUNC(wait, woken_wake_function);
+
+	if (!head || !kcm_tx_msg(head)->wmem_charge)
+		return sk_stream_wait_memory(sk, timeo_p);
+
+	if (sk_stream_memory_free(sk)) {
+		current_timeo = get_random_u32_below(HZ / 5) + 2;
+		vm_wait = current_timeo;
+	}
+
+	add_wait_queue(sk_sleep(sk), &wait);
+	while (1) {
+		sk_set_bit(SOCKWQ_ASYNC_NOSPACE, sk);
+
+		if (READ_ONCE(sk->sk_err) || (sk->sk_shutdown & SEND_SHUTDOWN))
+			goto do_error;
+		if (!*timeo_p)
+			goto do_eagain;
+		if (signal_pending(current))
+			goto do_interrupted;
+		sk_clear_bit(SOCKWQ_ASYNC_NOSPACE, sk);
+		if (sk_stream_memory_free(sk) && !vm_wait)
+			break;
+		if (kcm_tx_msg(head)->wmem_charge >= READ_ONCE(sk->sk_sndbuf)) {
+			err = -EMSGSIZE;
+			break;
+		}
+
+		sk_set_nospace(sk);
+		sk->sk_write_pending++;
+		ret = sk_wait_event(sk, &current_timeo,
+				    READ_ONCE(sk->sk_err) ||
+				    (READ_ONCE(sk->sk_shutdown) & SEND_SHUTDOWN) ||
+				    (sk_stream_memory_free(sk) && !vm_wait) ||
+				    kcm_tx_msg(head)->wmem_charge >=
+					READ_ONCE(sk->sk_sndbuf),
+				    &wait);
+		sk->sk_write_pending--;
+		if (ret < 0 || sock_flag(sk, SOCK_DEAD))
+			goto do_error;
+		if (kcm_tx_msg(head)->wmem_charge >= READ_ONCE(sk->sk_sndbuf)) {
+			err = -EMSGSIZE;
+			break;
+		}
+
+		if (vm_wait) {
+			vm_wait -= current_timeo;
+			current_timeo = *timeo_p;
+			if (current_timeo != MAX_SCHEDULE_TIMEOUT) {
+				current_timeo -= vm_wait;
+				if (current_timeo < 0)
+					current_timeo = 0;
+			}
+			vm_wait = 0;
+		}
+		*timeo_p = current_timeo;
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
@@ -767,38 +975,88 @@ static int kcm_sendmsg(struct socket *sock, struct msghdr *msg, size_t len)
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
+	skb_charge = SKB_TRUESIZE(0);
+	/* Account for the head skb before admitting the message payload. */
+	if (msg_data_left(msg) &&
+	    (msg_data_left(msg) > sndbuf ||
+	     skb_charge > sndbuf - msg_data_left(msg))) {
+		err = -EMSGSIZE;
+		goto out_error;
 	}
 
 	if (msg_data_left(msg)) {
+		while (skb_charge > sk_stream_wspace(sk)) {
+			kcm_push(kcm);
+			if (skb_charge <= sk_stream_wspace(sk))
+				break;
+			sk_set_nospace(sk);
+			err = sk_stream_wait_memory(sk, &timeo);
+			if (err)
+				goto out_error;
+
+			sndbuf = READ_ONCE(sk->sk_sndbuf);
+			if (msg_data_left(msg) > sndbuf ||
+			    skb_charge > sndbuf - msg_data_left(msg)) {
+				err = -EMSGSIZE;
+				goto out_error;
+			}
+		}
+
 		/* New message, alloc head skb */
 		head = alloc_skb(0, sk->sk_allocation);
 		while (!head) {
+			wmem_queued = READ_ONCE(sk->sk_wmem_queued);
 			kcm_push(kcm);
+			if (wmem_queued > READ_ONCE(sk->sk_wmem_queued)) {
+				head = alloc_skb(0, sk->sk_allocation);
+				continue;
+			}
 			err = sk_stream_wait_memory(sk, &timeo);
 			if (err)
 				goto out_error;
+			sndbuf = READ_ONCE(sk->sk_sndbuf);
+			if (msg_data_left(msg) > sndbuf ||
+			    skb_charge > sndbuf - msg_data_left(msg)) {
+				err = -EMSGSIZE;
+				goto out_error;
+			}
 
 			head = alloc_skb(0, sk->sk_allocation);
 		}
 
 		skb = head;
+		kcm_tx_msg(head)->sndbuf = sndbuf;
+		kcm_tx_msg(head)->wmem_charge = 0;
+		if (!kcm_wmem_charge(sk, kcm_tx_msg(head), head->truesize)) {
+			kfree_skb(head);
+			head = NULL;
+			err = -ENOMEM;
+			goto out_error;
+		}
 
 		/* Set ip_summed to CHECKSUM_UNNECESSARY to avoid calling
 		 * csum_and_copy_from_iter from skb_do_copy_data_nocache.
@@ -809,65 +1067,144 @@ static int kcm_sendmsg(struct socket *sock, struct msghdr *msg, size_t len)
 start:
 	while (msg_data_left(msg)) {
 		bool merge = true;
+		bool splice = msg->msg_flags & MSG_SPLICE_PAGES;
 		int i = skb_shinfo(skb)->nr_frags;
-		struct page_frag *pfrag = sk_page_frag(sk);
+		struct page_frag *pfrag = NULL;
+		struct kcm_tx_msg *txm = kcm_tx_msg(head);
+		int space, msg_space;
+		size_t min_space = 1;
+		unsigned int frag_limit = MAX_SKB_FRAGS;
 
-		if (!sk_page_frag_refill(sk, pfrag))
-			goto wait_for_memory;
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
 
-		if (!skb_can_coalesce(skb, i, pfrag->page,
-				      pfrag->offset)) {
-			if (i == MAX_SKB_FRAGS) {
-				struct sk_buff *tskb;
+			if (!sk_page_frag_refill(sk, pfrag))
+				goto wait_for_memory;
 
-				tskb = alloc_skb(0, sk->sk_allocation);
-				if (!tskb)
-					goto wait_for_memory;
+			/* Refill may have moderated sk_sndbuf. */
+			space = sk_stream_wspace(sk);
+			if (space <= 0)
+				goto wait_for_space;
+			if (txm->wmem_charge >= READ_ONCE(sk->sk_sndbuf)) {
+				err = -EMSGSIZE;
+				goto out_error;
+			}
+			msg_space = txm->sndbuf - txm->wmem_charge;
+
+			merge = skb_can_coalesce(skb, i, pfrag->page,
+						 pfrag->offset);
+		}
 
-				if (head == skb)
-					skb_shinfo(head)->frag_list = tskb;
-				else
-					skb->next = tskb;
+		if (!splice && !merge && i == MAX_SKB_FRAGS) {
+			size_t tskb_charge = SKB_TRUESIZE(0);
 
-				frag_prev = skb;
-				skb = tskb;
-				skb->ip_summed = CHECKSUM_UNNECESSARY;
-				continue;
+			if (kcm_tx_msg(head)->wmem_charge >
+			    kcm_tx_msg(head)->sndbuf ||
+			    tskb_charge > kcm_tx_msg(head)->sndbuf -
+				   kcm_tx_msg(head)->wmem_charge) {
+				err = -EMSGSIZE;
+				goto out_error;
+			}
+			if (tskb_charge > sk_stream_wspace(sk)) {
+				min_space = tskb_charge;
+				goto wait_for_space;
 			}
-			merge = false;
-		}
 
-		if (msg->msg_flags & MSG_SPLICE_PAGES) {
-			copy = msg_data_left(msg);
-			if (!sk_wmem_schedule(sk, copy))
+			if (!kcm_alloc_frag_skb(sk, head, &skb, &frag_prev))
 				goto wait_for_memory;
+			continue;
+		}
 
-			err = skb_splice_from_iter(skb, &msg->msg_iter, copy);
-			if (err < 0) {
-				if (err == -EMSGSIZE)
+		if (splice) {
+			size_t budget = min_t(size_t, space, msg_space);
+
+			copy = min(msg_data_left(msg), budget);
+			err = kcm_splice_from_iter(sk, txm, skb,
+						   &msg->msg_iter, copy,
+						   &min_space);
+			if (err == -E2BIG) {
+				size_t tskb_charge = SKB_TRUESIZE(0);
+
+				if (txm->wmem_charge > txm->sndbuf ||
+				    tskb_charge > txm->sndbuf - txm->wmem_charge) {
+					err = -EMSGSIZE;
+					goto out_error;
+				}
+				if (tskb_charge > sk_stream_wspace(sk)) {
+					min_space = tskb_charge;
+					goto wait_for_space;
+				}
+				if (!kcm_alloc_frag_skb(sk, head, &skb, &frag_prev))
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
+			size_t budget = min_t(size_t, space, msg_space);
+			size_t padding = 0;
+
+			copy = min_t(size_t, msg_data_left(msg),
 				     pfrag->size - pfrag->offset);
-			if (!sk_wmem_schedule(sk, copy))
+			copy = min_t(size_t, copy, budget);
+			if (!merge) {
+				if (pfrag->size > msg_space) {
+					err = -EMSGSIZE;
+					goto out_error;
+				}
+				if (pfrag->size > space) {
+					min_space = pfrag->size;
+					goto wait_for_space;
+				}
+				copy = min_t(size_t, msg_data_left(msg),
+					     pfrag->size - pfrag->offset);
+				padding = pfrag->size - copy;
+				if (padding &&
+				    !kcm_wmem_charge(sk, txm, padding))
+					goto wait_for_memory;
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
@@ -890,9 +1227,48 @@ static int kcm_sendmsg(struct socket *sock, struct msghdr *msg, size_t len)
 
 		continue;
 
+wait_for_space:
+		kcm_push(kcm);
+		space = sk_stream_wspace(sk);
+		if (space > 0 && (size_t)space >= min_space)
+			goto start;
+		if (min_space > kcm_tx_msg(head)->sndbuf -
+			 kcm_tx_msg(head)->wmem_charge) {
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
+		err = kcm_wait_memory(sk, &timeo, head);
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
+		if (head && msg_data_left(msg) &&
+		    kcm_tx_msg(head)->wmem_charge >= READ_ONCE(sk->sk_sndbuf)) {
+			err = -EMSGSIZE;
+			goto out_error;
+		}
+		err = kcm_wait_memory(sk, &timeo, head);
 		if (err)
 			goto out_error;
 	}
@@ -939,10 +1315,10 @@ static int kcm_sendmsg(struct socket *sock, struct msghdr *msg, size_t len)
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
@@ -950,6 +1326,7 @@ static int kcm_sendmsg(struct socket *sock, struct msghdr *msg, size_t len)
 			skb_shinfo(head)->frag_list = NULL;
 		else
 			frag_prev->next = NULL;
+		kcm_wmem_uncharge(sk, kcm_tx_msg(head), skb->truesize);
 		kfree_skb(skb);
 		/* Update skb as it may be saved in partial_message via goto */
 		skb = frag_prev;
@@ -961,9 +1338,14 @@ static int kcm_sendmsg(struct socket *sock, struct msghdr *msg, size_t len)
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
@@ -1696,6 +2078,7 @@ static int kcm_release(struct socket *sock)
 	struct kcm_sock *kcm;
 	struct kcm_mux *mux;
 	struct kcm_psock *psock;
+	struct sk_buff *skb;
 
 	if (!sk)
 		return 0;
@@ -1705,13 +2088,20 @@ static int kcm_release(struct socket *sock)
 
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

