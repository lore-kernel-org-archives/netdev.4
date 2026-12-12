Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797042564;
	b=IBX2lomX5NMDyrxGY6xWqdOxQpzgd+iRabKplOaCYYp5bv8L5sVXPZx0W93zQBkROBlz
	 5ezfUewoAyy8iLMoj+eie9ddJKEiJT5HZI+53xioCYRLMWLRjOU08UOD515WslyadFcuG
	 Et5EZWfEWmhhOf7lUhaQRY06s78GJ4QSuzEMVDqxetwT+oYj8fh5mo7TJflJX7/yFNpJy
	 Pc79jQoEB/VYYOGjToHMxEIdsCJEuWJ3/1TuusEZ3Oqj/81RQj9L/ysl9IZ6/Rn8Wk5AE
	 UKg5PLpymFrf/YrbSWLgNOnPaxil464OSIOZ66yB412U53iSxuSxVbGU+K+JFz0y7JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797042564;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=xAEhVzIa3RlPGqtEAF7kFTjmLyWF3EkbSW7uq6HHeuA=;
	b=HGZAavX1YltCt30S7SkeUQaPQAfJBhz8ztXQE/vIPRe7Lo+gT+grCajsztOdt1v9BQcO
	 JCtr5JlPVoAzQcZXt9RBtFC56VQt3WLq747S/ieXTF8f/8HmGwL98pI2QMOhIodJsKrqv
	 Hta3nCQSzOgw61ivzXgGa9D94W0q7+8KEdUNfaeda/B8EzpOAS9GtGcgl+dKgZ27PimPR
	 qt5De6ywdwpYxvwro3oi+3+gA0i5jiIsCyCOaf5FrG6vHtr1rmvZ01SZd887e/3MpYggy
	 mOjPkUOT0eDSGYXDmaV/HbQMQQEnRiUtBfxqNVXbOdJ6ExOyzlPXqvGMW3st+lvF9Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tavip.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TLgXMUaj;
	arc=none smtp.remote-ip=209.85.210.199
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C878606A31A
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 02:29:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C878606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tavip.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TLgXMUaj
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8bb1a7b0e52so1444254b3a.1
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 18:29:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797042564; x=1797647364; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xAEhVzIa3RlPGqtEAF7kFTjmLyWF3EkbSW7uq6HHeuA=;
        b=TLgXMUajd4bdnlZ4RNsF+9/gxhdWHT6bfvUViNjZOb6PzHDY5IFP3PmyZQ9n62nZ90
         RnvBetsZDr3rbR327gCwWk2qid1dDB4AjhHa2SzP9I75rMdKliw1MJk0CSU27+kqsg6n
         HvoaQDyTVIC4GKiqvHRuMzO4Hno6snCHhBtPTnF2rF1yeqakQGafGlbRJptJ27lvg0o3
         I6kr+oh+BIxyxcfKCgxLVt6NsKnJiGQm5X3TEROG6dGUnnxrXChWvKj7PehZ6g4XuRaw
         8TtaSvJ1eNLxLvf+nIL8+AXKBBlqXbc8rAgmAFzYWUq+d6dvSQQ33qflUUQ4RFe28WhW
         XfDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797042564; x=1797647364;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xAEhVzIa3RlPGqtEAF7kFTjmLyWF3EkbSW7uq6HHeuA=;
        b=kmV5AVv9OZetWgg4FCj9DKwVA3vzDJ266Fq8M5lsIynw6WAA7iiWGRrXykZZw1TGVR
         a1FAs3rj/YS+MiLWz62sCM5xWYk47mp6tt0hjH3nldpb7SRRtlsV2FXC8OAnjPSbl5Ed
         +BUZ4HvQeO2TgGC5HNRkudzpFHzzxfVaeMklCwvXWaqzVjEBIBSyAv9DRCxeTyAup7tW
         o8LAf0VI43m8T3vKbQXqAQzX7cK5Mf5TtWpZUzHkFcE/Y72C7EShpqZBnA/HIQBypXiy
         dSZvwjBEOgnd1h5cRlvgIK22SemLRBVrDwFzuuozhpQe1DyARiWAk6X1USAG089C1BQp
         IXHA==
X-Gm-Message-State: AB4q+uETs1V+HpePiCF7FUC6OWQwhLMbc3jDRj89WR+UsuITP5k+/q9O
	c6EZ0I3nsKqf++0MsxDk8N4WsWSz9UF1eyVHvB71zpskPceJqx7PHjRTpC9amWTtn3jYuI3rEkE
	9e27I5XGOtxGi0kgFZXH9GA+yDYZGPeLpYd3/2I5jgyeb1GetSW+rYSmpdsMzx/tfKjnqfW+ajD
	q9I/Cvgu8/bit/wc1tWWjspPoSAmzxwW4=
X-Received: from pfej17.prod.google.com ([2002:aa7:8d11:0:b0:8e1:5252:24b0])
 (user=tavip job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a00:22c4:b0:8e2:32d4:7327
 with SMTP id d2e1a72fcca58-8e7c3fb0e41mr4529294b3a.7.1797042562974; Fri, 11
 Dec 2026 18:29:22 -0800 (PST)
Date: Sat, 12 Dec 2026 02:29:15 +0000
In-Reply-To: <cover.1797037761.git.tavip@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1797037761.git.tavip@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <a0610f83a6eb88ba119eb6310f3de728aac45235.1797037761.git.tavip@google.com>
Subject: [PATCH net v4 8/9] net: kunit: test unreadable net_iov GRO handling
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

Add KUnit regression tests in net_test covering unreadable net_iov skb
handling in GRO:

- napi_frags_skb() header-pull failure frees the skb cleanly without
  crashing, caching a dirty skb, or leaking net_iov references.
- napi_reuse_skb() returns the same cached skb with unreadable and
  pp_recycle cleared for non-page_pool heads, and immediately recycles
  skbs whose linear head is backed by a page_pool page instead of
  reusing them.
- skb_gro_receive() and skb_gro_receive_list() reject merging skbs with
  mismatched readability even when both carry pp_recycle.
- skb_gro_receive() chains an unreadable skb with linear payload in a
  head_frag onto frag_list instead of splicing a readable struct page
  into pinfo->frags[] alongside net_iov frags.

Export skb_gro_receive() and skb_gro_receive_list() under
EXPORT_SYMBOL_IF_KUNIT() so the tests build cleanly when
CONFIG_NET_TEST=m.

Signed-off-by: Octavian Purdila <tavip@google.com>
Reviewed-by: Narcisa Vasile <narcisav.kernel@gmail.com>
Acked-by: Mina Almasry <almasrymina@google.com>
---
 net/core/gro.c      |   3 +
 net/core/net_test.c | 454 +++++++++++++++++++++++++++++++++++++++++++-
 2 files changed, 456 insertions(+), 1 deletion(-)

diff --git a/net/core/gro.c b/net/core/gro.c
index bd64510469974..4708d6a797079 100644
--- a/net/core/gro.c
+++ b/net/core/gro.c
@@ -1,4 +1,5 @@
 // SPDX-License-Identifier: GPL-2.0-or-later
+#include <kunit/visibility.h>
 #include <net/psp.h>
 #include <net/gro.h>
 #include <net/dst_metadata.h>
@@ -233,6 +234,7 @@ int skb_gro_receive(struct sk_buff *p, struct sk_buff *skb)
 	NAPI_GRO_CB(skb)->same_flow = 1;
 	return 0;
 }
+EXPORT_SYMBOL_IF_KUNIT(skb_gro_receive);
 
 int skb_gro_receive_list(struct sk_buff *p, struct sk_buff *skb)
 {
@@ -280,6 +282,7 @@ int skb_gro_receive_list(struct sk_buff *p, struct sk_buff *skb)
 
 	return 0;
 }
+EXPORT_SYMBOL_IF_KUNIT(skb_gro_receive_list);
 
 static void gro_complete(struct gro_node *gro, struct sk_buff *skb)
 {
diff --git a/net/core/net_test.c b/net/core/net_test.c
index 47f5dc0fa5cf6..2b087c0e0919a 100644
--- a/net/core/net_test.c
+++ b/net/core/net_test.c
@@ -515,9 +515,13 @@ static void ip_tunnel_flags_test_run(struct kunit *test)
 
 /* Netmem & SKB fragment refcounting */
 
+#include <linux/etherdevice.h>
 #include <linux/skbuff_ref.h>
-#include <net/netmem.h>
+#include <net/gro.h>
+#include <net/ip.h>
+#include <net/netdev_lock.h>
 #include <net/netdev_rx_queue.h>
+#include <net/netmem.h>
 #include <net/page_pool/helpers.h>
 #include <net/page_pool/memory_provider.h>
 #include <net/tcp.h>
@@ -1720,6 +1724,450 @@ static void netmem_ref_test_tcp_devmem_recv(struct kunit *test)
 	page_pool_destroy(pool);
 	percpu_ref_exit(&binding.ref);
 }
+
+struct netmem_unreadable_env {
+	struct net_devmem_dmabuf_binding binding;
+	struct page_pool *pool;
+	struct net_iov niov;
+	netmem_ref niov_nm;
+	long base_ref;
+};
+
+static void netmem_unreadable_env_cleanup(struct netmem_unreadable_env *env)
+{
+	netmem_clear_pp_magic(env->niov_nm);
+	netmem_set_pp(env->niov_nm, NULL);
+	page_pool_destroy(env->pool);
+	percpu_ref_exit(&env->binding.ref);
+}
+
+KUNIT_DEFINE_ACTION_WRAPPER(netmem_unreadable_env_cleanup_action,
+			    netmem_unreadable_env_cleanup,
+			    struct netmem_unreadable_env *);
+
+static struct netmem_unreadable_env *
+netmem_unreadable_env_init(struct kunit *test)
+{
+	struct page_pool_params pp_params = {
+		.order = 0,
+		.pool_size = 8,
+		.nid = NUMA_NO_NODE,
+	};
+	struct netmem_unreadable_env *env;
+	int ret;
+
+	env = kunit_kzalloc(test, sizeof(*env), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, env);
+
+	ret = percpu_ref_init(&env->binding.ref, dummy_percpu_ref_release,
+			      PERCPU_REF_INIT_ATOMIC, GFP_KERNEL);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	env->pool = page_pool_create(&pp_params);
+	if (IS_ERR(env->pool)) {
+		percpu_ref_exit(&env->binding.ref);
+		KUNIT_ASSERT_FALSE(test, IS_ERR(env->pool));
+	}
+
+	env->binding.area.niovs = &env->niov;
+	net_iov_init(&env->niov, &env->binding.area, NET_IOV_DMABUF);
+	env->niov_nm = net_iov_to_netmem(&env->niov);
+	netmem_set_pp(env->niov_nm, env->pool);
+	netmem_or_pp_magic(env->niov_nm, PP_SIGNATURE);
+	atomic_long_set(&env->niov.desc.pp_ref_count, 2);
+	env->base_ref = atomic_long_read(&env->binding.ref.data->count);
+
+	ret = kunit_add_action_or_reset(test,
+					netmem_unreadable_env_cleanup_action,
+					env);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	return env;
+}
+
+static void netmem_unreadable_add_frag(struct sk_buff *skb,
+				       struct netmem_unreadable_env *env,
+				       u32 off, u32 len)
+{
+	skb->pp_recycle = 1;
+	skb_add_rx_frag_netmem(skb, 0, env->niov_nm, off, len, PAGE_SIZE);
+	napi_pp_get_page(env->niov_nm);
+}
+
+static void netmem_unreadable_env_check(struct kunit *test,
+					struct netmem_unreadable_env *env)
+{
+	KUNIT_EXPECT_EQ(test, atomic_long_read(&env->niov.desc.pp_ref_count),
+			2L);
+	KUNIT_EXPECT_EQ(test, atomic_long_read(&env->binding.ref.data->count),
+			env->base_ref);
+}
+
+struct gro_test_napi_ctx {
+	struct net_device *dev;
+	struct napi_struct napi;
+};
+
+static int dummy_napi_poll(struct napi_struct *napi, int budget)
+{
+	return 0;
+}
+
+static void gro_test_napi_cleanup(struct gro_test_napi_ctx *ctx)
+{
+	netdev_lock(ctx->dev);
+	__netif_napi_del_locked(&ctx->napi);
+	netdev_unlock(ctx->dev);
+	free_netdev(ctx->dev);
+}
+
+KUNIT_DEFINE_ACTION_WRAPPER(gro_test_napi_cleanup_action,
+			    gro_test_napi_cleanup,
+			    struct gro_test_napi_ctx *);
+
+static struct gro_test_napi_ctx *alloc_gro_test_napi(struct kunit *test)
+{
+	struct gro_test_napi_ctx *ctx;
+	int ret;
+
+	ctx = kunit_kzalloc(test, sizeof(*ctx), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, ctx);
+
+	ctx->dev = alloc_etherdev(0);
+	KUNIT_ASSERT_NOT_NULL(test, ctx->dev);
+	ctx->dev->features |= NETIF_F_GRO;
+	netif_napi_add_weight(ctx->dev, &ctx->napi, dummy_napi_poll, 64);
+
+	ret = kunit_add_action_or_reset(test, gro_test_napi_cleanup_action,
+					ctx);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	return ctx;
+}
+
+static void fill_tcp4_headers(struct sk_buff *skb, __be32 saddr, __be32 daddr,
+			      __be16 sport, __be16 dport, u32 seq, u32 ack_seq,
+			      unsigned int payload_len)
+{
+	struct ethhdr *eth;
+	struct tcphdr *th;
+	struct iphdr *iph;
+
+	skb_reset_mac_header(skb);
+	eth = skb_put_zero(skb, sizeof(*eth));
+	eth->h_proto = htons(ETH_P_IP);
+
+	skb_set_network_header(skb, skb->len);
+	iph = skb_put_zero(skb, sizeof(*iph));
+	iph->version = 4;
+	iph->ihl = 5;
+	iph->ttl = 64;
+	iph->protocol = IPPROTO_TCP;
+	iph->saddr = saddr;
+	iph->daddr = daddr;
+	iph->tot_len = htons(sizeof(*iph) + sizeof(*th) + payload_len);
+	ip_send_check(iph);
+
+	skb_set_transport_header(skb, skb->len);
+	th = skb_put_zero(skb, sizeof(*th));
+	th->source = sport;
+	th->dest = dport;
+	th->seq = htonl(seq);
+	th->ack_seq = htonl(ack_seq);
+	th->doff = sizeof(*th) / 4;
+	th->ack = 1;
+	th->window = htons(65535);
+
+	skb->protocol = htons(ETH_P_IP);
+	skb->ip_summed = CHECKSUM_UNNECESSARY;
+}
+
+static void netmem_unreadable_test_napi_pull_fail(struct kunit *test)
+{
+	struct netmem_unreadable_env *env = netmem_unreadable_env_init(test);
+	struct gro_test_napi_ctx *ctx = alloc_gro_test_napi(test);
+	struct napi_struct *napi = &ctx->napi;
+	gro_result_t ret = GRO_NORMAL;
+	bool has_cached = true;
+	struct sk_buff *skb;
+
+	/* Attach only an unreadable net_iov without linear ETH_HLEN so
+	 * napi_frags_skb() fails header pull: verify napi_gro_frags() returns
+	 * GRO_CONSUMED without crashing, caching a dirty skb, or leaking the
+	 * net_iov reference. napi_get_frags() and napi_gro_frags() require
+	 * BH-disabled NAPI context.
+	 */
+	local_bh_disable();
+	skb = napi_get_frags(napi);
+	if (skb) {
+		netmem_unreadable_add_frag(skb, env, 0, 64);
+		ret = napi_gro_frags(napi);
+		has_cached = !!napi->skb;
+	}
+	local_bh_enable();
+
+	KUNIT_ASSERT_NOT_NULL(test, skb);
+	KUNIT_EXPECT_EQ(test, ret, GRO_CONSUMED);
+	KUNIT_EXPECT_FALSE(test, has_cached);
+
+	kunit_release_action(test, gro_test_napi_cleanup_action, ctx);
+	netmem_unreadable_env_check(test, env);
+}
+
+static void netmem_unreadable_test_napi_reuse(struct kunit *test)
+{
+	struct netmem_unreadable_env *env = netmem_unreadable_env_init(test);
+	struct gro_test_napi_ctx *ctx = alloc_gro_test_napi(test);
+	struct napi_struct *napi = &ctx->napi;
+	gro_result_t ret1 = GRO_NORMAL, ret2 = GRO_NORMAL, ret3 = GRO_NORMAL;
+	struct sk_buff *skb, *skb2 = NULL, *cached = NULL, *pp_cached = NULL;
+	bool readable = false, pp_recycle = true;
+	struct page *head_page;
+	long base_pp_ref;
+	int base_ref;
+
+	/* Merge two unreadable pp_recycle segments via napi_gro_frags() so
+	 * napi_reuse_skb() caches the second skb on napi->skb, then verify
+	 * the same skb is returned by napi_get_frags() with unreadable and
+	 * pp_recycle cleared. napi_get_frags() and napi_gro_frags() require
+	 * BH-disabled context.
+	 */
+	local_bh_disable();
+	skb = napi_get_frags(napi);
+	if (!skb)
+		goto out_bh;
+	fill_tcp4_headers(skb, htonl(0xc0000201), htonl(0xc0000202),
+			  htons(10000), htons(20000), 1000, 1, 64);
+	netmem_unreadable_add_frag(skb, env, 0, 64);
+	ret1 = napi_gro_frags(napi);
+
+	skb2 = napi_get_frags(napi);
+	skb = skb2;
+	if (!skb2)
+		goto out_bh;
+	fill_tcp4_headers(skb2, htonl(0xc0000201), htonl(0xc0000202),
+			  htons(10000), htons(20000), 1064, 1, 64);
+	netmem_unreadable_add_frag(skb2, env, 64, 64);
+	ret2 = napi_gro_frags(napi);
+	cached = napi->skb;
+
+	skb = napi_get_frags(napi);
+	if (skb) {
+		readable = skb_frags_readable(skb);
+		pp_recycle = skb->pp_recycle;
+		napi_free_frags(napi);
+	}
+out_bh:
+	local_bh_enable();
+
+	KUNIT_ASSERT_NOT_NULL(test, skb2);
+	KUNIT_ASSERT_NOT_NULL(test, skb);
+	KUNIT_EXPECT_EQ(test, ret1, GRO_HELD);
+	KUNIT_EXPECT_EQ(test, ret2, GRO_MERGED_FREE);
+	KUNIT_EXPECT_PTR_EQ(test, cached, skb2);
+	KUNIT_EXPECT_PTR_EQ(test, skb, skb2);
+	KUNIT_EXPECT_TRUE(test, readable);
+	KUNIT_EXPECT_FALSE(test, pp_recycle);
+
+	/* An skb whose linear head itself comes from a page_pool page (for
+	 * example via generic XDP skb_pp_cow_data()) must not be reused with
+	 * pp_recycle cleared; napi_reuse_skb() must recycle it immediately.
+	 */
+	head_page = page_pool_dev_alloc_pages(env->pool);
+	KUNIT_ASSERT_NOT_NULL(test, head_page);
+	base_ref = page_ref_count(head_page);
+	base_pp_ref = atomic_long_read(&head_page->pp_ref_count);
+
+	skb = build_skb(page_address(head_page), PAGE_SIZE);
+	if (!skb) {
+		page_pool_put_full_page(env->pool, head_page, false);
+		KUNIT_ASSERT_NOT_NULL(test, skb);
+	}
+	skb->dev = ctx->dev;
+	skb->pp_recycle = 1;
+	page_pool_ref_page(head_page);
+	fill_tcp4_headers(skb, htonl(0xc0000201), htonl(0xc0000202),
+			  htons(10000), htons(20000), 1128, 1, 64);
+	netmem_unreadable_add_frag(skb, env, 128, 64);
+
+	local_bh_disable();
+	napi->skb = skb;
+	ret3 = napi_gro_frags(napi);
+	pp_cached = napi->skb;
+	local_bh_enable();
+
+	KUNIT_EXPECT_EQ(test, ret3, GRO_MERGED_FREE);
+	KUNIT_EXPECT_NULL(test, pp_cached);
+
+	kunit_release_action(test, gro_test_napi_cleanup_action, ctx);
+	KUNIT_EXPECT_EQ(test, atomic_long_read(&head_page->pp_ref_count),
+			base_pp_ref);
+	KUNIT_EXPECT_EQ(test, page_ref_count(head_page), base_ref);
+	page_pool_put_full_page(env->pool, head_page, false);
+
+	netmem_unreadable_env_check(test, env);
+}
+
+static void netmem_unreadable_test_gro_mismatch(struct kunit *test)
+{
+	struct netmem_unreadable_env *env = netmem_unreadable_env_init(test);
+	struct gro_test_napi_ctx *ctx = alloc_gro_test_napi(test);
+	struct sk_buff *readable, *unreadable;
+	struct page *page;
+	int err;
+
+	page = page_pool_dev_alloc_pages(env->pool);
+	KUNIT_ASSERT_NOT_NULL(test, page);
+
+	readable = alloc_skb(128, GFP_KERNEL);
+	unreadable = alloc_skb(128, GFP_KERNEL);
+	if (!readable || !unreadable) {
+		consume_skb(readable);
+		consume_skb(unreadable);
+		page_pool_put_full_page(env->pool, page, false);
+		KUNIT_FAIL_AND_ABORT(test, "failed to allocate GRO test skbs");
+	}
+
+	readable->dev = ctx->dev;
+	fill_tcp4_headers(readable, htonl(0xc0000201), htonl(0xc0000202),
+			  htons(10000), htons(20000), 1000, 1, 64);
+	readable->pp_recycle = 1;
+	skb_add_rx_frag_netmem(readable, 0, page_to_netmem(page), 0, 64,
+			       PAGE_SIZE);
+	memset(NAPI_GRO_CB(readable), 0, sizeof(*NAPI_GRO_CB(readable)));
+	NAPI_GRO_CB(readable)->data_offset = skb_headlen(readable);
+	NAPI_GRO_CB(readable)->last = readable;
+	NAPI_GRO_CB(readable)->count = 1;
+
+	unreadable->dev = ctx->dev;
+	fill_tcp4_headers(unreadable, htonl(0xc0000201), htonl(0xc0000202),
+			  htons(10000), htons(20000), 1064, 1, 64);
+	netmem_unreadable_add_frag(unreadable, env, 0, 64);
+	memset(NAPI_GRO_CB(unreadable), 0, sizeof(*NAPI_GRO_CB(unreadable)));
+	NAPI_GRO_CB(unreadable)->data_offset = skb_headlen(unreadable);
+	NAPI_GRO_CB(unreadable)->last = unreadable;
+	NAPI_GRO_CB(unreadable)->count = 1;
+
+	/* Both skbs share pp_recycle == 1; GRO must still reject merging
+	 * across mismatched readability in both directions and paths.
+	 */
+	KUNIT_EXPECT_EQ(test, skb_gro_receive(readable, unreadable),
+			-ETOOMANYREFS);
+	KUNIT_EXPECT_EQ(test, skb_gro_receive(unreadable, readable),
+			-ETOOMANYREFS);
+	err = skb_gro_receive_list(readable, unreadable);
+	KUNIT_EXPECT_EQ(test, err, -ETOOMANYREFS);
+	if (!err) {
+		consume_skb(readable);
+		goto out_cleanup;
+	}
+
+	err = skb_gro_receive_list(unreadable, readable);
+	KUNIT_EXPECT_EQ(test, err, -ETOOMANYREFS);
+	if (!err) {
+		consume_skb(unreadable);
+		goto out_cleanup;
+	}
+
+	KUNIT_EXPECT_TRUE(test, skb_frags_readable(readable));
+	KUNIT_EXPECT_FALSE(test, skb_frags_readable(unreadable));
+	KUNIT_EXPECT_EQ(test, skb_shinfo(readable)->nr_frags, 1);
+	KUNIT_EXPECT_EQ(test, skb_shinfo(unreadable)->nr_frags, 1);
+	KUNIT_EXPECT_FALSE(test, skb_has_frag_list(readable));
+	KUNIT_EXPECT_FALSE(test, skb_has_frag_list(unreadable));
+
+	consume_skb(readable);
+	consume_skb(unreadable);
+
+out_cleanup:
+	kunit_release_action(test, gro_test_napi_cleanup_action, ctx);
+	netmem_unreadable_env_check(test, env);
+}
+
+static void netmem_unreadable_test_gro_head_frag(struct kunit *test)
+{
+	struct netmem_unreadable_env *env = netmem_unreadable_env_init(test);
+	struct gro_test_napi_ctx *ctx = alloc_gro_test_napi(test);
+	struct sk_buff *p, *skb;
+	struct page *head_page;
+	unsigned int offset;
+	long base_pp_ref;
+	int base_ref, err;
+
+	head_page = page_pool_dev_alloc_pages(env->pool);
+	KUNIT_ASSERT_NOT_NULL(test, head_page);
+	base_ref = page_ref_count(head_page);
+	base_pp_ref = atomic_long_read(&head_page->pp_ref_count);
+
+	p = alloc_skb(128, GFP_KERNEL);
+	skb = build_skb(page_address(head_page), PAGE_SIZE);
+	if (!p || !skb) {
+		consume_skb(p);
+		if (skb) {
+			skb->pp_recycle = 1;
+			page_pool_ref_page(head_page);
+			consume_skb(skb);
+		}
+		page_pool_put_full_page(env->pool, head_page, false);
+		KUNIT_FAIL_AND_ABORT(test,
+				     "failed to allocate GRO head_frag skbs");
+	}
+	skb->pp_recycle = 1;
+	page_pool_ref_page(head_page);
+
+	p->dev = ctx->dev;
+	fill_tcp4_headers(p, htonl(0xc0000201), htonl(0xc0000202),
+			  htons(10000), htons(20000), 1000, 1, 64);
+	netmem_unreadable_add_frag(p, env, 0, 64);
+	skb_shinfo(p)->gso_size = 64;
+	memset(NAPI_GRO_CB(p), 0, sizeof(*NAPI_GRO_CB(p)));
+	NAPI_GRO_CB(p)->data_offset = skb_headlen(p);
+	NAPI_GRO_CB(p)->last = p;
+	NAPI_GRO_CB(p)->count = 1;
+
+	/* Unreadable skb with linear payload (16 B) in a page-backed head_frag
+	 * plus a 48 B net_iov frag: skb_gro_receive() must not splice
+	 * head_page into pinfo->frags[], and instead chain skb onto frag_list.
+	 */
+	skb->dev = ctx->dev;
+	fill_tcp4_headers(skb, htonl(0xc0000201), htonl(0xc0000202),
+			  htons(10000), htons(20000), 1064, 1, 64);
+	offset = skb_headlen(skb);
+	skb_put_zero(skb, 16);
+	netmem_unreadable_add_frag(skb, env, 0, 48);
+	memset(NAPI_GRO_CB(skb), 0, sizeof(*NAPI_GRO_CB(skb)));
+	NAPI_GRO_CB(skb)->data_offset = offset;
+	NAPI_GRO_CB(skb)->last = skb;
+	NAPI_GRO_CB(skb)->count = 1;
+
+	KUNIT_ASSERT_TRUE(test, skb->head_frag);
+	err = skb_gro_receive(p, skb);
+	KUNIT_EXPECT_EQ(test, err, 0);
+	if (err) {
+		consume_skb(skb);
+	} else {
+		skb_frag_t *frag = &skb_shinfo(p)->frags[0];
+		u8 gro_free = NAPI_GRO_CB(skb)->free;
+
+		KUNIT_EXPECT_TRUE(test, skb_has_frag_list(p));
+		KUNIT_EXPECT_EQ(test, skb_shinfo(p)->nr_frags, 1);
+		KUNIT_EXPECT_TRUE(test, skb_frag_is_net_iov(frag));
+		KUNIT_EXPECT_FALSE(test, skb_frags_readable(p));
+		KUNIT_EXPECT_EQ(test, gro_free, 0);
+		if (gro_free == NAPI_GRO_FREE)
+			consume_skb(skb);
+		else if (gro_free == NAPI_GRO_FREE_STOLEN_HEAD)
+			kfree_skb_partial(skb, true);
+	}
+
+	consume_skb(p);
+	kunit_release_action(test, gro_test_napi_cleanup_action, ctx);
+	KUNIT_EXPECT_EQ(test, atomic_long_read(&head_page->pp_ref_count),
+			base_pp_ref);
+	KUNIT_EXPECT_EQ(test, page_ref_count(head_page), base_ref);
+	page_pool_put_full_page(env->pool, head_page, false);
+	netmem_unreadable_env_check(test, env);
+}
 #endif
 #endif
 
@@ -1789,6 +2237,10 @@ static struct kunit_case net_test_cases[] = {
 	KUNIT_CASE(netmem_ref_test_try_coalesce),
 #ifdef CONFIG_INET
 	KUNIT_CASE(netmem_ref_test_tcp_devmem_recv),
+	KUNIT_CASE(netmem_unreadable_test_napi_pull_fail),
+	KUNIT_CASE(netmem_unreadable_test_napi_reuse),
+	KUNIT_CASE(netmem_unreadable_test_gro_mismatch),
+	KUNIT_CASE(netmem_unreadable_test_gro_head_frag),
 #endif
 #endif
 	{ },
-- 
2.56.1.987.g2ec0ab4260-goog

