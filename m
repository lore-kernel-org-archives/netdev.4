Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797878602;
	b=TtgaL9HZYF79NnLmsjs9vhOJj76RYigfDHMds8TcnYi59ZkML0xCidFSkR0Vc5LGB1cr
	 XTB5qpFsSxNxFEF4qZCYPJ6YierUtm1GrmstT3yvLPHwPsix2EE8sihfa4S6MaOqxeGHs
	 +VCowgxmrjZV90iF/T/4wAQi/SBYSwaDhDffL5X3Cro4I2sNsQJmLWlGxIMsP1Q+udrri
	 K4CrYrjmOpDUb24UjOYU4qw1qdPA1ujQ2NAMqcaO/xfXHvHMDON2fy4phm4QPineqFSyG
	 benSUDLITpLrRYkRVb2myCDSWyPTU9BtOq6lcsegYj3xda6ELfaCHw2v9AZ88TozjSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797878602;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=ddpjKo08mddGYq3IOUUmpTUHQ/SvmAutsUpM+qjhyf8=;
	b=tuwyVQEqZH2MTVpirki/G4+FEQIifS1K7KVqcs1WEro98h90ycEuVnuP2/DxPQKfAW69
	 BDTnkUMrShl6M+GkU2KeHD8PVn9Iao5WfBJR1HvNdfQdbdw60nYiNjNBaWSmepPkLcZuo
	 tfMT3JhSuMlzKtp8gISp4b0ej/1vDrI38T0SICzP8oYzGrz/RheoQ8pROnINWUeBSfytu
	 mI1atnnz8xCppJ4k5XchL8IZoqqKGdLC/J22fSFQqyeya9cXYaKGOarzeJAuAprDT17ws
	 jxhqkO4XiGRp+02iiEaOTPnyBsOxl4BVNv0nqPDNPAATX4muzWygA+f9mHmmOCgetAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=recursion.wtf;
	spf=pass smtp.mailfrom=recursion.wtf;
	dkim=pass header.d=recursion.wtf header.i=@recursion.wtf header.a=rsa-sha256 header.s=fm2 header.b=aL9BkBCc;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=gveA9dmF;
	arc=none smtp.remote-ip=202.12.124.146
Received: from fout-b3-smtp.messagingengine.com (fout-b3-smtp.messagingengine.com [202.12.124.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98A06606B9A0
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 18:43:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98A06606B9A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=recursion.wtf
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=recursion.wtf
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=recursion.wtf header.i=@recursion.wtf header.a=rsa-sha256 header.s=fm2 header.b=aL9BkBCc;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=gveA9dmF
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.stl.internal (Postfix) with ESMTP id DA8AB1D0013B
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 13:43:20 -0500 (EST)
Received: from phl-imap-10 ([10.202.2.85])
  by phl-compute-02.internal (MEProxy); Mon, 21 Dec 2026 13:43:20 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=recursion.wtf;
	 h=cc:cc:content-transfer-encoding:content-type:content-type
	:date:date:from:from:in-reply-to:message-id:mime-version
	:reply-to:subject:subject:to:to; s=fm2; t=1797878598; x=
	1797964998; bh=ddpjKo08mddGYq3IOUUmpTUHQ/SvmAutsUpM+qjhyf8=; b=a
	L9BkBCcb3V1ryWrATci6DQugUVWr3iQ84xqfhrsJldlAbn5TjoihMymz83EqRDeQ
	tljKubo78v5ctAVN5nA6B8SxU3m866E2JH65mKjzKjxUoE4Q7FkqhqRY6NYiR5vC
	bxQnyWFpNsO2LRmSwV1LzBIYRLbG0JTu6FAbM2RTiTa1v4fFWhGQl7hHhSyKSQy6
	5H7jw4BepSWD2MyP/OfIXBou+45EqgjqGgP1V2Cb5LcJ3A+htPNPbIJgoSd6EV9g
	sOi7c15lfFTd3oqjGR9WQnVBlrlXGzfdB3NdBoG23tr5+M9D8OCYoaInCxVGeI/i
	ZbMObRS/As/ssjOIGTTvg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1797878598; x=1797964998; bh=ddpjKo08mddGYq3IOUUmpTUHQ/Sv
	mAutsUpM+qjhyf8=; b=gveA9dmF2QJXbNW9/fJnMhojkE8pk6HHi+hDAO9Dk3w0
	xFED/LxhaW4H5ijfcZs13N5erHtwzVQSWAtmGJkvAIeaow4tGZ7YpMHco/w32jmk
	dvrc3ZSDLJFYh3TdygDFIM3QFtSHdkpEbQm8gXvqb6wsjnyfh83jntXHeJfjBoAE
	VVFOznGlp9uj49MklhdHLwvYmeeImM/xsxtLfpr+NtWWqlYJPGi4Z6Yoi68jVAi2
	yvNMTtxl+/UhJpfIlfKwYwXitZQyxKErMqoHbEuuaq/2mN+4XzXJaQRV5yCRPu1C
	TjENJvbMNJp8T5zNJASEBI7j81imroz0f81hZWaPYA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=recursion.wtf a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797878598; d=recursion.wtf;
	mf=PGluYW5uYUByZWN1cnNpb24ud3RmPg==;
	rt=PG5ldGRldkB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:JEAg4/h3M46TQXFJKnkJgRnIjZ1fW+rG0cY4loO1OG7Us0i
	BEneKipAwVsFjf3FH+dwALNtyB7Tun8BHf4FbJqZDDlcq7m/+czOoJ5VSvzz3hOt
	SXYppT8JbnvIs3jpygP4xif2d/yOYsZmCoLLM81xYHNz/2/LH82qgm2hh0xLvSVX
	qMZjA4nl5yNE+A0MO6zSAl3/7evlwBCKs7vQ4K+u7pmILyCxszYVAZn4EWtTza49
	Rab52z+LPIOLTVyEsKAR0ZlLbljFcviAQFCuBX6MZ19g9f/646Cpr9Vj8AVBIWgm
	l0X+kAZckxX3f/am+AlpHvuFiU8KGYkRKj5KQZQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:gzYt4PzYCz2kfZeRaMmhfuxw8Mpt3PNJ9cEiCd68Fic=:mDZFbhhl26ZDYyG7ErNi3ADUtnoKZZmaQReoM6LRtmo=;
X-ME-Sender: <xms:RnMpazYHsaFrd7uEjO8Bk8JkPKA3W9yIzrmcEXEP2OZ6tVBpcMWpIQ>
    <xme:RnMpa9NpMTpyb2lRmvDmJ0Iv0eH0tZ0SqoWwKIJRND2mcJO0CxiE2h-FG33aKtCRV
    lihaeOgIyE-A1gxY4SP4gACeGLo67UItKbJkLzhhBJ_J4v0QPHnsjzl>
X-ME-Proxy-Cause: dmFkZTFlPn3gBMqW7Zi2Ora9rgdhgpG2Z/lCL9B9IyiMEgWjUrrc52Yn58ZpoqLz2qB1BT
    XvZTHAcWcuz1ZRHBUpkx9LVmrb88qxAWk8BzkeX5IBRrpyNq0B5frU0wzvrbOKvOwmNiO2
    4LOTAATEEa2mD5pv2pAP+U/CpmpUkzZxibPYBWxTcDzhEkrheZm3Rr7YWNCZDQtcxOHyYo
    D7BW9/MjyrBeI6Q8ceZbQdPbQxVFwAGIQSMOFj3pGoKti0d0JpPUeIqU0nHPsAhmkSepsL
    DCK2mzJjCjXEKputjqNogxqDjUrcWQVU7sE1VOkCmTYMrpfNYFdtaGRLRCfPJmj7+YEkrk
    0H98hQgwyzCmQvY1EDlPnAklPYhJA3E0p6AfWtIjEOh4pzo2M0sVVWUpPYWcx3VUwFRpu0
    cHG+2CcLmRDT586i5uc+i4iHbAnBfFlyxOcQQctm9md9FtsItmYXqoBDUzsFwGlDzZ8PxS
    Eq2IxqBzzGpyWwndZDNul2oV7dtWDsvl9JqyK1QR9lRI+D6hEbvLHgyvP+ERg/OFt1gEos
    N1DUUG9wzZenRJBSKuPmMSyBLjUTPBByMuUv7QvdN1q3Q3UHmsHQZMQtp09f1ySMmCTq+v
    oVD34rZ+ABOiqWVLsCMYe7WUSsGRsioavc5DlEua1IpJEzv/x6UDV4Qg9mqw
X-ME-Proxy: <xmx:RnMpa69K1SfAeV3VJjTxuq5weZCWnECvv6OtQuNl5SKTbyzHj3vSLQ>
    <xmx:RnMpa4HeW46ymsLsBu1CZQiyHK15ett--cyCcR11NpzHS8rGoO-LLg>
    <xmx:RnMpa3Ua9PzCpXpvPZAXbNQIBOobrXHp4Uv7QOFJv6IBumetZVSD_Q>
    <xmx:RnMpa8_KUHFRfEPQUHoJnjF_bXxCbI7Xqru3hKzE25wV_yEIM2sLcA>
    <xmx:RnMpaxHnVG59dvf4uLtsZ20p7g5qgQGquUZvI1tZ9BTRPcp2QmzVPyWm>
Feedback-ID: i5cd146fc:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 3B051216008A; Mon, 21 Dec 2026 13:43:18 -0500 (EST)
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
X-ThreadId: AHWGN8wB66Vs
Date: Mon, 21 Dec 2026 10:42:58 -0800
From: "Inanna Malick" <inanna@recursion.wtf>
To: "Jamal Hadi Salim" <jhs@mojatatu.com>, "Jiri Pirko" <jiri@resnulli.us>,
 "David S. Miller" <davem@davemloft.net>,
 "Eric Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>,
 "Paolo Abeni" <pabeni@redhat.com>, "Willem de Bruijn" <willemb@google.com>
Cc: "Simon Horman" <horms@kernel.org>, "Davide Caratti" <dcaratti@redhat.com>,
 netdev@vger.kernel.org
Message-Id: <241af61c-b1cb-4748-8d4b-9a27cf4ec000@slotpi10m24>
Subject: [PATCH net] net/sched: act_nat: release goto_ch chain reference on kzalloc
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

Fixes: 1e45d043a8bb ("net/sched: act_nat: validate the control action inside init()")
---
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
