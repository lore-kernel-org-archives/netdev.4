Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797610142;
	b=OYaR0KmGv6UVKM9fu/PomSQrEe2wZFcw8mZc8EEnedO0HaNfIz8F0sCtCvBVEEEZOVYu
	 UgawFSZCYlIm2+NOxtHj2PnwUrLd6BeDfuL9uicIRldxoVDh8diGdYZ9GmM5ApwFXuKhw
	 Sht1cITcsrnXYYPQBxmBKdYEp5Bpmbv1uigji2RD+z+9D6u+RbrnvCIKFJpEFfNSErMFe
	 hPjekR5eoZWSa+64es52G99TsGyeXKIDEfsmisG6fSlWqGpK42fVbj8nvInYKGMo7IjbW
	 d/VXs24OWHHsy68FXKEtwc09MNQWU75xyP7uI1BgppEOVkB0rx0N0qt/jGxs3ZZPQGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610142;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kgbo1rDyC16RLHdqrFUFDfq5W6mqdEDiYCx/BeFofA0=;
	b=q8tz/4NnHzQCDD25VloCeiKSX5Jhj9M8h1ym/DVoqt4eOIprU0oZe2d/rAtUJWOsz8JH
	 yJLhlA7MbvUePP++y9Cvl6uBVdWPy/I436Olj3s0NZE6/hnzhZI4Uz/R6UtDg/to42dHx
	 yhlldTLgsWTieuFPBqLXN2XKMQQ8ZHGTPGaPFpSMg0YYF3zzjOpbtN1tUyBoCpJgtpExE
	 OrluYwrsk8bf5S/b1qDhiLc8uS+gIBhiFWrY6xWZgPqRJ+JpEcGYV0Ud/o4pN3UsrcupY
	 7+7MUI5VpKTmgIzwUJ92uU199lM9u8iTzhqwrqIeP0z2ehdGQN5cZhSjGvMNwRWTmjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U6pzOTk4;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25543606A32F
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 16:09:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25543606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U6pzOTk4
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc3442ac14so12640805e9.0
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 08:09:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797610140; x=1798214940; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kgbo1rDyC16RLHdqrFUFDfq5W6mqdEDiYCx/BeFofA0=;
        b=U6pzOTk4wri7mVDfQCIsbEx4U5THgaXucTEVYD1F4H5I2XUAW7f1JsAeiC+u6wbYBA
         +bDU1kGw5cA9VirbnO63bULgw7Vqi33QajMsmRWNGRWbYc2kb3tEQB7gn8jMI9ngZu21
         D0ILiGq3vdofrsgs0KNU1ruNrELSJRqiKDxKtt72uxO2OOGrsSoR9Lf8+eTRkriEmLau
         3wrKFUoZR0yxAr7iLcVLE4f9y1cqRBwvpbonTxMzWYUmL+9+Tfq0g2ExU7qNUCbNKYzm
         BVN1SLeMXuPBpVvKeLA/xr12LzVpRPPdOQG1eG6Xv13Ful3sQ44CoT658vA4Oug9FvDl
         4Aag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797610140; x=1798214940;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kgbo1rDyC16RLHdqrFUFDfq5W6mqdEDiYCx/BeFofA0=;
        b=SsfsXGok9l9Zl3oebNvyPjQUJQu2//IQOnYhQWrNwHVQwwop2WxKB3c/e+DoUujLVP
         tor9kXTk6bdEFv6Hd0cAKkrQJDPbxfUUV3E8EsKPYNngZoXYuYdrF5oeUHs5dIuQfw+d
         Ma/KxRSlRB2i8Sgf/1L5okvSYn0o3MkZ7lgKna7KEnJYcdLFeZGibms3gCxUPYHQkRD5
         L9Jf7ktNtKqy3A4ZBGp4jf74R3C0OlsbPctYOHf1GMpcYPOtl+JV79IiEa4vy2AwkHpm
         cYPBhs9WEwm7R0q52SHccMm9RwzvwFBNudcRU5VV2Wz4NZbRhV1AXYPS0rlDPPMR9Xi/
         PDrg==
X-Gm-Message-State: AB4q+uGpFZAIuQFgC5VUYBE7hfbSN3t8boZNA4qmhLlGCa5CafqzYAL7
	xclcuj0JtzbwZ0+WTDveZTyOHAcmKuEr7hzgfaLSSAxEsL1CZcsvDjRfB/2CPQ==
X-Gm-Gg: AZFdTZdOdmuZ1nulxNB0pABECF9/M2VsDBCt0xy2/UtdDgJIgqA5q7z9Z9Sf3a63cdW
	AkGL5lKLiVMiXpb9gmd4mOCo036Yb2BzKBX0OQ5dbAMbiGw9vh8iz4GDeQVtyx9nkGKY2Ax7Hw6
	tu2d9qRW3ss+7HlAeA6PTu84i46IrsreI1p3dfbC5wNAlFcZ8mhIgXjAN4kleLDZs9Lrdr7MxgG
	YPYejV/Y4R11gD7URAbbU+Q34tCziwLYhQwkcHGzZMfDYgHDjvXy/aqJ8p6hVVZ3dAS1PbqslGp
	Tokb9TYuY4/vd2pC2e+Sur+brSyJ9VIJ70tKGD+sOZii2bTQwtKnFA8J7acsRrE+orhsF3Jv6ZI
	z27fhOFV2E5FLfkHlLkMWgBzs3OAQMwhviuqaUwVv6c5n152Il3fekMst32K8BMVB/Rce9PjNX/
	7AaXM6hIGHkR3EwIZdgiyOVa0wVjmIsgWucz6EsTgbV27i9XoFkMlg3yDSfTZmolLjh6ccnKLJj
	H20A0mIFqsBoC0epRmVqSSpms0bkQpzOYcjxFVx251tmtkoxwdwRBXSCsqFA9w7R560NPgSBtVp
	CoFPyCf6ARw2oAS7ntcQjhxfHQf6eGui7EhDZKpDOFr5yeB+dAcycsRR/NM/UsXk7g4hbo+teCV
	W4sA=
X-Received: by 2002:a05:600c:5252:b0:4bd:83e3:2db4 with SMTP id 5b1f17b1804b1-4bda5f5c76cmr47767595e9.18.1797610140532;
        Fri, 18 Dec 2026 08:09:00 -0800 (PST)
Received: from ubuntu.home ([2a02:a03f:a75e:9a00:857c:16e9:3771:5b9f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e6c73sm21885930f8f.53.2026.12.18.08.08.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:09:00 -0800 (PST)
From: Justin Iurman <justin.iurman@gmail.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	andrea.mayer@uniroma2.it,
	justin.iurman@gmail.com,
	liuhangbin@kylinos.cn
Subject: [PATCH net v3 1/2] ioam6: drop the packet if no outer source address is available
Date: Fri, 18 Dec 2026 17:08:49 +0100
Message-Id: <20261218160850.12793-2-justin.iurman@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218160850.12793-1-justin.iurman@gmail.com>
References: <20261218160850.12793-1-justin.iurman@gmail.com>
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

When no tunnel source is configured, ioam6_do_encap() ignores the
return value of ipv6_dev_get_saddr(). On failure, the outer header
keeps the source address copied from the inner header, so the packet
is sent with an address that may not belong to this node.

Drop the packet instead. As a result, a local sender now gets
-EADDRNOTAVAIL from sendmsg() in that case, where the send used to
succeed.

Fixes: 8cb3bf8bff3c ("ipv6: ioam: Add support for the ip6ip6 encapsulation")
Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
Signed-off-by: Justin Iurman <justin.iurman@gmail.com>
---
 net/ipv6/ioam6_iptunnel.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/net/ipv6/ioam6_iptunnel.c b/net/ipv6/ioam6_iptunnel.c
index 9363c3e86cb0..e8a9e86f91e8 100644
--- a/net/ipv6/ioam6_iptunnel.c
+++ b/net/ipv6/ioam6_iptunnel.c
@@ -328,11 +328,14 @@ static int ioam6_do_encap(struct net *net, struct sk_buff *skb,
 	hdr->payload_len = cpu_to_be16(skb->len - sizeof(*hdr));
 	hdr->daddr = *tundst;
 
-	if (has_tunsrc)
+	if (has_tunsrc) {
 		memcpy(&hdr->saddr, tunsrc, sizeof(*tunsrc));
-	else
-		ipv6_dev_get_saddr(net, dst_dev(dst), &hdr->daddr,
-				   IPV6_PREFER_SRC_PUBLIC, &hdr->saddr);
+	} else {
+		err = ipv6_dev_get_saddr(net, dst_dev(dst), &hdr->daddr,
+					 IPV6_PREFER_SRC_PUBLIC, &hdr->saddr);
+		if (unlikely(err))
+			return err;
+	}
 
 	skb_postpush_rcsum(skb, hdr, len);
 
-- 
2.34.1

