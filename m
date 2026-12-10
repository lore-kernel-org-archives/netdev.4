Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796887844;
	b=zeGdtnK/F7TeolK7Xt74rQG8Xtt8F/otdHq0c7ItXfJ3ueX272htUf3qbgTfvq0UUiby
	 WGkgfHDXoibIWD5dnpUo/QXBcFuaFIKOVDVHRse5LHF91hut6g81AyG14sLGvXXMKWbui
	 DCPg78Uvw3B7zz84OBezTnn410ZGfDQyI2Qe3VKdUOKYoFP/zR6vGCaLNeV8AnFtKZgZH
	 Sg5tP33vt5fmxUcUVmAiNtl3Fi0gDV8XN3delPDiOhMDmQTmHiqO9siu95l/JH1zLRyaI
	 9OG9FmvAecw0i9J2Qot6+3OfiJ7lLo5qIbYKrDmmxnhUq0NmB56faDiWP90g7gofLYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887844;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=KkAsD6UmtnVlRudNnMuRGkgJq/GPUqEwbAHql7q+Y00=;
	b=GdY8XpCd+Q5UBAnfW3lCTWL+7AbjlvtXAxZvxtortPBjesMnH7OrZ3PdQPTOrRERYtSq
	 +j3VajcCjDvh7CUfS1k9Uvn0hkro5Yp7lxl5nF6+iV/wnDEpSzxuSe8ZP/oyeEtlz4GAL
	 Zakq0suSL5jsR7e2VJERdQv5+vSJ441Lu9ysnssoGtw4w7ZWdhBSPCvMXeKzw6gtUJMVZ
	 sGEILf2MF74O7jgGdkYGdJBrWdcZIBeDzTHk6pg7L4mGND+Z+wwfA2D5JeW8mfLUpx5Kf
	 kweZiEbORzUBpCB1yQKbLvhgNjB6OUefYdfmmSeCEu6O3QAgqAXb6s6MCerxUvHf4+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MKBUII3e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46070606A335
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 07:30:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MKBUII3e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DEB11F00A04;
	Thu, 10 Dec 2026 07:30:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796887844;
	bh=KkAsD6UmtnVlRudNnMuRGkgJq/GPUqEwbAHql7q+Y00=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MKBUII3e2DZjSG1NzEhJgdWiruXjRjrFJml3j0/synmtpQV3BdrR9mZUfCYbmutNJ
	 6P4F4QmP9XRphvKOtvKnLVjVGxbPBlk9bR7zSVgP5Q0NpdtKKr4+U8zyBMKhOX361S
	 LZ2JQmsO4xS+Ovdm1KT4FahkRUkFfbHkzDTPVoqs7jsX4apl0m0JXuowgNg5j8jxAI
	 sFM/xXarCksCLMzIDEqROukeQ3A/ituN5tSAdVLE4P8Whv5HyZ52OxN4kr8is3M/C5
	 HSyRnWYKsxaFAYoV7iyXjz20OCiRQfhtgeFCKS7w4CswguamKZ2QqVKVYdlPMmRanF
	 Rf2WCnG0kkFeQ==
From: Mika Westerberg <westeri@kernel.org>
To: netdev@vger.kernel.org
Cc: Yehezkel Bernat <YehezkelShB@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Sanath S <Sanath.S@amd.com>,
	Basavaraj.Natikar@amd.com,
	Mika Westerberg <westeri@kernel.org>
Subject: [PATCH v4 3/4] net: thunderbolt: Prevent Tx descriptor leak in tbnet_start_xmit()
Date: Thu, 10 Dec 2026 09:30:28 +0200
Message-ID: <20261210073029.202930-4-westeri@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210073029.202930-1-westeri@kernel.org>
References: <20261210073029.202930-1-westeri@kernel.org>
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

From: "Mika Westerberg (Intel)" <westeri@kernel.org>

Sashiko pointed out that tbnet_start_xmit() may leak one Tx
descriptor on three error paths jumping to err_drop because frame_index
is not yet updated but the Tx descriptor is already used. This will
accumulate over time and in the worst case run out of Tx descriptors
completely.

Fix this by subtracting the correct number on error path.

Fixes: e69b6c02b4c3 ("net: Add support for networking over Thunderbolt cable")
Closes: https://sashiko.dev/#/patchset/20260902082128.1148463-1-mika.westerberg%40linux.intel.com
Cc: stable@vger.kernel.org
Signed-off-by: Mika Westerberg (Intel) <westeri@kernel.org>
---
 drivers/net/thunderbolt/main.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/net/thunderbolt/main.c b/drivers/net/thunderbolt/main.c
index 3cec554c4155..4493cc008ec9 100644
--- a/drivers/net/thunderbolt/main.c
+++ b/drivers/net/thunderbolt/main.c
@@ -1181,13 +1181,13 @@ static netdev_tx_t tbnet_start_xmit(struct sk_buff *skb,
 	struct tbnet_frame *frames[MAX_SKB_FRAGS];
 	u16 frame_id = atomic_read(&net->frame_id);
 	struct thunderbolt_ip_frame_header *hdr;
+	bool unmap = false, index_used = false;
 	unsigned int len = skb_headlen(skb);
 	unsigned int data_len = skb->len;
 	unsigned int nframes, i;
 	unsigned int frag = 0;
 	void *src = skb->data;
 	u32 frame_index = 0;
-	bool unmap = false;
 	void *dest;
 
 	trace_tbnet_tx_skb(skb);
@@ -1241,6 +1241,7 @@ static netdev_tx_t tbnet_start_xmit(struct sk_buff *skb,
 				src = tbnet_kmap_frag(skb, frag++, &len);
 				unmap = true;
 			} else if (unlikely(size_left > 0)) {
+				index_used = true;
 				goto err_drop;
 			}
 		} while (size_left > 0);
@@ -1277,6 +1278,7 @@ static netdev_tx_t tbnet_start_xmit(struct sk_buff *skb,
 			src = tbnet_kmap_frag(skb, frag++, &len);
 			unmap = true;
 		} else if (unlikely(data_len > 0)) {
+			index_used = true;
 			goto err_drop;
 		}
 	}
@@ -1286,8 +1288,10 @@ static netdev_tx_t tbnet_start_xmit(struct sk_buff *skb,
 	if (unmap)
 		kunmap_local(src);
 
-	if (!tbnet_xmit_csum_and_map(net, skb, frames, frame_index + 1))
+	if (!tbnet_xmit_csum_and_map(net, skb, frames, frame_index + 1)) {
+		index_used = true;
 		goto err_drop;
+	}
 
 	for (i = 0; i < frame_index + 1; i++)
 		tb_ring_tx_more(net->tx_ring.ring, &frames[i]->frame);
@@ -1307,6 +1311,9 @@ static netdev_tx_t tbnet_start_xmit(struct sk_buff *skb,
 err_drop:
 	/* We can re-use the buffers */
 	net->tx_ring.cons -= frame_index;
+	/* Return back the current slot as well */
+	if (index_used)
+		net->tx_ring.cons--;
 
 	dev_kfree_skb_any(skb);
 	net->stats.tx_errors++;
-- 
2.53.0

