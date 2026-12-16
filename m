Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427992;
	b=3dXS8dugRaqEG9fnrfiZ2ETSEkplpl799BtCZ43H9TohGCCe7J2cRaAkSp+KKz993kyb
	 y6qgss4bIqOLRTNLyCW9FyVTD8HllQaCbyywMCbODL/dEvnb7hhbP0arC7RF1uHAlRX6F
	 I4A7Qld9VPFZxf7fnftIc3cz50px/40gFZcQhaZdYr00EpmFEzzEXrKZAT+tht6M80sxr
	 WV4mr1W33XmpGpU/bHcqC9aNMYbzLeq91VbwVVy2mUi9cI4y+VVMC8Q7viXvmTdJfEuFK
	 VsYwZDO17F8Gfl3PnZM34s694XBhu9C60mlevBx66pYmpMta+0MRb54pW0MmWkNBGKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427992;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HlOz0DTAqB2ALUK2+x2SGkJXu1DQuFWgATULNJiREUI=;
	b=OYTqCZKECtpTBIUA2bUjYuArw6m7M8+0sp9/r6oiaOUZVY13FqQEKevbeh4/rMP586HC
	 zbYau1u+quawR8CYeL2RkPVB46CHwYqnzQEKY+Y67ZgShIkdnPmWcNvvTVIYd3eoqago6
	 9ncNMFHCLphKMOnlIrCFAv1jUt3ot/OTNMdqGTnolZNyxb8cnhBSGPnKcGsbYX+wfKPs7
	 XlEovVbXVwHu42mVy/SXh9/qPDUQb1JgQt8Qih9YxiVkSHLBUG1XbWLEqdte7GTrb1U3q
	 S+TSH3YeAd0vXa9aTmorRf3AXRX+NPH/rpkQTP/1Hkw6dDa/Aur6CCQYKHqTPIBZAvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=i10RUiVS;
	arc=none smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAE0A606A32C
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 13:33:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAE0A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=i10RUiVS
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-55fc7e8596fso22031811cf.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 05:33:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797427991; x=1798032791; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HlOz0DTAqB2ALUK2+x2SGkJXu1DQuFWgATULNJiREUI=;
        b=i10RUiVSpog1JrBgk9HZPFHzkmv/4ofjJCi/8lwCKSXTJfW9/wy4VAlLV9Vp/uRChL
         N93xd5nP4p8JXSYNI7fzRNCktjL/ufGneN62pwtMb47R8SqeDgiH63BDcI3XOYPmJAy0
         VuWV5xhCKtUvmr9jlJu3QZucEObZEaBYd1QAI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797427991; x=1798032791;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HlOz0DTAqB2ALUK2+x2SGkJXu1DQuFWgATULNJiREUI=;
        b=kS2XzeSXqJeRdt55kwzTow4E9sLlP63CdD19y1fGNp+zjqFBGTXriMP08ChuP7Ic8R
         nsNukiMXOeMtVRFEX3oRmA6hVcq4K31A/u7msxhjdhX7YU7OX2uS+3YEsCwQvarvhuok
         0uLya7HZ5ddQBvGBkXkGiE7mXYOOJ6e4eSY0LHI81dHn0PScVfrBKmMip+5/weXXKZXf
         GiwNs/V56OgIKhY1sAlHm9kIwCxZOCbw2vXMr952QrOB/Qb05IEP5bVxq+FDdqxlGRom
         nYJTtM3QjtPxfqoZi/Eu8Ttkzhgjp2NQK1oDnEMqk0ztbQDQp7ScDBHiIkZHbNWmS6xp
         riuw==
X-Gm-Message-State: AB4q+uHq7hmN5tIaDNPbQ+IMwjA/0lJLfEqSVFYkqtOsvyK6AqHx2tlr
	y9H0HHLqDzSYCf4ZIScrx7YFt6q0gNOTCwTF4jfLvC5bg+4ji/2b7NARlEQjGtx/ZwrYQwENKtQ
	oa7h24w==
X-Gm-Gg: AZFdTZcjS5rPViqSOekiXWUhxIq32QqdiLiyVO+2RBjDkO5kKzomfbZDfQF9uJDIumf
	XLpITVuwL+KjMZmQZ4tKbYTfJ1wj3sF0JHPUK54rOCvstvqUdr45wIxVsUX6AoIOvGHBlkp3Dx4
	Sxfdo4cVoG5GknrCPxProIkWPrH4ed65Qf9ai+S3Gpn3piCgvt1VfjFjCAmyuz2rP1u11GQsT+l
	ZS2xpsmW4tXwhYCi69ah0mWtj7W6GLImQs4ymDL81yrw7ZstJez5AVBhlalbrFoyBpYPX2np4Q6
	0u8LD1EJItYRaLIV6f+XrjFj+cCQoXYY4j3MEwcD9B+uSR9ReYpQJ0ICuNZ2XKiAzytYORZiysN
	S0+kGBukAjwzj3iqTSPzGKLfpW5M6oh6+sqn0DsBTi/bgSA90asEf5zwm3PVA+aHtm8vR7vfsVV
	mzKdYU0P5CmcmBPz0rRePpCFRb3f76xkyqX/vWV06xG0s1NzRRfDsGysT0vpdu4P7c1fraz5SWK
	5q+jcQG4UUsZ11IfvjWMQiM5UXcg5b4ScgmFVw35tFON6vL73fdJ5ts2fzL6idnwc1AXqJAKig5
	0HidR3kCCwjb0kPCp+GeStVTOq6kiyaRxPl/40BM0Z+0adhRc9nTy0PuNsa+BvU3WaqAYBnnFfO
	9uxQIBUtL/8afrfVIxGAeJ9S2see2NUpTyGgdVtb62CCEmYV96zj/CrkJgGYfiOF0GFcyqaCvv2
	6GuuINbAELjjM+VH05Kb2R
X-Received: by 2002:a05:620a:6910:b0:94d:ae2d:8a49 with SMTP id af79cd13be357-94dae2d8ba3mr278310785a.39.1797427990642;
        Wed, 16 Dec 2026 05:33:10 -0800 (PST)
Received: from tg.tail33bf8.ts.net ([174.94.28.232])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3ab75e19sm180980985a.4.2026.12.16.05.33.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:33:09 -0800 (PST)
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
Subject: [PATCH net-next v3 3/8] net/sched: cls_fw: publish the head only after the filter is added
Date: Wed, 16 Dec 2026 08:31:51 -0500
Message-ID: <SER-FAOP.v3.r0.20261216075206-3@mojatatu.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <SER-FAOP.v3.r0.20261216075206@mojatatu.com>
References: <SER-FAOP.v3.r0.20261216075206@mojatatu.com>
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
 net/sched/cls_fw.c | 26 ++++++++++++++++----------
 1 file changed, 16 insertions(+), 10 deletions(-)

diff --git a/net/sched/cls_fw.c b/net/sched/cls_fw.c
index 3ca0598560c4..5d9192d87d4d 100644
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
 
@@ -249,9 +248,10 @@ static int fw_change(struct net *net, struct sk_buff *in_skb,
 		     u32 flags, struct netlink_ext_ack *extack)
 {
 	struct fw_head *head = rtnl_dereference(tp->root);
-	struct fw_filter *f = *arg;
 	struct nlattr *opt = tca[TCA_OPTIONS];
 	struct nlattr *tb[TCA_FW_MAX + 1];
+	struct fw_filter *f = *arg;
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

