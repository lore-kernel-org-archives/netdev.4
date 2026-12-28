Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798460982;
	b=H55nHu/2o2KEAQvJrcCODxVeHz01cJdI0it6YYN6iQslEcNU0ZCdrjNWtJstfxCJXXWF
	 rslU/DhmCzvtyp2tjVQILM5EjKuRnqA3LbZTqIRxrbxT9OR9pDoudT9iQN7Na5s8D3bqI
	 6X5nAh4HVv3GqnCvpE52ZDyg73ZCnA6N9DVF575KvBuWVy3wA1D0tao3zN7u6OUwuMxlL
	 +Va+k9vbbfRczjEg34rLihCrR+uxSrekiQsHa5vIcG87KLiF5+bX0DJ4di8a6QLLnk+Lh
	 4oSsGtflDRJw9ccI5v8lr6SLSb+YaGmtllTcBkA+rjOL1RoDBqnPPxFwY1MFo4glJew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798460982;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Xvml3UjqpsnuDQjpCRjzqVWvvoeTqgZpOdx0v7m0QQs=;
	b=YhjeHklgd/raAXOtouPc+oBBe70/gDnp+pywdpEBiZXs+N/qz72xyzuYyV3RfiHzQ8VY
	 eF3fE3eG/ik3Uhc0F4sLcRdDjEf+slN82Kr3+d4R85jk5RBmVI4owX4n6vioG4QvQS00B
	 D6F9DWHYM4i2TI2P7L+lbPNY3ByGCFrepFgkU3hmNCtjpDUUSejs7RgAngHj/W4GvAXV+
	 g5kGinybfMist7NQGfAKLZ4W8+EpEI14RpCDaonwnCd5k2G5EAo/5zGBozGvDy/pOtTqG
	 e2NS59N4+Td/TEA0pCZPe8qKrgZpnuxNxTdsYKI+ePOtFIwg/L+dwaW2nnjMYVTbVbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eIjcPtrB;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0D05606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 12:29:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0D05606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eIjcPtrB
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f743644693so29827895ad.3
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 04:29:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798460981; x=1799065781; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xvml3UjqpsnuDQjpCRjzqVWvvoeTqgZpOdx0v7m0QQs=;
        b=eIjcPtrBu1cgn/3ino0SauH+Fz2hhq3C75c9OXoPcQ/3uBgxFYJaYAN1su2IIpYUA3
         x1ZoMCy7KiTYhdDRuAiVqSaYuNw7n/+mx5Df1heU03h21IjPYEhkJjFda6lAU71ZasOF
         ebwbEX6iW8+asH2upadOtiDSh/0QUKLbuZbzMmwhRGnMzFiJhtEaTuVHTfdnejHWdWu6
         VUVZnlR+GybZiotcG+guey1Q0JrdBM/A4BcCdlY/ujln5FKIKb98rurxEEVSW7naOvUa
         Rq6uLuqxZHVyr0dz5MqufeTu5/ThfGZHMO3PrnlzodWmcbxTpNzY8uFzPeQOgNUiVAQh
         ruJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798460981; x=1799065781;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xvml3UjqpsnuDQjpCRjzqVWvvoeTqgZpOdx0v7m0QQs=;
        b=OcwK3fKZRe5fy6Drv4PygsIBrrH4QR9E+2WjFHT9vhn+rPEnHYX5N7fUXGWrutW7YE
         Tf1jYcSjC1XdI0OT9P6Jw33/JQqUmIkBuKnoSEJa0mYWg8lUTLZzkBLK7fmS9wdxPQIi
         eCFr6+qXqrS0nm+jYuIpN4/p8cJK1WwtjifX7cuaEnqOgZCYMmn1h+KUCerAfOzrrRvz
         3Z4cA64ipWbkRydl8RHxTvNbPz4EMTuwoWhcacu29lqrVBRHnPxTg8ZxD9MosmttH6gF
         FinOQJTfbm8I9ulqmB1UvvNR8rl1aNDpiaqdBgZPwUVa7VDQ+C3FE1SoVN34hsj5fMzg
         qC+w==
X-Forwarded-Encrypted: i=1; AL+hErFEjSGURXGE0THH1MnZSxV9wwMxlK3BM/54FPDL5pD2xuyvS4VSkC+UqybwrMoCJ6mXC6euizE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGaTIMLYdziuoplZEeEEqc0tW+1VCFR1ChS+crm6Ad0Q2ttwF6y
	xnM/SxvMJx5D1PRFwahSfKbFV1Slt/O+HGSGNWYKM2jACsahObhFK/pI
X-Gm-Gg: AZFdTZdPNWvpiuKv7rPlRI2Kt7scpMag2NFEot1E5SaYRwfoELWCy4xGOswrU+FspG2
	UnP8MQ54JtKjrYoFDw3hustyHuZqGEp7C4VS92IuSJqh8DuyLUhy2WCxfG/dn2jGwjOCXNDc2JO
	9c1bll9ej9umFSc1Vf0b2V/YS79U4GqkIY/Q/ODh65/lpew5MfgjxU80RGIxJEfiHQypkAEl7Pr
	GCZiG82nNCuppdgSZvtrZvbIzwdf0nkR3dqPTdDz24X88ykwc1lHc1FWWCwW1EWl2gRlZwGRjK8
	NwjhEkZP4tywq/+nBRBQOekc8sRigNQinOk2GqPNbkGhS0m5xy+fvjGuuoGnPAM4NGZrDYR4hlY
	UmzlzCXkY6wQKOL3igGQvEtGYerDVXLrTTb3jfL37vXbaCXuiSI16v1x63lgCK16Jba3paR7JP6
	a1s7BmOPM/XQv5as32EN+C3FBM/FfrJT/ZLvKNyqJU7wWCRFsV+XiPiDd0a7ef5uHgkW/e2GKyw
	rIFHbR++XkFCMoMNdtJxKOCGcL3QTqAqpEu8eietUzPm9ZRkqKYC9ZSKAqrcfW01iFY/9hDXxpk
	GnblJOxlo/tGE1LD1SEnJPMN5vqxLrhimqekyW/zpXM67hSsl3n+hSgTFMJ6Rd25cQ==
X-Received: by 2002:a17:902:f687:b0:2ed:38c0:3328 with SMTP id d9443c01a7336-2f7722fdd59mr163560905ad.28.1798460981039;
        Mon, 28 Dec 2026 04:29:41 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51a6e5sm185182585ad.55.2026.12.28.04.29.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:29:40 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Aaron Conole <aconole@ovn.org>,
	Eelco Chaudron <echaudron@ovn.org>,
	Ilya Maximets <i.maximets@ovn.org>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	dev@openvswitch.org,
	Minjun Choi <sbfmt06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net] net: openvswitch: fix use-after-free when fragmentation is nested
Date: Mon, 28 Dec 2026 21:29:12 +0900
Message-ID: <20261228122912.1386-1-sbfmt06@gmail.com>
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

ovs_fragment() keeps the output port, the dst, the L2 header and the cb of
the packet in per-CPU data while ip_do_fragment() sends the fragments. One
fragment can lead to another ovs_fragment() call on the same CPU, for example
when it goes to a tunnel, the tunnel packet is fragmented in turn and routed
to an internal port, and the ct action there reassembles it. The inner call
overwrites the data, and the remaining fragments of the outer packet are
sent to the output port of the inner packet, with its header and its dst.
The inner call has dropped its reference to that dst, which can have been
the last one:

  rcuref - imbalanced put()
  BUG: KASAN: slab-use-after-free in dst_release+0x2e/0x1e0
  Write of size 4 at addr ff11000007f87a40 by task swapper/0/0
   dst_release
   __dev_queue_xmit
   macvlan_start_xmit
   dev_hard_start_xmit
   sch_direct_xmit
   __qdisc_run
   net_tx_action

An unprivileged user can do this in a user and network namespace.

Keep the data on the stack, together with the temporary dst that is there
already. Each fragment points to that dst when it reaches
ovs_vport_output(), so the data can be found from the fragment. This adds 88
bytes to the stack frame of ovs_fragment() on x86-64.

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU on x86-64: the
reproducer does not trigger KASAN anymore, all fragments leave through the
right port, and large IPv4 and IPv6 pings through the ct action are
reassembled by the receiver as before.

Fixes: 7f8a436eaa2c ("openvswitch: Add conntrack action")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
The reproducer is not posted here, I send it to the maintainers separately.
With CONFIG_DEBUG_NET, ovs_fragment() still warns once in skb_dst_check_unset(),
as before this patch.
 net/openvswitch/actions.c  | 61 ++++++++++++++++++++++++++------------
 net/openvswitch/datapath.h | 15 ----------
 2 files changed, 42 insertions(+), 34 deletions(-)

diff --git a/net/openvswitch/actions.c b/net/openvswitch/actions.c
index c8503901c95..48e54c180ef 100644
--- a/net/openvswitch/actions.c
+++ b/net/openvswitch/actions.c
@@ -42,6 +42,31 @@
 
 struct ovs_pcpu_storage __percpu *ovs_pcpu_storage;
 
+#define MAX_L2_LEN	(VLAN_ETH_HLEN + 3 * MPLS_HLEN)
+
+/* Lives on the stack of ovs_fragment(). Every fragment that reaches
+ * ovs_vport_output() still points to frag_dst, which leads back to the data of
+ * its own packet, also when ovs_fragment() is running more than once on this
+ * CPU.
+ */
+struct ovs_frag_data {
+	union {
+		struct dst_entry frag_dst;
+		struct rtable rt;
+		struct rt6_info rt6;
+	};
+	unsigned long dst;
+	struct vport *vport;
+	struct ovs_skb_cb cb;
+	__be16 inner_protocol;
+	u16 network_offset;	/* valid only for MPLS */
+	u16 vlan_tci;
+	__be16 vlan_proto;
+	unsigned int l2_len;
+	u8 mac_proto;
+	u8 l2_data[MAX_L2_LEN];
+};
+
 /* Make a clone of the 'key', using the pre-allocated percpu 'flow_keys'
  * space. Return NULL if out of key spaces.
  */
@@ -729,7 +754,9 @@ static int set_sctp(struct sk_buff *skb, struct sw_flow_key *flow_key,
 static int ovs_vport_output(struct net *net, struct sock *sk,
 			    struct sk_buff *skb)
 {
-	struct ovs_frag_data *data = this_cpu_ptr(&ovs_pcpu_storage->frag_data);
+	struct ovs_frag_data *data = container_of(skb_dst(skb),
+						  struct ovs_frag_data,
+						  frag_dst);
 	struct vport *vport = data->vport;
 
 	if (skb_cow_head(skb, data->l2_len) < 0) {
@@ -776,12 +803,11 @@ static struct dst_ops ovs_dst_ops = {
  * ovs_vport_output(), which is called once per fragmented packet.
  */
 static void prepare_frag(struct vport *vport, struct sk_buff *skb,
-			 u16 orig_network_offset, u8 mac_proto)
+			 struct ovs_frag_data *data, u16 orig_network_offset,
+			 u8 mac_proto)
 {
 	unsigned int hlen = skb_network_offset(skb);
-	struct ovs_frag_data *data;
 
-	data = this_cpu_ptr(&ovs_pcpu_storage->frag_data);
 	data->dst = skb->_skb_refdst;
 	data->vport = vport;
 	data->cb = *OVS_CB(skb);
@@ -806,6 +832,8 @@ static void ovs_fragment(struct net *net, struct vport *vport,
 {
 	enum ovs_drop_reason reason;
 	u16 orig_network_offset = 0;
+	struct ovs_frag_data data;
+	unsigned long orig_dst;
 
 	if (eth_p_mpls(skb->protocol)) {
 		orig_network_offset = skb_network_offset(skb);
@@ -819,34 +847,29 @@ static void ovs_fragment(struct net *net, struct vport *vport,
 	}
 
 	if (key->eth.type == htons(ETH_P_IP)) {
-		struct rtable ovs_rt = { 0 };
-		unsigned long orig_dst;
-
-		prepare_frag(vport, skb, orig_network_offset,
+		memset(&data.rt, 0, sizeof(data.rt));
+		prepare_frag(vport, skb, &data, orig_network_offset,
 			     ovs_key_mac_proto(key));
-		dst_init(&ovs_rt.dst, &ovs_dst_ops, NULL,
+		dst_init(&data.frag_dst, &ovs_dst_ops, NULL,
 			 DST_OBSOLETE_NONE, DST_NOCOUNT);
-		ovs_rt.dst.dev = vport->dev;
+		data.frag_dst.dev = vport->dev;
 
 		orig_dst = skb->_skb_refdst;
-		skb_dst_set_noref(skb, &ovs_rt.dst);
+		skb_dst_set_noref(skb, &data.frag_dst);
 		IPCB(skb)->frag_max_size = mru;
 
 		ip_do_fragment(net, skb->sk, skb, ovs_vport_output);
 		refdst_drop(orig_dst);
 	} else if (key->eth.type == htons(ETH_P_IPV6)) {
-		unsigned long orig_dst;
-		struct rt6_info ovs_rt;
-
-		prepare_frag(vport, skb, orig_network_offset,
+		memset(&data.rt6, 0, sizeof(data.rt6));
+		prepare_frag(vport, skb, &data, orig_network_offset,
 			     ovs_key_mac_proto(key));
-		memset(&ovs_rt, 0, sizeof(ovs_rt));
-		dst_init(&ovs_rt.dst, &ovs_dst_ops, NULL,
+		dst_init(&data.frag_dst, &ovs_dst_ops, NULL,
 			 DST_OBSOLETE_NONE, DST_NOCOUNT);
-		ovs_rt.dst.dev = vport->dev;
+		data.frag_dst.dev = vport->dev;
 
 		orig_dst = skb->_skb_refdst;
-		skb_dst_set_noref(skb, &ovs_rt.dst);
+		skb_dst_set_noref(skb, &data.frag_dst);
 		IP6CB(skb)->frag_max_size = mru;
 
 		ip6_fragment(net, skb->sk, skb, ovs_vport_output);
diff --git a/net/openvswitch/datapath.h b/net/openvswitch/datapath.h
index 7a7afaeceee..3764552fa35 100644
--- a/net/openvswitch/datapath.h
+++ b/net/openvswitch/datapath.h
@@ -181,20 +181,6 @@ struct ovs_net {
 	bool xt_label;
 };
 
-#define MAX_L2_LEN	(VLAN_ETH_HLEN + 3 * MPLS_HLEN)
-struct ovs_frag_data {
-	unsigned long dst;
-	struct vport *vport;
-	struct ovs_skb_cb cb;
-	__be16 inner_protocol;
-	u16 network_offset;	/* valid only for MPLS */
-	u16 vlan_tci;
-	__be16 vlan_proto;
-	unsigned int l2_len;
-	u8 mac_proto;
-	u8 l2_data[MAX_L2_LEN];
-};
-
 struct deferred_action {
 	struct sk_buff *skb;
 	const struct nlattr *actions;
@@ -222,7 +208,6 @@ struct action_flow_keys {
 struct ovs_pcpu_storage {
 	struct action_fifo action_fifos;
 	struct action_flow_keys flow_keys;
-	struct ovs_frag_data frag_data;
 	int exec_level;
 	struct task_struct *owner;
 	local_lock_t bh_lock;
-- 
2.43.0

