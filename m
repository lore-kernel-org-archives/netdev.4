Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798664546;
	b=u17qk+W2fqUfCLLLfTw6KsRR/4GspDUENb8l6Q8U+o0fZa1f+BfRIfPXpXnzwqAcCzp0
	 7XQYsmsbsMx5o2yjAWBq8+v0EvC/JYD+R+3jr1v/QxjdkTB1y6vEBiaStocO+gnh/6wi+
	 Da+zuwsp37d4AdVDCwsVqEFtLFrO2d8yeMMYKht80XdimwtANiZvV1TGimYDIX3oG81HE
	 UWqYOs/ohAmk4TOSnMqp7B/PqSstSsz7MFImguVUUsG/JA7RSlJvfmaPg+zetihrIuAQQ
	 Bjtxo66zk1BBxsUPTI2JdE02XGLinbPJFRBw2c6+HqFWdeyY2rYHTlc8icXJghuwfzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798664546;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ox8qxalAttgh6YKg9eu66109XZ4reoRjdQa0nwaKkiE=;
	b=tcGIoKvG54pZnv9u50YcmGYSGyrpR2fhjnu2Xyyg9ZP7FXcpD8vbtsv3bBsYGs2ZHBb7
	 H16SAttePJjzyKQaXFIt8mP78Ymm9kFFHv2h8Y/ZkNa0yHba09zrdTkfAiyyOQltOHjao
	 Alv+Eo2B+8G/4gE0qT4+P28skOilRfiWcL7uiRGQlh3NdeF3W2kzL0g3tcK64rSGIRhsS
	 uc6euDFOzobKj5TzS+riARIFCh+cLn3mqNubnH4f/ya3Uxs4pK8Fb6hmnCldTOJdcLubb
	 Gk1NwGDYl8c3xevMjzE92crQAUP8gB5I0Q6DMW9FNLK2wTukGpvCwe21MHioIts3OTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cWcuwBNq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FB88606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 21:02:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cWcuwBNq
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798664546;
	b=OiUloTjwQ36mCUXL0LygtBRLHpae4rtYlZ8jmhnSk3zdevAzoVOPh7VX7QNKmFxa1BsK
	 o1tSkudi6mKUTEJ+6ADK74TskyFxA5VKcwhmXyWvkJtAZE3KV1p/wFnzL0SYw4WzJSa/p
	 QTPhP+KHl3kc4e2X2OJs0GnzOGwvnkGGj8UhaIoQk5lFZ46a0/Q8xbmD/1FHUYe+gXZrE
	 dxINlNtkofmMTobW4ZEqjNOb0085ON9zVs8yEcSR1odaljNneTdS9iQgDUMqt6+Ycv+HU
	 2kO/is1f4wt8GZOniMjwba76dgEzqkzJ9lEmsARbcDMNyZxxS2xcSd2bQPFnMu9VfNg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798664546;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ox8qxalAttgh6YKg9eu66109XZ4reoRjdQa0nwaKkiE=;
	b=Uey0BDCAvFasuhU32va7xeM151hX71x8xzunlL5O34zLRxw+bJMjRwPq3uyz6NfHHPHa
	 LdfVbppkvjGjHlnVGCM1K3fq/NBmC0eKdsqyOUTUxCKMg6atE9rXarkCwzHyHb52sStWD
	 a1Ye+0LzMYUeIWacMZrG301aAT3/pd8kJsbHgvvEYL5QiF9kvvQ39aImQmvf0p0kSCSs2
	 hh9hZd96c5XcDyGsiS1vM1/I5f3886mB6C4N7PHpRsHj3VPsU27C4Kno/ZbiayN9AIoxW
	 O0UJonbZihrjoyd9zCk1AQi23fc1N8GfQqKWB3FjuIz3HzB80CGzpvlWHsTlQdQJRkw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C36441F000DC;
	Wed, 30 Dec 2026 21:02:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798664546;
	bh=ox8qxalAttgh6YKg9eu66109XZ4reoRjdQa0nwaKkiE=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=cWcuwBNqHuz+0p72Dvj7ULony6q02dKK64KcLonnw/RqZ6T73PfS6DszsFWawQFcH
	 3QHaB2jieITY8QB3wHQZuyDb2pe3pVzeR/t3y7iSQ3pU263WEHYX0BusMDTQ/xrj/q
	 zlFSPVQqLmhvYGr99KPR/RGHfAkUU+igOJf78Etp2r5Q037CwSG9Q5lrHADpUdJ9Aw
	 AAHJulrw+0FmgqGdM1qbqLjIvcsCwPk75lIyYe0YO2y7KDhqQsNwzNQIceaPr2YQke
	 H8taP783Hlguf6AqgbSJ8joeYJdEjc7VAcBn3fxRL5mOC4JQTDgOMogJOakcMJng9d
	 WpPbMkPMzIcvg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 53B9358C68;
	Wed, 30 Dec 2026 21:02:25 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Wed, 30 Dec 2026 15:02:25 -0600
Subject: [PATCH net] net: niu: clear tx_buffs[] skb when a TX fragment
 mapping fails
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261230-kbug-l2561-v1-1-0bd7ebc79111@illinois.edu>
X-B4-Tracking: v=1; b=H4sIAGBxNWsC/yWMwQqDMBAFf0Xe2YC7jQr9leKhiauuSloSLQXx3
 5u2xxmYOZAkqiRciwNRXpr0ETJQWcBP9zCK0T4zuOKG+FKZxe2jWbluyFDf2sFZ64ktcvCMMuj
 7N7shyIbuL9PuZvHbd4Pz/ABWNeFrcwAAAA==
X-Change-ID: 20261230-kbug-l2561-1d74fb44c124
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Thomas Fourier <fourier.thomas@gmail.com>, 
 Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, 
 Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798664545; l=1479;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=U8LDI1p4D8K+Iu0mdRCpdx0S17M4IPv1L6ke/fHw3Ms=;
 b=QRpK5tP4RWViMaOLbx6wxxWjn7NGXwLrbK2FI80P7aFikO/48EozrYHQ46x1pjrSPg0ktQbJ/
 /K/PfISs+myCGvdXR5zd/6ru+wrxgwLgLIiW16NT0hE67ULxjmQdFF+
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu
Content-Transfer-Encoding: 7bit

From: Weidong Wang <weidongw@illinois.edu>

niu_start_xmit() records the skb in rp->tx_buffs[rp->prod] before
mapping the fragments. When a fragment mapping fails, the error path
frees the skb but leaves the slot pointing at it, so a later ring
reset or teardown calls release_tx_packet() on it: a use-after-free,
double DMA unmap and double free. Clear the slot on the error path.

Found by a static analysis tool.

Fixes: 561aa0e22b70 ("nui: Fix dma_mapping_error() check")
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
The fix and the changelog were drafted with AI assistance (Claude Code),
then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/net/ethernet/sun/niu.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/net/ethernet/sun/niu.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/sun/niu.c b/drivers/net/ethernet/sun/niu.c
index 4c58733b51d9..c056665c95c5 100644
--- a/drivers/net/ethernet/sun/niu.c
+++ b/drivers/net/ethernet/sun/niu.c
@@ -6754,6 +6754,7 @@ static netdev_tx_t niu_start_xmit(struct sk_buff *skb,
 
 	np->ops->unmap_single(np->device, rp->tx_buffs[rp->prod].mapping,
 			      skb_headlen(skb), DMA_TO_DEVICE);
+	rp->tx_buffs[rp->prod].skb = NULL;
 
 out_drop:
 	rp->tx_errors++;

---
base-commit: 14fad56fae1997855d9dc227ba62e4c2a6b36416
change-id: 20261230-kbug-l2561-1d74fb44c124

Best regards,
--  
Weidong Wang <weidongw@illinois.edu>


