Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.177.127.194
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798027686;
	b=EGwpdf2oiM+OHeT24XcghrdmA+WiNj+/Mlen9OTwz5U+iOz87kfYjdjRIIGSlfggn8GN
	 r/HvPA9ZJk91vKa7dRdS669NilDxM0zpVWlZH1HkajvXbbEeVi5WPZq77/NZOgjExjfhW
	 k4kepvQeJqc1XgFvMKYxwKAXgvlfU8vk39QTiWcDlKdY08IKFh/vywyGPb/bflFwwwNSx
	 wKeqgAG4GTcct9q6OO2IvS4NAJsVyDL5GW7KOcvCBpZOyRoPuWCOacptO2tKpwfFOi9Ma
	 GK6Ca7yN0IBYJY07dOk0nY5X3dMdY1ugdt8Ys1g2NZW2KGBQCa8+rHaQ0/RHDhEuNmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798027686;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Envelope-From;
	bh=uoO/kHiiHY7ewAEigRer5S0yqBVHKcUPoMB9HMCm0cw=;
	b=IUu8Zp7PTamW8GrG1pf23hicmA1OR4VxmNPLwKgoZ9n6XZNKMyZGegleHqZOV3KxGaKf
	 7CbSTZVDe2a8LqM2+u1uTpdyNNxScLonRb88JtBFyG54VdI2zkgJVKcFjFBCdtFE8sgMT
	 hROLWwWu2Zfeef4EhT2qIFkup5b1FyJcYGuQVuxZ1a6jSOkq7PNgXLFyTt5uAhhuQ59q4
	 XvKX1Z6PRug/KNKJmUj+SMEuFx9bcRav+qvYhjvgAjPmvZNZ0g4Ie0W18Z47o5A1OKVfW
	 FwltUsuNYp4mZNhHqIwIJ5tc7NgrAZkClYOtUWXouSu8L54CjBp89OGinPKjGBK4h8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ilyasm.dev;
	spf=pass smtp.mailfrom=ilyasm.dev;
	dkim=pass header.d=ilyasm.dev header.i=@ilyasm.dev header.a=rsa-sha256 header.s=spacemail header.b=VL6tQUjv;
	arc=none smtp.remote-ip=198.177.127.194
Received: from out-utut-a194.jellyfish.systems (out-utut-a194.jellyfish.systems [198.177.127.194])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC2E7606A31A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 12:08:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC2E7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ilyasm.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ilyasm.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ilyasm.dev header.i=@ilyasm.dev header.a=rsa-sha256 header.s=spacemail header.b=VL6tQUjv
Received: from localhost.localdomain (unknown [178.226.34.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jvW390ZVZz8sWN;
	Wed, 23 Dec 2026 12:07:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ilyasm.dev;
	s=spacemail; t=1798027671;
	bh=uoO/kHiiHY7ewAEigRer5S0yqBVHKcUPoMB9HMCm0cw=;
	h=From:To:Cc:Subject:Date:From;
	b=VL6tQUjvP1qM+JOHOBBLQ1bM7gBxFfg10CeNE58QGdzuUrcv3ARhHKHMDhDBzevOp
	 ryhoDX6zT5OsIJD7ET6B/95C0oH6U7iP+etKDjvmC4+rC00QI8TtfyPgvWFWhgRc1R
	 3BRejeM6JVJtCunL9pskF67TciCFNzU1C41fSM0n7z3XmkWDrdeybulaDJ9QkxKeNj
	 L8PfA+L3UD+xjSdddr5tgECyLOwU1jmTE8X1NJH+rxOe7zURlDR+HiCrEkBkUwMJOv
	 2XELD2FE4ZHp+hZRkXHHVy4j/7UjWVh1ipAfbnLJ04piisDPAwcjc1oeNUdfQzyg16
	 xQDvr3cDJiFcg==
From: Ilyas Mallah <github@ilyasm.dev>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Hyunwoo Kim <imv4bel@gmail.com>,
	Sabrina Dubroca <sd@queasysnail.net>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev
Subject: [PATCH ipsec] esp: don't decrypt in page fragments that another skb still uses
Date: Wed, 23 Dec 2026 13:07:36 +0100
Message-ID: <20261223130705.171452892.public@ilyasm.dev>
X-Mailer: git-send-email 2.46.0.windows.1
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
X-Envelope-From: github@ilyasm.dev

ESP input decrypts an uncloned skb in place, page fragments included.
But skb_cloned() only tells about the head. After pskb_expand_head() on
a clone, or after pskb_copy(), an skb has a head of its own while its
page fragments are still used by the other skb. No flag says so.

That happens on ordinary paths. ESP in UDP calls skb_unclone() before
ESP input, pskb_may_pull() replaces a cloned head when it has to pull
headers out of the fragments, and nft dup copies with pskb_copy(). ESP
input then overwrites the payload of the other skb, which may be on its
way somewhere else.

Never decrypt in page fragments. Up to a page, skb_cow_data() copies the
packet to the linear area. Larger packets first get page fragments of
their own from skb_copy_ubufs(), which needs no high order allocation,
and use skb_cow_data() if that fails. Linear skbs are still decrypted
without a copy. SKBFL_SHARED_FRAG doesn't matter here any more.

The copy can make jumbo frames slower to decrypt. A follow-up can speed
that up with larger blocks.

Discovered by an AI code review agent. Written with Claude Code.

The bug was confirmed on an unmodified kernel in a virtual machine.
Copies made by a tc mirror and by nft dup held the plaintext once the
original had been received. With the fix they stay encrypted, on mainline
and on 6.12. Eight ciphers, synchronous and asynchronous, decrypt packets
of 5 bytes to 60 KB correctly under KASAN.

This is close to what Hyunwoo Kim proposed before that flag was used,
which was to call skb_cow_data() for all of these packets.

Link: https://lore.kernel.org/all/afLDKSvAvMwGh7Fy@v4bel/
Fixes: cac2661c53f3 ("esp4: Avoid skb_cow_data whenever possible")
Fixes: 03e2a30f6a27 ("esp6: Avoid skb_cow_data whenever possible")
Cc: stable@vger.kernel.org
Signed-off-by: Ilyas Mallah <github@ilyasm.dev>
---
 net/ipv4/esp4.c | 11 +++++++++--
 net/ipv6/esp6.c | 11 +++++++++--
 2 files changed, 18 insertions(+), 4 deletions(-)

diff --git a/net/ipv4/esp4.c b/net/ipv4/esp4.c
index 111bea0bd2..4a37c4c3a5 100644
--- a/net/ipv4/esp4.c
+++ b/net/ipv4/esp4.c
@@ -884,8 +884,15 @@ static int esp_input(struct xfrm_state *x, struct sk_buff *skb)
 			nfrags = 1;
 
 			goto skip_cow;
-		} else if (!skb_has_frag_list(skb) &&
-			   !skb_has_shared_frag(skb)) {
+		}
+
+		/* An uncloned skb can still share its page fragments, so never
+		 * decrypt in them. Large packets get single pages, to not
+		 * depend on a high order allocation.
+		 */
+		if (!skb_has_frag_list(skb) &&
+		    skb->len > SKB_WITH_OVERHEAD(PAGE_SIZE) &&
+		    !skb_copy_ubufs(skb, GFP_ATOMIC)) {
 			nfrags = skb_shinfo(skb)->nr_frags;
 			nfrags++;
 
diff --git a/net/ipv6/esp6.c b/net/ipv6/esp6.c
index b287c807b0..bde376fae6 100644
--- a/net/ipv6/esp6.c
+++ b/net/ipv6/esp6.c
@@ -927,8 +927,15 @@ static int esp6_input(struct xfrm_state *x, struct sk_buff *skb)
 			nfrags = 1;
 
 			goto skip_cow;
-		} else if (!skb_has_frag_list(skb) &&
-			   !skb_has_shared_frag(skb)) {
+		}
+
+		/* An uncloned skb can still share its page fragments, so never
+		 * decrypt in them. Large packets get single pages, to not
+		 * depend on a high order allocation.
+		 */
+		if (!skb_has_frag_list(skb) &&
+		    skb->len > SKB_WITH_OVERHEAD(PAGE_SIZE) &&
+		    !skb_copy_ubufs(skb, GFP_ATOMIC)) {
 			nfrags = skb_shinfo(skb)->nr_frags;
 			nfrags++;
 

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.53.0

