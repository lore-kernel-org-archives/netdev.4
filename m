Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797975381;
	b=GGL9d9/lVnCCdioRqSqqH3WCcl8IaEM0n4K8Qhh+bVhqEZj1JtDDEaBQtMS4l+a7XD3h
	 ///6TfTypMgzZkZP/7F7CHnhHsf/+imWBICij1hfhRnNNcf9RfqXzcbgw4uftfnHVxR6Z
	 9njXvJqECLC0zphjPMAcZJ6STQe4HbxJtcEJQxgAq+QwWdEx+G77NxCizFcRJHg7HnjkW
	 4olzwQcT+dkg04QHuJIIrd0jOuRDkmjcSRQnunmuba5/c33HBd5/vGC+XHv6KUWEK+BlP
	 hGumQYT5rMuVrrvFtjegXS3yZS8orwy5qL4JlTKm1h8Q8fFRZsIEckmryM7OejMex8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797975381;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=c6vtFXHO05dqNVJ2BphueXl388cTYy6xZas45BREU2E=;
	b=YO4RJTJgu5g76Ceyqhb//IJLt78wFS0Rx2d7TBGZ3c05KiIypaMmQPHJafONhtFdCEGE
	 ozGj8FD64jNwE/bJKgdIZ7kq53aLgAJlWqtmWfob/KVYVMQg74K4xBtNTIuldfwLmovjg
	 GPgj0GE83U83tJa0WIOeNjQ5PQIapCmJOja1o5D9TtN6Q0QdzJ9p1EsAOOy2URmD1kXUz
	 34SJuk+DwHk8Bfbd6Uv+z2dG/sYDdT+JHTjl1VYh2HEYilWXpMIeShmC4Gq8mVAb4Z94N
	 lvm1L+LMVxkg8vogcQEQOPi1nTc7kiN+4mUnMMHIHX/3NWLH+j6O8OsMEUW8YAxjKsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=recursion.wtf;
	spf=pass smtp.mailfrom=recursion.wtf;
	dkim=pass header.d=recursion.wtf header.i=@recursion.wtf header.a=rsa-sha256 header.s=fm2 header.b=QDvuSHag;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=XO5iyr3V;
	arc=none smtp.remote-ip=202.12.124.159
Received: from fhigh-b8-smtp.messagingengine.com (fhigh-b8-smtp.messagingengine.com [202.12.124.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62E39606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 21:36:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62E39606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=recursion.wtf
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=recursion.wtf
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=recursion.wtf header.i=@recursion.wtf header.a=rsa-sha256 header.s=fm2 header.b=QDvuSHag;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=XO5iyr3V
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.stl.internal (Postfix) with ESMTP id B652B7A017B
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 16:36:20 -0500 (EST)
Received: from phl-imap-10 ([10.202.2.85])
  by phl-compute-02.internal (MEProxy); Tue, 22 Dec 2026 16:36:20 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=recursion.wtf;
	 h=cc:cc:content-transfer-encoding:content-type:content-type
	:date:date:from:from:in-reply-to:message-id:mime-version
	:reply-to:subject:subject:to:to; s=fm2; t=1797975379; x=
	1798061779; bh=c6vtFXHO05dqNVJ2BphueXl388cTYy6xZas45BREU2E=; b=Q
	DvuSHaghuJXxxKnDlpGRr6Osryr83DQs8yEbc23UQYgjysdJL0gRZbAThRadoH5M
	H+SY345FRIUnVrVxSMbM0YKB1DY3CU1AVhYrQmweDE7sbj5EF6hXwPoCT9gx5WR2
	0CdJ1U1g2m0k2p/nOzS3vAMsvbPeFYHRPYF1R4zD4UpyPLeF1jBYCIaA0hoM/84S
	MSskk4ZyS3UM8mTHqoUWYSlhVoxsrhMoiF4Vkcl04LzBWCCrw2BkhsWvG5LK32s/
	scpaLB2079qmxWMW1b+SONn7h7ieU1Sn9xA4pH59jWc2lJskRjqK5lF7rzsV/SS+
	YZl1+0WX8x+vIlshvZsKA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1797975379; x=1798061779; bh=c6vtFXHO05dqNVJ2BphueXl388cT
	Yy6xZas45BREU2E=; b=XO5iyr3VQXNfJA3xBxpusbj8kC7KH7DgjTwii1V5fQWt
	ibNe5iexfhEmP4qs2Tcg67dygkYW9//2uVhUMbTDmPqojIqNbDOp4obvYV2FbNd1
	rInppX6GOYrwterhqJn27SK0c+kiUAGUNWbOFqSkmWiBc6BP3Rie1GwR1VQncxFz
	4b/yqvoj0Uzt0C9qwhualD2y4mAFB3uvvS6UJ6U96ib7ITKZqS9qtoA0ty3hyYgp
	u7TLQeEa1r8FRJcThzqDyERUbs+TYRWWGUaLkx2RPC2e/IGPZRwjKPGVNe6emvD0
	GQKo3Pk6YjV838orHnNjxxgpwsmNNKOSI+/INxFIvw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=recursion.wtf a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797975379; d=recursion.wtf;
	mf=PGluYW5uYUByZWN1cnNpb24ud3RmPg==;
	rt=PG5ldGRldkB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:mVi5m0lOmOJf6yx+nplJodxskc/o01KrzeEHb4G1kkrUNIu
	1SPaQ+vi+6VH0nhO6c7buaWb9Dh/fW8qxbDlDm/bOSuxIUzwkSNgoEZidCu5uxP8
	+PjIsLFXoyyuGzEl0RWK36BW6RSg+/uSjZrH5BeaqIlj3rCm9KvvFoiuT31DIkO2
	0ImBeoUyHKRlX7laR0+1vlLZzEo+ys5XmbORW7DUHCydIvwUwmNU1TYhsvceL+JI
	BFqRgQ4BykzsPiRbbt8+eOnCnDxcDH7/CiuyFG+xiDUoGAvF6EAYmMMHVzgAd7gQ
	r8jUZ375fe2J9tDSQdCiG9cw+u3Ex0+tS3gxZcA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:zv6hk7ppZacKGxDAi4DYoDmwdcCDNk0lLreSrsZHoBU=:xjuIRn0IBzSzxdukFX2ZMxgXiyabxukWblrp02TLF8k=;
X-ME-Sender: <xms:Uu0qa9Ta-RfXFka-DkqFpFEHyaRJx6HdqE1_CnXNaTW93G7Uy-D0bQ>
    <xme:Uu0qaxl4-x5HZN-ViyrNy_E8idRb4roZmca1R9Fgy9KPwSXQJg39R6K08OsjKNGfB
    AmegsCIrSCciuImxnwMfh0KZoBw2CixxxAchxGGLRY1RcwJrpRrejNl>
X-ME-Proxy-Cause: dmFkZTFGVYG0uLpuXNq2ABBJ4Vu7bLyumDhpYixBz8T3NdU5nZklWBGbn0zCdaXwGpz5ef
    9qeYUIN6DaOIb+1ofrTNIgznPydNS4Ju4FzRxGlICozzPTxi1/IDe+oM6szlDVrligZ576
    GMCi/CE1WR9Oi2mzBEuctBk1TEB+tsZPpa2bluSLqIfXs5J54pnJGW1fuIzWtdUJpmW0jB
    Y16mJernSZoIILaaRZhQb7XpsUD4bpZBhc/uSE9d+pmiMCsXibrTXrTDw/O/3AOKQ5IShP
    O7JMQW5UTMvVCaUpoZsL1NsT3ILr0p+u6PnPKVgahydqbPSjU55QwL2gHSL+seM3HDkcVR
    /A4/6WuceTf1K5wrzYAFqSbu+5eU8QNDmdHHE4JQhAB2Sxsa7YGgM7CmvNq4Cnc8FOhKTi
    U9iXu9THQ/Hyajbi4FigHnnI5bEs5uOnP9nimrxn5FiWnYMxHw5/qMJcNnU5OWhl9cCMw3
    E4+JKMMyE1330XtzoXuxPkqwX0fckl03g8n2IGHHmZqMOqXEWUoCSeP3FhPJLTfCri+xdT
    o/MMKsTPbxs9AqQnhCYnRC/H2aPOj6vYAhe1s6Klnd5k4A5DeEbkEED3rWHzZVDOgCsR35
    jKL8Pfp0kyoCzEfAZubR8q5+1frIh5jH9LLJLZuYrGP+VvgC/kAKAS5WC+5w
X-ME-Proxy: <xmx:Uu0qa4cGiqIy6AsInLO4L4ybSEu3mCLOmFLBSKKC-oBUt54DMbEP6g>
    <xmx:Uu0qa4eXjq80sp4amGFN8v42SzwAp7rZvqP0ruwmNZmbHIRTgUGlCA>
    <xmx:Uu0qay0SnJVxZPJ-JCzY8VulyYZDaOPsHI3FVII8p4juz0jQOFIfRw>
    <xmx:Uu0qaw_-KKrAb5n6Y7zc9ApaM2jXJ3nq2szS621UgrX-S5b-A-NBDA>
    <xmx:U-0qa-3EuQNsZikOlWbzl7Oh08vnzobGtr-n5ds_aNKpvuuJL7QEnPpk>
Feedback-ID: i5cd146fc:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id AA7862160098; Tue, 22 Dec 2026 16:36:18 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: Aso6GkE_hhao
Date: Tue, 22 Dec 2026 13:35:57 -0800
From: "Inanna Malick" <inanna@recursion.wtf>
To: "Jamal Hadi Salim" <jhs@mojatatu.com>, "Jiri Pirko" <jiri@resnulli.us>,
 "David S. Miller" <davem@davemloft.net>,
 "Eric Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>,
 "Paolo Abeni" <pabeni@redhat.com>, "Willem de Bruijn" <willemb@google.com>
Cc: "Simon Horman" <horms@kernel.org>, "Davide Caratti" <dcaratti@redhat.com>,
 "Pedro Tammela" <pctammela@mojatatu.com>, netdev@vger.kernel.org
Message-Id: <0e693070-16fc-4dd6-ae2d-c8a2cc9f40b9@slotpi10m24>
Subject: [PATCH net v2] net/sched: act_nat: release goto_ch chain reference on kzalloc
 failure
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

In tcf_nat_init(), tcf_action_check_ctrlact() looks up or creates the
target chain and acquires a goto_ch reference via tcf_chain_get_by_act()
when parm->action specifies TC_ACT_GOTO_CHAIN.

If the subsequent kzalloc_obj(*nparm) allocation fails, tcf_nat_init()
jumps directly to release_idr: and returns -ENOMEM without calling
tcf_action_set_ctrlact() or dropping goto_ch, leaking the goto_ch chain
reference (and keeping the chain pinned on block->chain_list).

Add a put_chain: error label before release_idr: that calls
tcf_chain_put_by_act(goto_ch) when goto_ch is non-NULL, matching
tcf_simp_init() and tcf_mirred_init().

Discovered during an AI-assisted code review (Gemini and DeepSeek) of
TC action init error-unwind paths and confirmed by manual inspection
against tcf_simp_init() and tcf_mirred_init(). The kzalloc failure path
was not triggered at runtime; the fix was compile-tested only
(net/sched/act_nat.o with W=1).

Fixes: 7d12057b45fb ("net/sched: act_nat: transition to percpu stats and rcu")
Signed-off-by: Inanna Malick <inanna@recursion.wtf>
---
v2:
  - fix Fixes: tag to point to 7d12057b45fb (Davide Caratti)
v1: https://lore.kernel.org/netdev/241af61c-b1cb-4748-8d4b-9a27cf4ec000@slotpi10m24/

 net/sched/act_nat.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/net/sched/act_nat.c b/net/sched/act_nat.c
index a201979ac7..3c0739c35e 100644
--- a/net/sched/act_nat.c
+++ b/net/sched/act_nat.c
@@ -84,7 +84,7 @@ static int tcf_nat_init(struct net *net, struct nlattr *nla, struct nlattr *est,
 	nparm = kzalloc_obj(*nparm);
 	if (!nparm) {
 		err = -ENOMEM;
-		goto release_idr;
+		goto put_chain;
 	}
 
 	nparm->old_addr = parm->old_addr;
@@ -107,6 +107,9 @@ static int tcf_nat_init(struct net *net, struct nlattr *nla, struct nlattr *est,
 		kfree_rcu(oparm, rcu);
 
 	return ret;
+put_chain:
+	if (goto_ch)
+		tcf_chain_put_by_act(goto_ch);
 release_idr:
 	tcf_idr_release(*a, bind);
 	return err;
-- 
2.54.0
