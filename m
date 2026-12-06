Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796576792;
	b=DSjmcLNqObFoij/EZ6D37krEg5reYGytlk67I3MZC/kkbdqcQJ9v1TeSkpV9FS8WCAyz
	 XggpWJjjJtr6ff7B+tbWI2PbeG09JVwNFBNa4Eu3N9cMAOndKcNZfn2gHWll1lYWIa5H7
	 KOhF3ZFvpSW5cK8tjoYG1O9ROpM2Dr0wkcWWJugddJAB27ST/M+YCYb5XwLMaIrI6jwQq
	 Du8r95zvdHjvUHzS2J/BtIGpwioo0nNhtv8FuSeI/y1Lj3vzMAkGwczGFjF4viWme43wZ
	 ofUjZo0T1Yn9L+tL5I184D8ot3JtrBjBr3wxiczfa+UtvtZTy1jRqeHwo3+qvb36mlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796576792;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=fw/HBu6r5rjdMtHuR+SSV8+HkRxySqCWOROPQ0ZQHqM=;
	b=C4ELvLwojik2vLgdaI+q+KGxoLoEzRau+pyxjQXKcAWXUF12KH2pDx8zTmaFNv9RJnuq
	 EUMDyzGx+M4nONp+CfG+sECgQ9Y+kdHa2K4f6TC2NL4f0Q5mcZJVVoshzrJzGdEHkYM2A
	 2YO7A6EMIkQ4CcA0W2nXrZ438kyWw83X4GHiYunG7PR1FexvslnqDa33ChyzNeeh/4Qaw
	 ggoyfEi0ZWESPLLnB6Lyet2ihTJwA8WSPBM9U8Q9ZUZ0JI6MywwbI9ZEJFYVHwoDtSfbu
	 aqnl4M+aqoJdc8uvj8Jz0+ZQ4Ans36dAZpfbE2+X1HqdfH3vg6zTNaOyjifJFIvCahQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jasperhugo.com;
	spf=pass smtp.mailfrom=jasperhugo.com;
	dkim=pass header.d=jasperhugo.com header.i=@jasperhugo.com header.a=rsa-sha256 header.s=fm3 header.b=bIyTGrYd;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Cyh5yYqu;
	arc=none smtp.remote-ip=103.168.172.159
Received: from fhigh-a8-smtp.messagingengine.com (fhigh-a8-smtp.messagingengine.com [103.168.172.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0D46606A31F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 17:06:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0D46606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jasperhugo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jasperhugo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jasperhugo.com header.i=@jasperhugo.com header.a=rsa-sha256 header.s=fm3 header.b=bIyTGrYd;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Cyh5yYqu
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.phl.internal (Postfix) with ESMTP id C20CE14001B5
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 12:06:30 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Sun, 06 Dec 2026 12:06:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jasperhugo.com;
	 h=cc:cc:content-transfer-encoding:content-type:content-type
	:date:date:from:from:in-reply-to:in-reply-to:message-id
	:mime-version:references:reply-to:subject:subject:to:to; s=fm3;
	 t=1796576790; x=1796663190; bh=fw/HBu6r5rjdMtHuR+SSV8+HkRxySqCW
	OROPQ0ZQHqM=; b=bIyTGrYdBsoFxD9YTrWOdFxzp7eIfUjHoALtYmkkkAntYzSW
	8qlvgDwgAg9M7IXYXEyU2lXaFDDezeptvo1tI5e+ASCiQkO8mBUutNuBiBG4na23
	F8Gm8fG1ppj9Ll+/clkexuijmu2q1Qzobar4YvF8hqnpsdKb+mJzLePjbzuoKD+Z
	4ZPxJIEsR3Pyp3OnN0yyo5a6fIMDocPJaKSCpPVqR58INtT5Mm5OFnnF2KIAVHz5
	6U5eDwzSWmlEhspIXNZsOWPdPgmaaQ+tgHqLRiUrTOlWvbl7H/0aNZLlaaiOjAzx
	XQeyScJbfEcOX6gD/6sNdzddrySYASgrqe8SVg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796576790; x=
	1796663190; bh=fw/HBu6r5rjdMtHuR+SSV8+HkRxySqCWOROPQ0ZQHqM=; b=C
	yh5yYquyV+GowdZz6nTOsfERoc7CH9bzTFpOy5uRDLWKecKZ/uV5i7Wb0FMUJd8Q
	TnYrjK8VAChWkhShxe9s/GVhpKzxFd+g7h/MbPelhDE45dHQL/yByfeN3jpxhKVm
	ZLpzObkJP8Kz5ryMNeWQDvMqOpRbylR7LIVQfM4GWK/wzCfsT2h7NtxWnPfPQy99
	L/buzgEZfri2PldO+13h9vLkfafVDADJOCLLENjtajCWDTiC6OmTxnyTCHMnx7Qn
	50bkeYflj9hRWMGceeKDq4B+VDKnotlEImp4qbCKgbOyew6aBaNEj8M1pbdRXNvu
	P/NTWsKdkfe0te5BfjTKg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=jasperhugo.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796576790; d=jasperhugo.com;
	mf=PGphc3BlckBqYXNwZXJodWdvLmNvbT4=;
	rt=PG5ldGRldkB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:T9pPrI80JYb49gZpe9SKvpVfg2MlQGjuRfPLNFBe1YyRlS6
	jCjg8ulSXVF/VkZQsopDcH32HstAJ+4mSmt78dDzMPHG6kedKPO1FeE+FLVRiY4N
	hlDG/4sZN5QOGLMICYcYgZ4SfphwC78J48Kk6A+f4eb++8AQUqLs5AWmYQozXDxh
	43i7VucMCox1287nNIKnPa860AOJg0+1wfgOc1yfmV8QcOFPApmM7hiSATugLFuz
	DuD0YvvSdYiPvBZZr5iSNbeS51l8fj9bYnFH1BzLFh7l/d2/9ckXqSu4y1pXKQRe
	KNOO+06/2cX3lOp0DMzAVCECxLXZW6WCNlN1P7Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:/bFg4zPgIed9v9jxLP/inNHiaTwCgZCiprQQBZKcSKo=:6EThcUen1tywsLa9JN6V6JbLBO3cKlT92lDXM0OmaT8=;
X-ME-Sender: <xms:FpYVa3sv0AFNV7raOV7c2ni2spieMbh0DsAUAgSsH_2untgAuCYudw>
    <xme:FpYVa2YCi2fU-OgYC9bkgLrnmQTwhPKVK7McyMxN-0CY8dky8iQFDLl5YUAm9CfET
    lvErV60kz25WoRQSPjSIJjyYHWneAdsUEndwqEREJkH5Hit31BR_Zc>
X-ME-Received: <xmr:FpYVayUnJo5WnCtq1aFiWLQIf0FRbpr6Dufn3qk5zSmn_Yezajo7DhJhZIs1L4lGDvSiDJp7YQ>
X-ME-Proxy-Cause: dmFkZTFL6EKr5b04/6uNj7mtw7S3tymzBDpbezb8H6vocVfAxLw9FLsSjekVsnOgbgg3me
    o2ZValQrEHTYpT/oVKP7UeCbcgv1Crn6EX1b32WPnIX9CO2pRJgyP2P0JfT7hfvV02D7QB
    GK26QZ36QoqSr+QFMBkSgb8jrWP2YhgiOuWruHz6W7iIwFbaOQFOz7VeoF+VoPOLNuQ5S8
    WQpFLdr9UM3Gq3z7HRobaaW/q4pb2CKpjBw2fpJ6EY00WnTwrEP+b5Hp6hEU8sPR+EiwIA
    XQ/jusu0ZV1qlDW6GrALaLBtFlxIcsFNPWGm0XGHuiHRdwWkPrYseL/t3YQA+egVdnIfZe
    y5W2ofTf/KB3lGSx41jFZejm0dVktHw31p8NPj7eD343yFBVkBgrGluz5xFAhBq4QYoyLE
    pSUU3cYOMYIuydJMW+wQDU+D3hyOagSpxkrTkgo4LzAik2PRgWzxCSYj+vMgjz66/F3Kq8
    VAtpCPw8pmCnxGgMtECteMQ+GI4eJAeesQF0MHKksY1Om1EZiNyS14pbU+sRJ18WA9AcrW
    gw4RL5ZRJ0fRwEJ9+47O5cgBIjHPyppjUaEo23vEkIZ424H8iiO4HWKl3w0EbHdkW1rf0+
    JLnWSujXH5Nzo6+nXMfMbmaXqBIWshvdgjr7E7+KgMMCSTozS+gFviGBrB8g
X-ME-Proxy: <xmx:FpYVay7UHZds_3oruhhd0IwNCf-mXbhW_y4276NalAitAaBoOYYEqA>
    <xmx:FpYVa1heUX51lEk_JH2SlUnV3ZnBYBSDZjepWRcbor0N_nrd1pWKEg>
    <xmx:FpYVaxczWt4LovnWheVctLBnWkkGA7gIW8W55tHlSbjvLlvrAQwh8w>
    <xmx:FpYVaydzAPbqdMdp45l-xvAaZfulatDuKg2N-UL-3wOR2h3avdfSYg>
    <xmx:FpYVa6ryo_xsPMMlPXqWoFqx85P-nvQYRE7q5z0BAIbh9zCFGEmI_TXq>
Feedback-ID: i5b6648ee:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 6 Dec 2026 12:06:29 -0500 (EST)
From: Jasper Hugo <jasper@jasperhugo.com>
To: da@citrus-it.co.uk
Cc: netdev@vger.kernel.org
Subject: Re: [BUG] xfrm: iptfs: reassembled inner packets end with the outer frame's Ethernet header (virtio-net, 7.0 to 7.4-rc5)
Date: Sun,  6 Dec 2026 18:05:59 +0100
Message-ID: <20261206170559.53728-1-jasper@jasperhugo.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <57705a2a-86ba-34b2-e4fe-925dd1a87e1d@citrus-it.co.uk>
References: <7d11f88c-64d5-8790-8911-0f8544503e71@citrus-it.co.uk> <57705a2a-86ba-34b2-e4fe-925dd1a87e1d@citrus-it.co.uk>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit

A packet completed by a continuation may still reference the input
head, so reusing that head for the next inner packet can overwrite the
completed packet's payload when the MAC header is rebuilt. This patch
gives the next inner packet a separate writable head when it follows a
continuation. This fixes the corruption for me.

-jasper

Assisted-by: LLM

--- a/net/xfrm/xfrm_iptfs.c
+++ b/net/xfrm/xfrm_iptfs.c
@@ -950,7 +950,8 @@
 
 static bool __input_process_payload(struct xfrm_state *x, u32 data,
 				    struct skb_seq_state *skbseq,
-				    struct list_head *sublist)
+				    struct list_head *sublist,
+				    bool can_reuse_head)
 {
 	u8 hbytes[sizeof(struct ipv6hdr)];
 	struct iptfs_skb_frag_walk _fragwalk;
@@ -1064,7 +1065,8 @@
 			if (skb_has_frag_list(skb)) {
 				defer = skb;
 				skb = NULL;
-			} else if (data + iphlen <= skb_headlen(skb) &&
+			} else if (can_reuse_head &&
+				   data + iphlen <= skb_headlen(skb) &&
 				   /* make sure our header is 32-bit aligned? */
 				   /* ((uintptr_t)(skb->data + data) & 0x3) == 0 && */
 				   skb_tailroom(skb) + tail - data >= iplen) {
@@ -1293,8 +1295,10 @@
 		spin_unlock(&xtfs->drop_lock);
 	}
 
-	/* New packets */
-	consumed = __input_process_payload(x, data, &skbseq, &sublist);
+	/* A preceding continuation may still reference the input head.
+	 * Give subsequent inner packets independent writable headroom.
+	 */
+	consumed = __input_process_payload(x, data, &skbseq, &sublist, !blkoff);
 done:
 	if (!consumed) {
 		skb = skbseq.root_skb;
