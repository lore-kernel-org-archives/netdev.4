Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893171;
	b=ciaIEZOrk1GJSY4YrlyUFEoP3iI/u2uCd6jex1XrF3YwSF7Rhzp+ebE5/U94tTBGC9h/
	 BsW4swQhdOpncW5Mp+ZAp6IsK293nsn5h8K8AQ40Xjzq9e10P39p0xvINb32r6XYm04YA
	 CubWShKf4GTW/NxSu8PGIRLVL1bG+w1v0fghs/LX4tgBU/VB7jJTAwNpU4Myi3tkcBsyK
	 WvCTA2taX8igH4+ujIiJvVCcxL95h5P1HJ33nKWeI2wgAjQNAVArEs/sQg7UL9bb88Vxy
	 wA6B/6gSkLkW7sjUD3ZxTHEWPECHNDNNd3Mh5C9fgPgIroyLjDeDmsNJarwK0QdNHsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893171;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IkrwpGeYkTyWxMrp0P/IGE86t557qIvDqHNIE2JlZ3E=;
	b=we370Wqog9xIoi/rie39phE3AFt10Kji5xZVuz5baWareii9N0oKjrnNJdpn1whsRG6X
	 Ie+UWCSXfX0oI/CeutbDs79Im0NWIvfRLZNuu4QQO+BaR/nf98AVsgIGsUheIzHXGGotI
	 oVuDYdJ86Xpzfsal3RINylzftaQRRMiSi56vnBRxhPkfFKgfsiP6CpVQ6tEY8gBppjMfr
	 W7RbnPwScivMw0QJVyROVLhsZNUg0mANZw7IREl0pFtzkgFQGjnsUDVsttlEKkd3HNCHB
	 ZKXasj6nwtb3LnV6L4Xq5BhTWD7Bi0ylANcYvMhHt+/3QLs6plxUHzvSclSxT7OD0QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=YEXv2LuW;
	arc=none smtp.remote-ip=209.85.221.179
Received: from mail-vk1-f179.google.com (mail-vk1-f179.google.com [209.85.221.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DCEE606A6A3
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 08:59:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DCEE606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=YEXv2LuW
Received: by mail-vk1-f179.google.com with SMTP id 71dfb90a1353d-5f03b268ea7so159369e0c.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 00:59:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1796893170; x=1797497970; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IkrwpGeYkTyWxMrp0P/IGE86t557qIvDqHNIE2JlZ3E=;
        b=YEXv2LuWkrs6fKuaBBUjYTd8r96as4E1MEcZX0EoaCwCcJ/v9Gh2QhaTa3cGSLmX5x
         a4oqQVbqBkTYrZjDu2FB3eu0aQogHWu34TBvlRx5yWA4eBhaHkKxD/hRUeTLPh6+16ka
         ph99s1xamgovYX9zHxqborPkIPbcSVpLlw7kI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796893170; x=1797497970;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IkrwpGeYkTyWxMrp0P/IGE86t557qIvDqHNIE2JlZ3E=;
        b=nNnMuulwA+Duv6XDhcif610AwCQllXvaWLV7uGXS/h+uRaCUXpRUM1YhoICTw9K2au
         tjbfOLLEvwyjpvbulrR4Y8FVzywdvJm+8OMYI1sFpv//Q9jE9cwVyWRQA/gBn0Or52Tm
         g1nraMNylMVdWc0Mmoqp/haCGqAuMorhWTJaCg2bbThZ4f4Xste3qn4DYBu85D0zjTJO
         r1Z9R+GZHBgqjKYnOyVGtl7sXr4wXv8goyeORx9IdDF0n47sVCA2Ykk3UoNjZGE7tpbq
         mZEoK6Tkc1dtgBT8uhJ36lAtOdnsyf75rhInf28/+6s4U4AZKw0O1D4R6DogqZGfbRjd
         4Zvw==
X-Gm-Message-State: AB4q+uFdcEaOTCWwd3gEuqjRKqizKuB8z+ir54JvaeaMN8ade9G8EDxX
	uG748lFZfw0/QqS0MOx5FSUMR3LQnmO1WmmotieRMMvYkluCCr97ZT8tWVgYfQrTfGoP1gTvg5u
	3Q+jX1g==
X-Gm-Gg: AZFdTZcmqaUCIgFRvPzRaH887RsX02iGwbh8X8Ndod4TbZ3yRO0oc4ZwR/FH/L6ot9+
	XDHotbMBCjb+lGYMWovT/iEmD7mLvRKRU0LzHKgrC6uazoRosG3+D4XnykzvwzkURcK6XUDBUAw
	X07EeO26b5n6Z2BiAW001zGJFtiIA8SWpPSkWkR4oaDSAqQiLs4Spae9xBRHk7nzZ2AtOXMPCXD
	dbHEk/1qNXVkjthyhbfp6y47Jt5ghW7EDDV/rZiWKrvcyPJV61Qfy9ug8DWLwmDVY9C/XNztm3f
	kb4zxXkzjt3W/KF3OysFLUfa5apQF/9LyX/nTVgtKylKTY7RSBGa4Nr+OdpHz/DNkQNzPyauEn+
	Gz3BRoOE65piEnR/EZajMrR3R1Ich6E8UoTh82Yn11ngsRY5RxL6ZWeTniJATJcd9Ste+Yq7VP8
	X4MbSGqP1468gWnJbUO5Qrxxtoey7bHj63zBuPYip5PPjQQxeH4hNmJrvCFOGdGmvThs+1JM6Aq
	nJwFBytMXjqBi0cX+/+iww9Seu/plW5cV29jkjJxdia73PSt24Cy3QLkoy4jtJzBYN167mkEX5d
	7gkfGi9F7Bv1MCbD7n0fC9xGqROGEh6sWi0N8gbhBpdNRtLi+5zlHZ5/YLOopYhBbZR9PRyhP/H
	hYmLRKQiW+9YyNNg//fPqaxy8AepXHdAO7MnKe0UnLjm6HZzinYVi8svA466BgBijV5Qc0p8y3f
	1QBz4YxFeXMRCif/QWbXCdDMMWgUZ8xOWTly7NI8x2qZ6gUNzPzbjFpolw6B5Aags=
X-Received: by 2002:a05:6122:c9f:b0:5ea:c9ab:bd86 with SMTP id 71dfb90a1353d-5f05334cae3mr2353857e0c.21.1796893169669;
        Thu, 10 Dec 2026 00:59:29 -0800 (PST)
Received: from tg.tail33bf8.ts.net (bras-base-kntaon1621w-grc-19-174-94-28-232.dsl.bell.ca. [174.94.28.232])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f052e28b27sm1837441e0c.0.2026.12.10.00.59.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:59:28 -0800 (PST)
From: Jamal Hadi Salim <jhs@mojatatu.com>
To: netdev@vger.kernel.org
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	jiri@resnulli.us,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	shawnq1@163.com,
	victor@mojatatu.com
Subject: [PATCH net-next 3/8 repost1] net/sched: cls_fw: publish the head only after the filter is added
Date: Thu, 10 Dec 2026 03:58:38 -0500
Message-ID: <SER-FAOP.v1.r1.20261210035509-3@mojatatu.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <SER-FAOP.v1.r1.20261210035509@mojatatu.com>
References: <SER-FAOP.v1.r1.20261210035509@mojatatu.com>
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

Reported by shaos <shawnq1@163.com> with a reproducer, which was verified
in our test environment.

The issue:
fw_change() allocates the fw_head and publishes it through tp->root
before the new filter is built and validated. When the add then fails
(tcf_exts_validate, or an ingress device that cannot be resolved), the
head stays live. Its existence alone switches fw_classify() from the
legacy skb->mark classification to the hash lookup, so every optionless
fw filter on the same tcf_proto stops classifying traffic. If the request
carried a mask, the mask stays as well and later default-mask adds are
rejected.

The Fix:
Build and validate the filter against the local head, link it, and
publish the head only once the add succeeded. Pass the head to
fw_set_parms() so it no longer reads the not-yet-published tp->root.

Conditions to recreate the bug:
Create an optionless legacy fw filter under a prio qdisc and send marked
traffic that it classifies, then add a new-style fw filter whose only
attribute is a nonexistent ingress device. The add fails with -ENODEV and
the same traffic is no longer classified. When the failed request also
carries a non-default mask, a later default-mask add is rejected with
-EINVAL and repeating the stray mask succeeds. Needs CAP_NET_ADMIN in the
qdisc's network namespace; unshare -Urn is enough.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Reported-by: shaos <shawnq1@163.com>
Link: https://lore.kernel.org/netdev/20261022144749.64372-1-shawnq1@163.com/
Reviewed-by: Victor Nogueira <victor@mojatatu.com>
Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
---
 net/sched/cls_fw.c | 24 +++++++++++++++---------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/net/sched/cls_fw.c b/net/sched/cls_fw.c
index 3ca0598560c4..d169eb7508bd 100644
--- a/net/sched/cls_fw.c
+++ b/net/sched/cls_fw.c
@@ -203,12 +203,11 @@ static const struct nla_policy fw_policy[TCA_FW_MAX + 1] = {
 };
 
 static int fw_set_parms(struct net *net, struct tcf_proto *tp,
-			struct fw_filter *f, struct nlattr **tb,
-			struct nlattr **tca, unsigned long base,
-			bool new_filter, u32 flags,
+			struct fw_head *head, struct fw_filter *f,
+			struct nlattr **tb, struct nlattr **tca,
+			unsigned long base, bool new_filter, u32 flags,
 			struct netlink_ext_ack *extack)
 {
-	struct fw_head *head = rtnl_dereference(tp->root);
 	u32 mask;
 	int err;
 
@@ -252,6 +251,7 @@ static int fw_change(struct net *net, struct sk_buff *in_skb,
 	struct fw_filter *f = *arg;
 	struct nlattr *opt = tca[TCA_OPTIONS];
 	struct nlattr *tb[TCA_FW_MAX + 1];
+	bool new_head = false;
 	int err;
 
 	if (!opt) {
@@ -294,7 +294,7 @@ static int fw_change(struct net *net, struct sk_buff *in_skb,
 			return err;
 		}
 
-		err = fw_set_parms(net, tp, fnew, tb, tca, base, false,
+		err = fw_set_parms(net, tp, head, fnew, tb, tca, base, false,
 				   flags, extack);
 		if (err < 0) {
 			tcf_exts_destroy(&fnew->exts);
@@ -330,13 +330,15 @@ static int fw_change(struct net *net, struct sk_buff *in_skb,
 		if (!head)
 			return -ENOBUFS;
 		head->mask = mask;
-
-		rcu_assign_pointer(tp->root, head);
+		new_head = true;
 	}
 
 	f = kzalloc_obj(struct fw_filter, GFP_KERNEL_ACCOUNT);
-	if (f == NULL)
+	if (!f) {
+		if (new_head)
+			kfree(head);
 		return -ENOBUFS;
+	}
 
 	err = tcf_exts_init(&f->exts, net, TCA_FW_ACT, TCA_FW_POLICE);
 	if (err < 0)
@@ -344,17 +346,21 @@ static int fw_change(struct net *net, struct sk_buff *in_skb,
 	f->id = handle;
 	f->tp = tp;
 
-	err = fw_set_parms(net, tp, f, tb, tca, base, true, flags, extack);
+	err = fw_set_parms(net, tp, head, f, tb, tca, base, true, flags, extack);
 	if (err < 0)
 		goto errout;
 
 	RCU_INIT_POINTER(f->next, head->ht[fw_hash(handle)]);
 	rcu_assign_pointer(head->ht[fw_hash(handle)], f);
+	if (new_head)
+		rcu_assign_pointer(tp->root, head);
 
 	*arg = f;
 	return 0;
 
 errout:
+	if (new_head)
+		kfree(head);
 	tcf_exts_destroy(&f->exts);
 	kfree(f);
 	return err;
-- 
2.43.0

