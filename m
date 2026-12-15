Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330671;
	b=oosByIBRrXmt2/2Bk2PZK+EaYkhixhGBwYEpjTmYAQRjy1CCqCW8+JoZgClljLwP+OcX
	 3iC9/x+Dnk2twBDzhuwJvFf/XXmBCDpH7dnkWfIsMLwxUI1Bry0qdg279epa7sb4Te+cq
	 bUekQXuhXas2I41E4IF0uKPIWqFw5s1VaFOjmBeU8om+TG5x+8TSeT5gVkBlbsBpW6eDq
	 5c5mYH63a2/IPIz5bEzR5rqidLMYYBmxW5HgcnW6295dYZeQQ86AosbDzoiBHadqFcPnu
	 PrAbIlv1zWyhEBj2fHYV6PG36GxiSg4FG+67kF70psN8Z9vZxe5chq0rjmH+kzuedcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330671;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rnjxoFOmj5Xy03NmRtu7rSQtz+iSBPmK6uhTVihCkoQ=;
	b=1MWFkL8h2zAnsBpgFPCDRNgBT/JZndru/z7jKinIsPGL4bQpkByn6wnDKOc+/blFt8zj
	 YeKwvwVJEMrYEF5AcKXl7ZKnHFuZhX8TZzYlKNKti/z/r6gg+moI91MmnkY4y3FCJJNZT
	 XeM6ZpWIRuiYvS6HWrnCgFqq4np9+0uM2/dx9EIJtVatIE3HVpI08zxOo4QxFbb1g8txv
	 wboeMbUCg5xBPI8EjIOn9KBv5ycuimR2dkbeChrHFy000uY9ilye4NpD0U9yVunbVo8h+
	 URCUMF+bSU7GPcTbq190b6HGGK3YfUm90o8yQhAkx2470YjiuE5r1FcdsZEAtjFisjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=XmT4Y8Gv;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4B89606A33F
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 10:31:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4B89606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=XmT4Y8Gv
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-930c0f9c1b1so66087785a.1
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 02:31:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797330669; x=1797935469; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rnjxoFOmj5Xy03NmRtu7rSQtz+iSBPmK6uhTVihCkoQ=;
        b=XmT4Y8GvTgY5F+9ZsTy7hoyC8ioTJIHHHRTzf+Q6UL3b1p46TZNC5jL4hQgMB9Fqzz
         kn42xJRV7/qb3wY6pBaxTdMfLwBDkz5oAx4NvFTNU6uSWYsUnJEoWyqTByuWGf/ZqoB7
         SPYpKdhf7VoSbDCPbtswYKhFp4fSt8VKeiMZU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330669; x=1797935469;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rnjxoFOmj5Xy03NmRtu7rSQtz+iSBPmK6uhTVihCkoQ=;
        b=aI9fHSpLZRN733CdaO8M7FiBZEokmvqFahIfcxO6fZPqjFwEx/AEzIC4epL+MCjkzS
         07KsCIvr55XCOLGE3a78HtNyhYbyK9oubWiO7KPZDg0P9YVM1Gx9umVvZoPbCs4CyYEe
         uEMcpgsnJj47zJIaoMqP3u0pbKciix8OPyulvB2Y7y4oAxGyynJc+mE/ONn9XhF9VmMw
         LzhAW44YABLEpxraDMF/gPOyzrDEKgeKpmQeRA4CYYMb+XFVffDMi0hUwLFMrzNu4+3q
         779G9RVhxM1cFXMXXy/t8+O0CsQ/Q8QwcYPr+p8sagcMopTeLGf3Eue0VUdAPdc8g1Ei
         pzfg==
X-Gm-Message-State: APuU4Z8qn6Q2n07Izdg8OnK8oxxce09dUPM2kqIspXLOHDUxr1ykHKNq
	8bsZ/5e5rkiSQOdQ+Cn2lbjV59femy0cB+DYVgUFs6KdBKjvOrJtKTJ3vGZaDCwq/XmrI+gJ4dX
	LT0fwhQ==
X-Gm-Gg: AZFdTZd7/UUyRSjyYaXjyVSDXwWR8W4N0y7blpLEOI3JtkK80mCicvfx/2nvPsVDEMV
	yBN/mP5gQvapNzb5VX9FparUcwjV0HGrdzwYeO+HS6DR3osF4la/5pXtCyalAlsDDMvBN78AlOS
	d8uRZfXN2BV+7yytvhQipcuEpcpkI7Uzbo+R1S0okhzRDWHqFl3vSyNLrbzeTO87QyKu3BH9a2y
	WGsXDWjKyFaeS/JIFxhfm989lqsuenI6Ski+TPA3oAofT0wmhqQ8LvWfzboicjQOsTEe5E2zA0D
	3qyF/UBfcy9ZAjFNXQwUXhtW7Anx+E59iqpiDbFJ2ylVVyaDsDLpAziuYdiXR081Pe9bARvA7mm
	UGP4bhRQMgaUftGT8qQDhjx7IaozNdI9lm5b23N/W2vdQyNrDYXpBuse1ea9tZxxzkhVG8Vz6gI
	wXUMmbHxOgG/ciXEoFdwTr7l6Nu3TLCEsKCasWNp1PIlCXu5K7RM+s+qfynRMcMdOSQ3w0ONNq2
	cUeW0zTBbkB+mBQuPyaxjfQu+fHAFrgTohUc9dGAnHvVU4TYtMRpZWk2SiG0jEC6gKAaIFqQVKk
	hhtb8L+0zOIb7yidOam6e+nzrV/4AgBVktyjcVX2hCbeKsoBqBH09XpsA9F4mDnLLv/G1taCc7H
	OvgvFvBYNXTwXTJpYXLv6Rpx4OUrDHPhFyii2S+LuxlbSknDlK1/vheinBhgupvpDcIp/7c3tOO
	A=
X-Received: by 2002:a05:620a:294c:b0:949:7c8c:54c7 with SMTP id af79cd13be357-94caeae052dmr298927985a.72.1797330669571;
        Tue, 15 Dec 2026 02:31:09 -0800 (PST)
Received: from tg.tail33bf8.ts.net ([174.94.28.232])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94cb2f21fdbsm84361185a.33.2026.12.15.02.31.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:31:09 -0800 (PST)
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
Subject: [PATCH net-next v2 3/8] net/sched: cls_fw: publish the head only after the filter is added
Date: Tue, 15 Dec 2026 05:30:23 -0500
Message-ID: <SER-FAOP.v2.r0.20261215052557-3@mojatatu.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <SER-FAOP.v2.r0.20261215052557@mojatatu.com>
References: <SER-FAOP.v2.r0.20261215052557@mojatatu.com>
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
v1 -> v2: the declaration block is reordered longest-first (style only;
the code is otherwise identical).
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

