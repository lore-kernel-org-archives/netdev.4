Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=136.175.108.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199074;
	b=3ljQwflPrw65B46ea9RebfSxOnHR1avYLt3YESXaj9/LPtAvbLopMrboADb602Unxgs1
	 mUI6tqB8F9Y3yZnAWChr02whpbYoyJrzRCsVi6cPbL1PHyMFd24IOvLMU/N74ZVqwnMsS
	 gzJqytFfBfBcmBdue1lNr02GwbJtzyvLf2L6TMo1K0gCKLmfFJu1/4HPMqk9KRGQs+noz
	 zw9LZ/UbN9IhfkSU/pedCGx6ZI4lwempkARhJjVSbpnWfJj7dTmRyim91S5rUU/Oxcc1r
	 1vTdXG7EJa7glS/eN53pKntOI5ilFuIOdBaQAIn3C+w1dcsroyy48o8AFQDNxjp4J6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199074;
	h=DMARC-Filter:Received:X-Zone-Loop:X-Originating-IP:DKIM-Signature:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-Authenticated-Id;
	bh=6DcV0dTMzeKxT4vtzXgxN+Q6I84qt1xFlFrWMsBtl+o=;
	b=M/jJmxzwYuNho339ZUMKaFNMq/zj9J7t+L4dgg5WjlXuGQAPtbRj9aXgjWL43p3a2YE+
	 eilyu/FL+iyWBnr73gGf4BKy4bxxDau3uF3AT9/YODdqC+oR2u/LDpIA+qBhI3uYnAcrK
	 fVwE3qH2arI+c2hupDupIA8zUxQG1SANd2lBka71jIgk8Mfj28tpzek/m4P0IM50DmYEJ
	 KMTpQ1kE+81p21NBwJz4DV+GVYox2aynbG0ZF7MTFYHrUClPjp2Ky1MgUpfHSg+rPLK03
	 rIF2F0cAQwcliHT2DmmMPotOo9CNyhM6+4hVVl4sxPWoa2x7FKT/YIBJ+OniYXX6PyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=devling.xyz;
	spf=pass smtp.mailfrom=devling.xyz;
	dkim=pass header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b=mIYlCahf;
	arc=none smtp.remote-ip=136.175.108.123
Received: from mail-108-mta123.mxroute.com (mail-108-mta123.mxroute.com [136.175.108.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99012606A31D
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 21:57:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99012606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=devling.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=devling.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b=mIYlCahf
Received: from filter006.mxroute.com ([136.175.111.3] filter006.mxroute.com)
 (Authenticated sender: mN4UYu2MZsgR)
 by mail-108-mta123.mxroute.com (ZoneMTA) with ESMTPSA id 1a271696469000d084.019
 for <netdev@vger.kernel.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Sun, 13 Dec 2026 21:57:42 +0000
X-Zone-Loop: a4004fdb2e01f9239511129c05c0ee1231294ec6c63d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=devling.xyz
	; s=x; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Date:
	Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=6DcV0dTMzeKxT4vtzXgxN+Q6I84qt1xFlFrWMsBtl+o=; b=mIYlCa
	hf4ay1rrd335DnRTjZDclcffTTPslpTG4Imr4njF4xmufW75A/3sKI4uARsROtTegTgSLbqPyEX+i
	HL7zhmx6DGi1FR7Xi/epwzQdTvCJsYt9kbbUEpIe8DZKGUs/jzGS29+OfzYbiEHX9mGRNf87I9Ezn
	LclXgGGKlJdW9Q9GXLiC64IuP2HFBg3CuU9a/zwb2XuP+Qo2TZfgxcGr60omCWREM3HYUY7tSRtow
	KPvtxLgWrQy+/GPqKYkJHaHhWyLxUN4mDEz+j7DtWlfpPskgFRyubuFOHAGmdZjaVGoadIUhdpNJ2
	Q7Da3ZQSsLHrfQa3tFae7vHu96Jg==;
From: valentin <valentin@devling.xyz>
To: Daniel Borkmann <daniel@iogearbox.net>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Alexei Starovoitov <ast@kernel.org>,
	bpf@vger.kernel.org
Cc: netdev@vger.kernel.org,
	Andrii Nakryiko <andrii@kernel.org>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Willem de Bruijn <willemb@google.com>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Qi Wu <shijing.wuqi@linux.alibaba.com>,
	Valentin D'Emmanuele <valentin@devling.xyz>
Subject: [PATCH bpf-next 3/3] bpf, tcx: Do not wait for a grace period in tcx_uninstall()
Date: Sun, 13 Dec 2026 22:57:09 +0100
Message-ID: <20261213215709.286145-4-valentin@devling.xyz>
In-Reply-To: <20261213215709.286145-1-valentin@devling.xyz>
References: <20261213215709.286145-1-valentin@devling.xyz>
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
X-Authenticated-Id: valentin@devling.xyz

From: Valentin D'Emmanuele <valentin@devling.xyz>

unregister_netdevice_many_notify() calls tcx_uninstall() for both
directions of each device that it removes. Each call that finds an
entry publishes NULL, or an empty entry when clsact still uses the
bundle, and waits for a grace period, an expedited one since RTNL is
held.

Nothing needs that wait. Without it, tcx_uninstall() does what the next
call, dev_xdp_uninstall(), does for generic XDP: it clears the dev
pointer of each link and puts each other program, without waiting. A
reader that loaded the old entry may still run its programs, which are
freed after a grace period, as is the bundle with kfree_rcu(). Programs
of the same type attached with cls_bpf can still run there too, since
dev_shutdown() unpublishes the clsact filters without waiting. The
synchronize_net() that follows the loop waits for such a reader before
the device is put.

If a tc filter request holds clsact across dev_shutdown(), clsact keeps
the bundle and the old entry becomes its peer. Attach and detach no
longer find the device, but bpf_mprog_defer_sync() still records the
grace period that bpf_mprog_peer() waits for before the peer is written
again.

Removing 1,000 TUN devices with a tcx link each takes 0.18 s instead of
0.21 s, and a busy CPU gets 1,000 fewer IPIs (8-vCPU KVM guest with one
vCPU spinning in user space, median of 3 boots).

Signed-off-by: Valentin D'Emmanuele <valentin@devling.xyz>
---
The direct-call images for mprog chains, which Nikolay has left out of
his XDP series for now, expect the caller to wait for readers before
bpf_mprog_image_free() [1]. When tcx gets them, tcx_uninstall() will
have to free its image after a grace period; netkit_release_all() can
free its image at once.

[1] https://lore.kernel.org/all/d111dfe3-6351-4b9f-8608-8ffd8e5fc222@blackwall.org/

 kernel/bpf/tcx.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/kernel/bpf/tcx.c b/kernel/bpf/tcx.c
index 12a16200cb4..c6c4438c17c 100644
--- a/kernel/bpf/tcx.c
+++ b/kernel/bpf/tcx.c
@@ -107,7 +107,14 @@ void tcx_uninstall(struct net_device *dev, bool ingress)
 	if (active)
 		bpf_mprog_clear_all(entry, &entry_new);
 	tcx_entry_update(dev, entry_new, ingress);
-	tcx_entry_sync();
+	/*
+	 * No wait: what readers of the old entry use is freed after a
+	 * grace period, and unregister_netdevice_many() waits for them
+	 * before it puts the device. If clsact keeps the bundle, the old
+	 * entry is now its peer.
+	 */
+	if (active)
+		bpf_mprog_defer_sync(entry);
 	bpf_mprog_foreach_tuple(entry, fp, cp, tuple) {
 		if (tuple.link)
 			tcx_link(tuple.link)->dev = NULL;
-- 
2.53.0

