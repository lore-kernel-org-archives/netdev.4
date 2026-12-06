Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796576269;
	b=AC7CI2TfqrVJEkfLbxIr+O11nNW/gbE2OSTNWbKOsca1Yhmfjd6mNyemHyDvY0QFxzPA
	 +N2ceagzFTG1xPNLkctKoEUa6mcWXlY1eN9VPAMK7pf8CBrhrYPyulis4bRa4s8C/V1Qu
	 sfhG0TernHa/c7Sor9FHTGzYL3464wpLvWTg9QzbN/zLbPe4ZDG9tS6+1wU+/ajkDpdRt
	 IeUG3EjelwMNq4Ot9nKo/QY4SwBDYLxds/zzWQKQxVZ7Ev5mXeEHD+0xYvMnDNJN6Bgwa
	 dXSMCZq6OTtJ++8Hkut0URHZ/QIpLfbcq1LTOfe9J3S2HCOlhWL0Twwmo6RNJEkI8Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796576269;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vydGtmm4uRy0sHrSYQFv9N2q5w3wD/WWTojCgbf7CoI=;
	b=VLA/SwY6r//7vdcaK6DE2cy0UalcEIFNPMO72pH9e175QrPFqn+VbL/u44eUQuVZicS0
	 Gv9E3gnLdPndQp99+hlp2hSv2yTgZckVVfT+BcYdM6WOtZILApkqpyZIIMcip7nUK0QG1
	 vmBZD2rnsU3QCD/l2OUR4fBZSlf3Adl+sLOU+snZSYrj8Ag1oy6wKuPWZUsjOKdX31KeB
	 9p4N86G5IVWzBVL1wiuRvQt5DjqTgGeWkn0+AzfsuMt29zrKPALHXgpuRBjts9J/3CgzO
	 nCwq8DvXGQwprX8CgLYHQYJmHURhQdhIr+9zieXVLRiqerlNvrkTxMdQJ7uIpH+73ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=nprgaNCv;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A285606A69A
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 16:57:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A285606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=nprgaNCv
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6bc4867022dso2755366a12.1
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 08:57:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796576266; x=1797181066; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vydGtmm4uRy0sHrSYQFv9N2q5w3wD/WWTojCgbf7CoI=;
        b=nprgaNCvait1/NaxKiurzskYiXvXqON2qF2I9UNHUyP524mgtHZKWNeDt04wO9FbDV
         tkDR3dTa87d8zQD2YTiQRezJgTIyq1Er434dkEO9ZvM9LgvwA/2eZMH7urqBpNunBIEj
         gS91aQnjDcSYNyHr8yPEz31ONCebxqfzuTrivjblYW9dojB3zTlHcSRMCSwZvk75w5IX
         sdEmtHB5n2gTMXb5fPtM97n4QU+XkPxlAebowlcpSOeMYu7DEpkLilhhRc/Y5SJLhUef
         rxdu9+psW92AWkNII+kXgHELJqScrdIRz1nVzOz7Ov0o6/yD4xYeiSTvuC2jOYh0Be+9
         D1oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796576266; x=1797181066;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vydGtmm4uRy0sHrSYQFv9N2q5w3wD/WWTojCgbf7CoI=;
        b=XPnQ3N8LNXB4fmp/47D7MsvZISJR250QDEWB87D+Qlwwdu2V7g5V8kgO8UEmatGT9U
         quMX/xP+8zfE8wOjnZJ4nRi5zG8uMkFvygI8gsLFiKUspnZN7tHGPZamkLV63V+oHlkr
         EBgV/7LOBxEp8kMtB+peT0uUr/6xCQPmqGlJLp+O8jZ+KlZfN5Vd4Kwb4lcyvzNfQ9SE
         N/myoBp9ciESUfUmMmCM10BzLiMrm3v3Hn9C2J5eUW3ZWaGYRR4/B56buq8RbD8OFSMj
         EnjqLLnzu65udF7ePJeceQRhMtRj1qjYOjVJLNzpqUnHiaU8TNYAN2YIMBuJ+vWG3V7y
         C/4w==
X-Gm-Message-State: AB4q+uGUWzs9ScVfj4sNBaAucQe65jnu5ixwyA2B7jRDL2U+4iuBPTTD
	Ymc6V5ZpKO3CPJxlqkXtHCPkoSCmjF0pb+UlYE5PgXAouDvC50yvWaSkR2XFPBwXZe9p0PkeiTQ
	D1uciqcWL
X-Gm-Gg: AZFdTZcsfMI2G1i/CN6IMc+w1YJRiaBJyJaIrqHWtpwnmHxBbXV9LXvrSJdlnzN/wSD
	CTO/H3Qhx6zxxyzWrzvOq4Ux/AagXr6ZrzaWmvBrKTd5XnoHvoH31oLHFn/lT06vCnCda+TTbw5
	iYf05+gdkl7Fmm/29S+ZlYSUdGqikr8QLCsZaO0lRjcRl/BkOEbErtp/9zeyAijc8kaUWDGCZga
	gRW3o0u5EG2Hwr4SHDK6JPEPP10cfYNln7iHt2CYtu8R/YjBOpiECWj6qa9tT9qDd6GlZ8r+o/X
	P90tQ8i+2vNbZWBOaFSeKUEcBzvSQEeIAc5WlQ8rvTghzObUdtKdF1od+mWnZem6FQhySepIbff
	oypP92h4zgEbaOJ9eUBwTn5Mi1s+OL6Q2g5EO/oGEg+6KIb6UmURBcQ0AGFaoFuXKhP0nnBISal
	NGoIQtqjWSMw3xGtAdSBOQ6eue7o4D8L07kEZWA/ZwWZ0pTKuPRQOrxnX2muusbKkMvGCmA6kkO
	5d7SMatLieQ1NXvVYmJdbxyCCYWPijoGiLbT9qdABpWX57uEjutF938TPdTjYbCvUAeE4y4Gaie
	Za4liKVX6XyfsW2loEsMUR0klW1m+g7hEBIvZb1fAIJ3UzWtTUjTZm0eLctGI+WpTgEhY6pgXNS
	Ej6WSRRxAKgLbcO134B80/SST1mZa/07Ot0sa7k0Lif68yus9uFoapQIyxNw6LhGL/PLxK5xhC7
	goVMY1oVNqM4wqOkc7sd75LSJO3cRZP/MbIkVQab85fsfzgPTpbZ1okPGkmx/txZMMgp5JlS25S
	6ZLQwG7zt1WeW0VziAAdCbGlabFSu9l8ZctSxoHx9/1lKirIeDQO7WcIZaqXylXdKnwaOGuE16q
	+jhlktrgliZsjwGRcfOB7befOET1G+2Dvs9KnecQqbA=
X-Received: by 2002:a05:6402:4501:b0:6b3:baae:fd29 with SMTP id 4fb4d7f45d1cf-6bcc1837ac9mr5136795a12.23.1796576266447;
        Sun, 06 Dec 2026 08:57:46 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbeb3572sm2475166a12.2.2026.12.06.08.57.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:57:45 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	andrew+netdev@lunn.ch,
	dsahern@kernel.org,
	idosch@nvidia.com,
	ncardwell@google.com,
	kuniyu@google.com,
	steffen.klassert@secunet.com,
	herbert@gondor.apana.org.au,
	ecree.xilinx@gmail.com,
	andy.moreton@amd.com,
	alex.austin@amd.com,
	linux-net-drivers@amd.com,
	saeedm@nvidia.com,
	tariqt@nvidia.com,
	mbloch@nvidia.com,
	leon@kernel.org,
	linux-rdma@vger.kernel.org,
	alexei.starovoitov@gmail.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	izaiahsun@gmail.com,
	zirajs7@gmail.com,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	shuah@kernel.org,
	bpf@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v6 1/3] xfrm: unclone the header before the offload path sets SKB_GSO_ESP
Date: Sun,  6 Dec 2026 17:57:40 +0100
Message-ID: <20261206165742.2696132-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206165742.2696132-1-julius@bairaktaris.de>
References: <20261206165742.2696132-1-julius@bairaktaris.de>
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

xfrm_output() ORs SKB_GSO_ESP into skb_shinfo(skb)->gso_type of a GSO
packet it hands to an ESP offload device, without making the shared
info its own first. A packet that reaches it header-cloned shares that
info with the clone: an xfrm interface advertises NETIF_F_GSO_SOFTWARE,
so a GSO packet routed into it is cloned by dev_queue_xmit_nit() for a
packet socket on the interface before xfrmi_xmit() passes it on to
xfrm_output(), and the clone queued on the socket then carries the ESP
flag of a header it does not have.

Unclone the header of a GSO packet first, as iptunnel_handle_offloads()
does before it changes gso_type. The write goes back to commit
d77e38e612a0 ("xfrm: Add an IPsec hardware offloading API").

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v6: new (Sashiko on v5 1/2).
 net/xfrm/xfrm_output.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/net/xfrm/xfrm_output.c b/net/xfrm/xfrm_output.c
index 60ffe9549c094..f4419ff8dda03 100644
--- a/net/xfrm/xfrm_output.c
+++ b/net/xfrm/xfrm_output.c
@@ -796,6 +796,13 @@ int xfrm_output(struct sock *sk, struct sk_buff *skb)
 	if (xfrm_dev_offload_ok(skb, x)) {
 		struct sec_path *sp;
 
+		/* SKB_GSO_ESP goes into the shared info */
+		if (skb_is_gso(skb)) {
+			err = skb_header_unclone(skb, GFP_ATOMIC);
+			if (err)
+				goto error;
+		}
+
 		sp = secpath_set(skb);
 		if (!sp) {
 			XFRM_INC_STATS(net, LINUX_MIB_XFRMOUTERROR);
-- 
2.53.0

