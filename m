Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798814638;
	b=pb5XFjUSXCo16rH4vz8QagJkow/tY5bJxlcTEmVtIHG1KsURqFYK0NdnszWtA9jzJhG3
	 uaVBvhTbyO8a24Dh3IUNl1c17nygWOhmC9C/l66PHu2eQcXZlSysmGzASGpilVD0OUT3g
	 mldmWNRifuZEsKnKzvR5VTBlCNKzbFqYGEvUfwMPomxhU2G6LKU4jwCxalTGTIyhxkm1E
	 lVF9QG+Rbjaeu1e9KTEYdVtnzUKxVchIwzADOaUK2/yjmzorNXe8IY7JlIYYEJli7OJsL
	 f0ItPDzRnMU7YcDu9fbLj74W41qUzIFBjX0ZnzWYW58rC1I7GQzLsQVPzV5Qc4JpCew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798814638;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dP+ZmpFqA8o4ofgOGJ9kOW6YSEC/Pj8gEk7MXAs4qjQ=;
	b=gEWnzzdF729MaG4Y4MherYGQeka+WyEbJob+TXv55aMqgK59kKGBI4NuqaYrw1Nv7j+Y
	 0aBKetj/KlCFJuN7UyCMsn77XkjdP/iO3IDOLQjZJeiLMYNINUaUQvRWjSgz7VbVefXZl
	 jf9gi5d/QVpsoMrcLEWZ4+aGmMPjgaZFK6zd1sAPKVEq+SmRpSH2A/QmiyA2Xd5HIwE3g
	 sCrrnze9yUdPtN4/14OGR2PkYcX2wHOnxsikGsJ5rii9O+5AR72jNnjJgSHKYpBY3467n
	 MTlkEYv9ggx8QAODzCUVSSyJik5EBSn6exKuWlZVofnQM0GfWAKxpoc/Zxqei/o61fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g0uiochK;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E431606A684
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 14:43:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E431606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g0uiochK
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b9b4c43f12so3938891a91.1
        for <netdev@vger.kernel.org>; Fri, 01 Jan 2027 06:43:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798814638; x=1799419438; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dP+ZmpFqA8o4ofgOGJ9kOW6YSEC/Pj8gEk7MXAs4qjQ=;
        b=g0uiochK+sTxDnfsfrS/4/r5Is/A2bCA7csaR+MPcBkscwDF0GMQ7bEJbWHsL0qUUg
         wMMHoA4BU9ugE7NgYx/ASeP9lvzfZp4pX/4mSZydFbSuIB2U0iz8Q7zAf1YcFKTQXs2N
         54hMgOvmKAzbXnb9KUkT+U54ZMYi7TkdP2rR4edad9tB4Of7X+LOCqhpeiSE/Kq21Mrj
         iuLF9C4G9Cc50lo8lMQe9FL9+3VZy7TpATZPxJRmgosyfJIa2brkvMRpSk0VM+npXz4y
         iXhzP0og2F1H+lT9oh5TcZtVj1+eMfI44hlu9ioAVe8fg8OQ6LQ6GALOGzkymYww3snL
         iQpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798814638; x=1799419438;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dP+ZmpFqA8o4ofgOGJ9kOW6YSEC/Pj8gEk7MXAs4qjQ=;
        b=2Igfg6cGKHKF8v10bfcnnVDoi1WzhXG5uVJyfreywbWExtE/CV3W6SOIAisbFiMqBk
         hi2pr05d7CgA7DplRhrtpqOISAtj1kY1Wt9T/U5Ytt7j3/NeXuTcABaL+y5sPZ8LoB9V
         dYbAKc6eBg4gOvdrY2MT0IL/MbowOqy0JznlvHsB22rvLYxMz1lXDHgHfsEaL5TrghjD
         5N6GgTe/kgmhawFqjE1tf9+hogOuEF1seYVtiLVIakr36K8yfAKbiQR8yGxvIExWnfXX
         xW5moRaWH2Vt1o36mVFL4l2rfbb+eY07tbuaywUjXsHtwcXdwEu4m+DfCkcCgOzjbPyc
         hK8g==
X-Forwarded-Encrypted: i=1; AL+hErHzw3oxDqGdOPrwUR9bgl3GaOkJcrh1TE3N1Qeb2z+jCKFb7mMcO1XwjeJm+EE7XcyLaZup9rA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEIz14ILTFQSaS8XaG322wApNkw5bQj4BeDFJPJRt/raQGUGYCB
	ft2kOkQT2ewtbcnpzcdw5yLRuCycp0bG/KQV2ye52Qy1PmouFe4yiFpM
X-Gm-Gg: AZFdTZey9rL087YlvLbvH/mqIHY/vq5JARGFoH5QGi/CJ4iIuHfo5M1S6sG7Tc+MOdp
	eKxzU3WUKWpVrCy57gBblVWucWahH+o9aWUpt52vQXr4suFcAZtjFQmbuVMNsroXmQbng04RFBo
	i21cvaYGzToSGgYjDoQM0dczrgYTmbsD6vGu45DcKGWeTkCcaMdpkJpHWMsvjk9qdChp+Hm0p3b
	3JE590nU3NZUROMW1+x4Xv5Q554HCkiZ0H7u0LhePLRL1MrUc3jyF5uq9ZM+S26IRNTX0ATnFND
	6vrX7Src8hiDXRvBReV1D02uOF9ovvezggEFJKdHKCWnploRM9YITqf9q6R9/xb4tbIJtEXUuW4
	beZen5urefjXwlXN3DYMgo0E0tALppZCkU6Un7ojc4WJXuvbhqnJGsXIc5uH7rTjYdiom0iOn+l
	flQ+9+ZUEhdsXnPdXjwX9v9rGAckmB/Sz5gEonSvcKrZssE2EP34ihls2gpj95K4RDOOT45m1/f
	QsHP4FzvVhCOzQsoCWVzt71eR5sl3q9ss0rXv/qYB3divp73x1QGBE46drlLztxfsZpRvcyEivi
	O6G720qopdBi45x1gpK6bt0CH8lri0jPOrkjqAcTb/Eltx/2BBpDcvqk5zSFneQCug==
X-Received: by 2002:a17:90b:39a7:b0:3ab:413:49b6 with SMTP id 98e67ed59e1d1-3bbbb7c8e04mr26319124a91.41.1798814637718;
        Fri, 01 Jan 2027 06:43:57 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc6a3879ecsm32331073a91.4.2027.01.01.06.43.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 06:43:57 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Atharva Vartak <atharva.a.vartak@gmail.com>,
	ipsec@lists.linux.dev,
	netdev@vger.kernel.org,
	Minjun Choi <sbfmt06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH ipsec v2] xfrm: hold the netns and the input device during async crypto on output
Date: Fri,  1 Jan 2027 23:43:49 +0900
Message-ID: <20270101144349.202-1-sbfmt06@gmail.com>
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

When the crypto layer completes an output packet asynchronously,
xfrm_output_resume() goes on with the netns of the state and with skb->dev,
the device that the packet came from. Nothing holds them in the meantime
for a packet without a socket, for example a forwarded one.

If the netns exits before the crypto is done, already the release of the
dst uses the freed netns, because the dst_ops of xfrm are part of it. ESP
and AH, IPv4 and IPv6 are all affected:

  BUG: KASAN: slab-use-after-free in percpu_counter_add_batch (lib/percpu_counter.c:98)
  Read of size 8 at addr ff11000012d8f218 by task kworker/0:2/91
  Workqueue: cryptd cryptd_queue_worker
   percpu_counter_add_batch (lib/percpu_counter.c:98)
   dst_release (include/net/dst_ops.h:59 net/core/dst.c:169 net/core/dst.c:166 net/core/dst.c:183 net/core/dst.c:172)
   skb_dst_pop (include/net/dst.h:272 include/net/dst.h:284 net/xfrm/xfrm_output.c:57)
   xfrm_output_resume (net/xfrm/xfrm_output.c:594 net/xfrm/xfrm_output.c:618)
   esp_output_done (net/ipv4/esp4.c:246)
   cryptd_aead_crypt (include/crypto/algapi.h:270 include/crypto/internal/aead.h:85 crypto/cryptd.c:763)
   cryptd_queue_worker (include/crypto/algapi.h:270 crypto/cryptd.c:187)

If only the device is deleted, ip_output() passes the freed net_device to
the POSTROUTING hooks as the input device.

Take references to both before the request is submitted, and put them at
the end of the completion callback. Do this only if the algorithm is
asynchronous, so that nothing changes for synchronous crypto. If the netns
is already going away, drop the packet.

Packets that esp_output_done() passes to xfrm_dev_resume() are not covered.
They can still wait for the device after the callback.

The input side got the same treatment in commit 8045c0df98d4 ("xfrm: Fix
dev use-after-free in xfrm async resumption") and commit c16f74dc1d75
("xfrm: input: hold netns during deferred transport reinjection").

Fixes: d7c7544c3d5f ("netns xfrm: deal with dst entries in netns")
Fixes: 28f8bfd1ac94 ("netfilter: Support iif matches in POSTROUTING")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
v2: only patch 4/5 of the series is left. The bugs that the other four fix were
already posted before mine. Sorry, I had missed that:
 - 1/5 and 2/5: Juan Agustin Niccolini, December 1st [1]
 - 3/5: Jun Yao, November 11th [2]
 - 5/5: Qihang, September 30th [3]
Changes to this patch:
 - In ipcomp_compress(), drop the packet if the netns is going away. v1 sent it
   on uncompressed (Sashiko)
 - Describe which packets are not covered
 - Decode the stack trace, move the note about the AI assistant below the ---
v1: https://lore.kernel.org/netdev/20261229072014.142-5-sbfmt06@gmail.com/

The packets for xfrm_dev_resume() are fixed by Atharva Vartak's series, which
changes the same lines, so one of the two needs a small rebase [4].

Sashiko also asked about the cost of the netns reference. It is an atomic
operation per packet only outside of the initial netns, and only with an
asynchronous algorithm. I did not measure it.

The bug was found, and this fix and changelog were written, with the help of an
AI assistant (Claude). It was tested in QEMU on x86-64. I have no asynchronous
algorithm for IPComp, so I tested that part by forcing the new code path with a
software algorithm.

[1] https://lore.kernel.org/all/20261201032200.37030-1-juanagusnicco@gmail.com/
[2] https://lore.kernel.org/all/20261112111946.375692-1-yaojun8558363@gmail.com/
[3] https://lore.kernel.org/all/20261107111617.21347-1-q.h.hack.winter@gmail.com/
[4] https://lore.kernel.org/all/20261228145737.204161-1-atharva.a.vartak@gmail.com/

 include/net/xfrm.h     | 23 +++++++++++++++++++++++
 net/ipv4/ah4.c         | 25 ++++++++++++++++++++++++-
 net/ipv4/esp4.c        | 34 +++++++++++++++++++++++++++++++++-
 net/ipv6/ah6.c         | 25 ++++++++++++++++++++++++-
 net/ipv6/esp6.c        | 34 +++++++++++++++++++++++++++++++++-
 net/xfrm/xfrm_ipcomp.c | 14 ++++++++++++++
 6 files changed, 151 insertions(+), 4 deletions(-)

diff --git a/include/net/xfrm.h b/include/net/xfrm.h
index 70afdd76c39..b2588da2ae8 100644
--- a/include/net/xfrm.h
+++ b/include/net/xfrm.h
@@ -1845,6 +1845,29 @@ int xfrm_trans_queue(struct sk_buff *skb,
 		     int (*finish)(struct net *, struct sock *,
 				   struct sk_buff *));
 int xfrm_output_resume(struct sock *sk, struct sk_buff *skb, int err);
+
+/* xfrm_output_resume() uses the netns and the device that the packet came from.
+ * Nothing else keeps them while async crypto has the packet: hold them before
+ * the request is submitted, and put them when the completion callback is done
+ * or if the request does not return -EINPROGRESS.
+ */
+static inline bool xfrm_output_crypto_hold(struct net *net,
+					   struct net_device *dev)
+{
+	if (!maybe_get_net(net))
+		return false;
+
+	dev_hold(dev);
+	return true;
+}
+
+static inline void xfrm_output_crypto_put(struct net *net,
+					  struct net_device *dev)
+{
+	dev_put(dev);
+	put_net(net);
+}
+
 int xfrm_output(struct sock *sk, struct sk_buff *skb);
 int xfrm4_tunnel_check_size(struct sk_buff *skb);
 #if IS_ENABLED(CONFIG_IPV6)
diff --git a/net/ipv4/ah4.c b/net/ipv4/ah4.c
index cc696fd3615..c6489ea764f 100644
--- a/net/ipv4/ah4.c
+++ b/net/ipv4/ah4.c
@@ -120,6 +120,8 @@ static void ah_output_done(void *data, int err)
 	struct iphdr *iph;
 	struct sk_buff *skb = data;
 	struct xfrm_state *x = skb_dst(skb)->xfrm;
+	struct net_device *dev = skb->dev;
+	struct net *net = xs_net(x);
 	struct ah_data *ahp = x->data;
 	struct iphdr *top_iph = ip_hdr(skb);
 	struct ip_auth_hdr *ah = ip_auth_hdr(skb);
@@ -144,6 +146,27 @@ static void ah_output_done(void *data, int err)
 
 	kfree(AH_SKB_CB(skb)->tmp);
 	xfrm_output_resume(skb_to_full_sk(skb), skb, err);
+	xfrm_output_crypto_put(net, dev);
+}
+
+static int ah_output_digest(struct xfrm_state *x, struct sk_buff *skb,
+			    struct ahash_request *req)
+{
+	struct net_device *dev = skb->dev;
+	struct net *net = xs_net(x);
+	int err;
+
+	if (!ahash_is_async(crypto_ahash_reqtfm(req)))
+		return crypto_ahash_digest(req);
+
+	if (!xfrm_output_crypto_hold(net, dev))
+		return -ENETDOWN;
+
+	err = crypto_ahash_digest(req);
+	if (err != -EINPROGRESS)
+		xfrm_output_crypto_put(net, dev);
+
+	return err;
 }
 
 static int ah_output(struct xfrm_state *x, struct sk_buff *skb)
@@ -238,7 +261,7 @@ static int ah_output(struct xfrm_state *x, struct sk_buff *skb)
 
 	AH_SKB_CB(skb)->tmp = iph;
 
-	err = crypto_ahash_digest(req);
+	err = ah_output_digest(x, skb, req);
 	if (err) {
 		if (err == -EINPROGRESS)
 			goto out;
diff --git a/net/ipv4/esp4.c b/net/ipv4/esp4.c
index 1bb7c4b24cc..e00b516904a 100644
--- a/net/ipv4/esp4.c
+++ b/net/ipv4/esp4.c
@@ -211,8 +211,10 @@ static void esp_output_done(void *data, int err)
 {
 	struct sk_buff *skb = data;
 	struct xfrm_offload *xo = xfrm_offload(skb);
+	struct net_device *dev = skb->dev;
 	void *tmp;
 	struct xfrm_state *x;
+	struct net *net;
 
 	if (xo && (xo->flags & XFRM_DEV_RESUME)) {
 		struct sec_path *sp = skb_sec_path(skb);
@@ -237,6 +239,8 @@ static void esp_output_done(void *data, int err)
 		secpath_reset(skb);
 		xfrm_dev_resume(skb);
 	} else {
+		net = xs_net(x);
+
 		if (!err &&
 		    x->encap && x->encap->encap_type == TCP_ENCAP_ESPINTCP) {
 			err = esp_output_tail_tcp(x, skb);
@@ -245,6 +249,8 @@ static void esp_output_done(void *data, int err)
 		} else {
 			xfrm_output_resume(skb_to_full_sk(skb), skb, err);
 		}
+
+		xfrm_output_crypto_put(net, dev);
 	}
 }
 
@@ -501,6 +507,32 @@ int esp_output_head(struct xfrm_state *x, struct sk_buff *skb, struct esp_info *
 }
 EXPORT_SYMBOL_GPL(esp_output_head);
 
+static int esp_output_encrypt(struct xfrm_state *x, struct sk_buff *skb,
+			      struct aead_request *req)
+{
+	struct crypto_aead *aead = crypto_aead_reqtfm(req);
+	struct xfrm_offload *xo = xfrm_offload(skb);
+	struct net_device *dev = skb->dev;
+	struct net *net = xs_net(x);
+	int err;
+
+	/* esp_output_done() passes these packets to xfrm_dev_resume() */
+	if (xo && (xo->flags & XFRM_DEV_RESUME))
+		return crypto_aead_encrypt(req);
+
+	if (!crypto_tfm_is_async(crypto_aead_tfm(aead)))
+		return crypto_aead_encrypt(req);
+
+	if (!xfrm_output_crypto_hold(net, dev))
+		return -ENETDOWN;
+
+	err = crypto_aead_encrypt(req);
+	if (err != -EINPROGRESS)
+		xfrm_output_crypto_put(net, dev);
+
+	return err;
+}
+
 int esp_output_tail(struct xfrm_state *x, struct sk_buff *skb, struct esp_info *esp)
 {
 	u8 *iv;
@@ -597,7 +629,7 @@ int esp_output_tail(struct xfrm_state *x, struct sk_buff *skb, struct esp_info *
 	       min(ivlen, 8));
 
 	ESP_SKB_CB(skb)->tmp = tmp;
-	err = crypto_aead_encrypt(req);
+	err = esp_output_encrypt(x, skb, req);
 
 	switch (err) {
 	case -EINPROGRESS:
diff --git a/net/ipv6/ah6.c b/net/ipv6/ah6.c
index 264a4e9456e..d9494b27c61 100644
--- a/net/ipv6/ah6.c
+++ b/net/ipv6/ah6.c
@@ -320,6 +320,8 @@ static void ah6_output_done(void *data, int err)
 	u8 *icv;
 	struct sk_buff *skb = data;
 	struct xfrm_state *x = skb_dst(skb)->xfrm;
+	struct net_device *dev = skb->dev;
+	struct net *net = xs_net(x);
 	struct ah_data *ahp = x->data;
 	struct ipv6hdr *top_iph = ipv6_hdr(skb);
 	struct ip_auth_hdr *ah = ip_auth_hdr(skb);
@@ -345,6 +347,27 @@ static void ah6_output_done(void *data, int err)
 
 	kfree(AH_SKB_CB(skb)->tmp);
 	xfrm_output_resume(skb_to_full_sk(skb), skb, err);
+	xfrm_output_crypto_put(net, dev);
+}
+
+static int ah6_output_digest(struct xfrm_state *x, struct sk_buff *skb,
+			     struct ahash_request *req)
+{
+	struct net_device *dev = skb->dev;
+	struct net *net = xs_net(x);
+	int err;
+
+	if (!ahash_is_async(crypto_ahash_reqtfm(req)))
+		return crypto_ahash_digest(req);
+
+	if (!xfrm_output_crypto_hold(net, dev))
+		return -ENETDOWN;
+
+	err = crypto_ahash_digest(req);
+	if (err != -EINPROGRESS)
+		xfrm_output_crypto_put(net, dev);
+
+	return err;
 }
 
 static int ah6_output(struct xfrm_state *x, struct sk_buff *skb)
@@ -451,7 +474,7 @@ static int ah6_output(struct xfrm_state *x, struct sk_buff *skb)
 
 	AH_SKB_CB(skb)->tmp = iph_base;
 
-	err = crypto_ahash_digest(req);
+	err = ah6_output_digest(x, skb, req);
 	if (err) {
 		if (err == -EINPROGRESS)
 			goto out;
diff --git a/net/ipv6/esp6.c b/net/ipv6/esp6.c
index ced910d44b4..ed896b8d920 100644
--- a/net/ipv6/esp6.c
+++ b/net/ipv6/esp6.c
@@ -246,8 +246,10 @@ static void esp_output_done(void *data, int err)
 {
 	struct sk_buff *skb = data;
 	struct xfrm_offload *xo = xfrm_offload(skb);
+	struct net_device *dev = skb->dev;
 	void *tmp;
 	struct xfrm_state *x;
+	struct net *net;
 
 	if (xo && (xo->flags & XFRM_DEV_RESUME)) {
 		struct sec_path *sp = skb_sec_path(skb);
@@ -274,6 +276,8 @@ static void esp_output_done(void *data, int err)
 		secpath_reset(skb);
 		xfrm_dev_resume(skb);
 	} else {
+		net = xs_net(x);
+
 		if (!err &&
 		    x->encap && x->encap->encap_type == TCP_ENCAP_ESPINTCP) {
 			err = esp_output_tail_tcp(x, skb);
@@ -282,6 +286,8 @@ static void esp_output_done(void *data, int err)
 		} else {
 			xfrm_output_resume(skb_to_full_sk(skb), skb, err);
 		}
+
+		xfrm_output_crypto_put(net, dev);
 	}
 }
 
@@ -533,6 +539,32 @@ int esp6_output_head(struct xfrm_state *x, struct sk_buff *skb, struct esp_info
 }
 EXPORT_SYMBOL_GPL(esp6_output_head);
 
+static int esp_output_encrypt(struct xfrm_state *x, struct sk_buff *skb,
+			      struct aead_request *req)
+{
+	struct crypto_aead *aead = crypto_aead_reqtfm(req);
+	struct xfrm_offload *xo = xfrm_offload(skb);
+	struct net_device *dev = skb->dev;
+	struct net *net = xs_net(x);
+	int err;
+
+	/* esp_output_done() passes these packets to xfrm_dev_resume() */
+	if (xo && (xo->flags & XFRM_DEV_RESUME))
+		return crypto_aead_encrypt(req);
+
+	if (!crypto_tfm_is_async(crypto_aead_tfm(aead)))
+		return crypto_aead_encrypt(req);
+
+	if (!xfrm_output_crypto_hold(net, dev))
+		return -ENETDOWN;
+
+	err = crypto_aead_encrypt(req);
+	if (err != -EINPROGRESS)
+		xfrm_output_crypto_put(net, dev);
+
+	return err;
+}
+
 int esp6_output_tail(struct xfrm_state *x, struct sk_buff *skb, struct esp_info *esp)
 {
 	u8 *iv;
@@ -629,7 +661,7 @@ int esp6_output_tail(struct xfrm_state *x, struct sk_buff *skb, struct esp_info
 	       min(ivlen, 8));
 
 	ESP_SKB_CB(skb)->tmp = tmp;
-	err = crypto_aead_encrypt(req);
+	err = esp_output_encrypt(x, skb, req);
 
 	switch (err) {
 	case -EINPROGRESS:
diff --git a/net/xfrm/xfrm_ipcomp.c b/net/xfrm/xfrm_ipcomp.c
index c2cc88c8c36..71d5636854f 100644
--- a/net/xfrm/xfrm_ipcomp.c
+++ b/net/xfrm/xfrm_ipcomp.c
@@ -264,19 +264,26 @@ static void ipcomp_output_done(void *data, int err)
 {
 	struct ipcomp_req_extra *extra;
 	struct sk_buff *skb = data;
+	struct net_device *dev = skb->dev;
 	struct acomp_req *req;
+	struct net *net;
 
 	req = ipcomp_cb(skb)->req;
 	extra = acomp_request_extra(req);
+	net = xs_net(extra->x);
 
 	xfrm_output_resume(skb_to_full_sk(skb), skb,
 			   ipcomp_output_done2(extra->x, skb, err));
+	xfrm_output_crypto_put(net, dev);
 }
 
 static int ipcomp_compress(struct xfrm_state *x, struct sk_buff *skb)
 {
 	struct ip_comp_hdr *ipch __maybe_unused;
+	struct net_device *dev = skb->dev;
+	struct net *net = xs_net(x);
 	struct acomp_req *req;
+	bool async;
 	int err;
 
 	req = ipcomp_setup_req(x, skb, sizeof(*ipch),
@@ -286,9 +293,16 @@ static int ipcomp_compress(struct xfrm_state *x, struct sk_buff *skb)
 		goto out;
 
 	acomp_request_set_callback(req, 0, ipcomp_output_done, skb);
+
+	async = acomp_is_async(crypto_acomp_reqtfm(req));
+	if (async && !xfrm_output_crypto_hold(net, dev))
+		return ipcomp_post_acomp(skb, -ENETDOWN, 0);
+
 	err = crypto_acomp_compress(req);
 	if (err == -EINPROGRESS)
 		return err;
+	if (async)
+		xfrm_output_crypto_put(net, dev);
 
 out:
 	return ipcomp_output_done2(x, skb, err);
-- 
2.43.0

