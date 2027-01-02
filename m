Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798896773;
	b=qs4pyeblqEXr5DqX9tous0JpPncV9BY0fvEdvcldM6gwaIyXpE1OkZnWNdpjgyCw2AE2
	 bbv0pL+HDWNDWaJ1YRLqx1zOBKqjlkEXVQwn3t3hJCjNU+TVm8j1+xJuBrRKdHk9Pgi5f
	 KRxOVkK9MrPPn0zFsl0o/O4I/NVHqiNU+NWHjaOOu7LE46K1LTjPA5t+CDUXnBn6FfLFZ
	 SHX2z3v6oKgGaU7zMa7tk/CFV6dpONyxuCC50AqCaVv+tSEbf1WiR62spZZ38iqcLjxBn
	 oi+t3L0nbOsFav43Uw8318IaxGZLJsAcr81wQzQXCzMBxGwVWXXxyM8BX6PDQN757Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798896773;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=07yNrdEF3KP6B0CywxtgQOfCivToAJSrDcAqDuaqjeE=;
	b=HBXHoZZjYvAZpn2apvPscQdmDY3wvAg6rkWj+CRXKapghlwoBn3I9nIRRSAcdW8uwECY
	 XR0zucEbiSbotWUxNfneq4GIUQ/6oY9gWBudTxJhRmrsh0ViefpMMHaxS3MdNC1vJmOiq
	 k7cwDByj3yH2iQYdVN+DKlvD2ne1yru6UtdRFvGkzcql57VHa4pElZWmc9JNftsT73ezg
	 2k90ifsbcuK7ySTi0z3aMJuDI2N8qgLPE9/+/DRO6F0yT5nyGXrAdKkBkbVSq6nnXr00g
	 irXBrKtbTByvo6Z1HDV1VvdKNj9TEDa/qmbj+1gyUPvqwynUfymQPyjgoHfuAbqSnTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zq3HVBAd;
	arc=none smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A533D606A683
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 13:32:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A533D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zq3HVBAd
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b903d98bf6so90787457b3.0
        for <netdev@vger.kernel.org>; Sat, 02 Jan 2027 05:32:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798896772; x=1799501572; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=07yNrdEF3KP6B0CywxtgQOfCivToAJSrDcAqDuaqjeE=;
        b=Zq3HVBAdHQTsEoGwdbqS8t0yj3evtl/pa/f1BK1T2GcEW8mEV4PUKIn6DAM7MxoIPK
         gKxLQn+Z3c4QHC0DJ7jtf3uFLqtMg22VVKUHKZCbvtCzxWzgEhhf2zD6mZ+WvAKIY7u7
         yXeoL/lMzUrYErHmW74zOXepxze1sJ+XSaX7hX6W4x87MkfbaJqSTqAK4QnljX5Hx6zM
         8MpsCWYilLfLs+uPBlrpBWhKUHxtpkgwhiPxNfBpkF04TKDlzxcCMVQgtJi4hYampoDk
         uU77aEegtyyn9I+vDVZdXKza9N3UBO60aJcrA/KwS5uFPeucB7w3al5hJljQ5xwxfo8J
         WlLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798896772; x=1799501572;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=07yNrdEF3KP6B0CywxtgQOfCivToAJSrDcAqDuaqjeE=;
        b=ch9d09t7MBlmdIc7lV7nmd/TD8iCCDGiuxaVwQUS+yamoeYe+IzMJ0KHc30oelA+xC
         NcC6TlcRZipxwWzq9WFdDloV2AVoE2ElWJrbBE4TlzxTGYInV3/ApW4lotzUpqeon5Wl
         5ymLqzYEVCJ0YivqWhhtY6dLT4Zwnw78fOu0iaMHmapKoXMAmlDuTbUqRpi9Yvo3flIK
         eAs1YTEqYmc1Ulxey41MotX2BTtvmgYDCa0w0xnN0M63uNkQUyf+/grKNVKYkPvXXNi/
         fPJXLxq1V1LaxglSCzJY9vCUKPUYFIvfmbYiX8qo6qX5YPKQWcZozCt3b7/4cghLPSUs
         glnA==
X-Forwarded-Encrypted: i=1; AL+hErGZQR7LgXYoUuc25Re7yIm46Cn1NpkHbwS/zKKJmjj4HmnTJ5r6AzcZzb1gqOfRQ5HeoU8NkkY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHd7yA9f2fq0N+TZe4boEVS03Por/Qi5b9SuzGiu0sebW8SfRp/
	3ALLBeZ4+ORtCfT7979MjwWs/mXu9h5sra69FLQ0QHGsrihcURx05vRJ
X-Gm-Gg: AZFdTZd34pJWA/7BZLT04UvHKGbj1F7xbHc6LTh5QB8ujtkRWPwZoz26P2+Y2yovC6X
	QjQI3O2zOfJWly0B8bEWAptIXK2oKMeNY8482YX3Ulc+IFvvm8Fke8bDUSKauY+GUY4pbQrsbdC
	l//+/m6c5ztk50zxl2ywQmpKWBNVnN1GR/YvM1c93paGv9Xeqs7Cq/LAq1/+EI55Tq0jo8+aKRE
	/1UK28kcWzKca9ESpjuLeNEvoRk3cRhIH8Eui1inm7Y8rJMsG01JIpOeCs17cBbkJqQUrysCaRX
	lvL6YDJ8dQSrNJGaHcndykHBiA0TguTlUfNHoeiRcQZ5pZ3vo1Wah1NmD+HPqQvND0fvq4f6Cpl
	+keVcjBY/3DJbWrGKQmBQct2p+ymA95Yo+fgEHdBLQJgZ8/qGNjDkEWbXCNLcUdo/LnWlao6RTE
	jVixZDD8arLKRLkkia98Bb5j6/OSE6XIFCXpZUoIOtnyIs7hMW2SmcPwYZErFPqYUoOqHKZvHB7
	9aHpL4kIxepV5dYgQEE7Uu53z++DSTV/n3RjTkMxR5BU5XCTZ3gDDZaHJoXBavFTnBzSBMa30OQ
	VagCPu2yyKgSz+pqCE+xFACCsyrHfY1C4roGSO2WgQhO6yBNWw1BayYeret7nk0CMnOehezaeXR
	THOuN1nOGj6UM
X-Received: by 2002:a05:690c:f91:b0:8b8:e38e:2ce1 with SMTP id 00721157ae682-8b919202926mr92656347b3.29.1798896771551;
        Sat, 02 Jan 2027 05:32:51 -0800 (PST)
Received: from VPN-156-211.vpn.usf.edu ([131.247.244.156])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b950888190sm100416887b3.10.2027.01.02.05.32.47
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 02 Jan 2027 05:32:50 -0800 (PST)
From: Juan Agustin Niccolini <juanagusnicco@gmail.com>
To: edumazet@kernel.org,
	ncardwell@google.com,
	davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: kuniyu@google.com,
	willemb@google.com,
	horms@kernel.org,
	netdev@vger.kernel.org,
	Juan Agustin Niccolini <juanagusnicco@gmail.com>
Subject: [PATCH net] tcp: don't change the frags of a cloned skb in the write queue
Date: Sat,  2 Jan 2027 08:32:43 -0500
Message-ID: <20270102133243.47725-1-juanagusnicco@gmail.com>
X-Mailer: git-send-email 2.53.0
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

TCP assumes that an skb in the write queue has no clone, so it splits,
trims and appends to it in place. This misses one case: when a transmit
fails, the skb stays in the write queue, and a clone made on the way
down can still be alive, for example in the error queue of the socket or
on another device.

The clone shares skb_shared_info, so its frags change but its len
doesn't. When tso_fragment() splits the skb, the frags it moves to
another skb can be freed while the clone is still being read, which is a
use-after-free:

  BUG: KASAN: use-after-free in _copy_to_iter+0x3bd/0x14f0
  Read of size 1804 at addr ff110000108e90c4 by task repro/276

tcp_mtu_probe() trims frags in the same way, so the clone loses data
that its len still covers.

Appending has the opposite problem: the clone gets frags that its
data_len doesn't cover. They can be page cache pages from splice(), and
code that handles the clone can write to them. Since v6.15, it can also
write past the end of the skb head.

An unprivileged user can trigger the use-after-free without a user
namespace, and the writes from one.

Fix this by uncloning the skb before splitting it or appending to it, as
tcp_fragment() does. tcp_mtu_probe() skips the probe if it would trim
such an skb.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Juan Agustin Niccolini <juanagusnicco@gmail.com>
---
I tested it in VMs on net a3aa9c4fb370. Without the patch, the
use-after-free, both writes and the trim by tcp_mtu_probe() reproduce.
With it, none of them do.

I tried to move the clone check in tcp_sendmsg_locked() out of the fast
path, by setting eor on the skb when its transmit fails. But eor stays
set after the clone is gone, and a connection with a low
TCP_NOTSENT_LOWAT took 12 s to send again after a 14 s outage. Uncloning
the skb at that point instead can fail, and then it would still need eor
or the check in the fast path.

There is a sibling bug in MPTCP. The consequences of that one are not
as bad and I have a separate patch for it. 

It cherry-picks cleanly to 6.6 and later. 6.1 conflicts in
tso_fragment() and needs the same unclone in tcp_build_frag(), which
also appends to the skb. I have a tested backport for it.

I found the bug during an LLM-based audit.

 net/ipv4/tcp.c        |  4 ++++
 net/ipv4/tcp_output.c | 14 +++++++++++---
 2 files changed, 15 insertions(+), 3 deletions(-)

diff --git a/net/ipv4/tcp.c b/net/ipv4/tcp.c
index f98c106..25f67e3 100644
--- a/net/ipv4/tcp.c
+++ b/net/ipv4/tcp.c
@@ -1288,6 +1288,10 @@ new_segment:
 				TCP_SKB_CB(skb)->sacked |= TCPCB_REPAIRED;
 		}
 
+		/* skb can have a clone if a previous transmit failed. */
+		if (skb_unclone_keeptruesize(skb, sk->sk_allocation))
+			goto wait_for_space;
+
 		/* Try to append data to the end of skb. */
 		if (copy > msg_data_left(msg))
 			copy = msg_data_left(msg);
diff --git a/net/ipv4/tcp_output.c b/net/ipv4/tcp_output.c
index 770b1f2..585c20f 100644
--- a/net/ipv4/tcp_output.c
+++ b/net/ipv4/tcp_output.c
@@ -2476,7 +2476,8 @@ static bool tcp_snd_wnd_test(const struct tcp_sock *tp,
  * tcp_fragment() except that it may make several kinds of assumptions
  * in order to speed up the splitting operation.  In particular, we
  * know that all the data is in scatter-gather pages, and that the
- * packet has never been sent out before (and thus is not cloned).
+ * packet has never been sent out before.  It can still have a clone
+ * if a previous transmit failed.
  */
 static int tso_fragment(struct sock *sk, struct sk_buff *skb, unsigned int len,
 			unsigned int mss_now, gfp_t gfp)
@@ -2488,6 +2489,9 @@ static int tso_fragment(struct sock *sk, struct sk_buff *skb, unsigned int len,
 	/* All of a TSO frame must be composed of paged data.  */
 	DEBUG_NET_WARN_ON_ONCE(skb->len != skb->data_len);
 
+	if (skb_unclone_keeptruesize(skb, gfp))
+		return -ENOMEM;
+
 	buff = tcp_stream_alloc_skb(sk, gfp, true);
 	if (unlikely(!buff))
 		return -ENOMEM;
@@ -2675,8 +2679,12 @@ static bool tcp_can_coalesce_send_queue_head(struct sock *sk, int len)
 
 	skb = tcp_send_head(sk);
 	tcp_for_write_queue_from_safe(skb, next, sk) {
-		if (len <= skb->len)
-			break;
+		if (len <= skb->len) {
+			/* tcp_mtu_probe() may trim this skb in place,
+			 * so it must not have a clone.
+			 */
+			return !skb_cloned(skb);
+		}
 
 		if (tcp_has_tx_tstamp(skb) || !tcp_skb_can_collapse(skb, next) ||
 		    skb_zcopy(skb) != skb_zcopy(next))
-- 
2.53.0

