Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797083661;
	b=V9M8ki7C+z/fO1bvLR5G+pveG8g8ppWXgZdWXl3GncnPEhd570nnMk0dOnR78pQI8jOy
	 h+RV71epufSK1daOMHENCru9Zb5O3J/Aj2O+0d/XJGzG2XLvKfxNTJlzuaSGH7+Er+qxd
	 y0Fix9YOkoE4eJp+uURPure5ovTEBQ5FbDKwcpxGG2WF2Z8xy9qep6ysG/ZB4QtB8wDPR
	 FmwxdQTVOjolOykFLjmk0+C7gMeoYNCBj9NrnVPFP4KDT9MO0x5lAKjeRtKvo6kW67094
	 q1GqP79cvdPREDLjl3rXYKR4BlmBSctrfTS7CUTAdirT/vZpV3t7SoZpRdti+XIqQRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797083661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4KXJxyOaOsSs73HaDPqwIFW9qVB+2uykprCij0iY1MM=;
	b=5gzgz6Tc+z1THn16nW/7rVPdsacvuhDYXSqYJOj3KbJnVb57sQ2N9Co7zdid+pPNrdaw
	 znprZCKt1weHA7DM/Wsp9/t2ORsp4lb5fYJtvUKekVWh8EY+Y5lFO1oxQR0/Dhqm5XAn/
	 RO+pofyFHK/nMnMVI7BBF31xpV8Dq6ICDGXuBsAT0lY/e0IZJPZc69DI9OsSU/85AT7Mm
	 4JuZtUwBCFQAvOqiRkJQOPMOC3RpT/jHQPWXEGLi+xZXnTkxSWk6L6UEnxJh5Q4HLMyEK
	 k5dPogcHlkEYXUOiWZjglGRuBBBu6Yed0EbMzdfSju5DE+3DUaZZO7pGHWv6lhQyMCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HVjjDH5D;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E96ED606A325
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 13:54:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E96ED606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HVjjDH5D
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso1056971f8f.2
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 05:54:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797083659; x=1797688459; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4KXJxyOaOsSs73HaDPqwIFW9qVB+2uykprCij0iY1MM=;
        b=HVjjDH5DlaP6OYnlL66+HwygrdXKQoIJgsLC03mqx7+HzlT4hcNxetBfnQKifAn/5G
         0xzlZ2m0we+VLgiNFb+J7mjXT7IOlh143I/j9QmuezkxmREjNiEbj1oBH6KmglKp0Agf
         0X6BOKNWyhY7kM6W3FMwavIdAOsKitoKldI/n02CIHl47pLxsDHY3217uOqqUQdt+2AJ
         XiujznDzAW+zqNzTDc+vxXpPah413pooiPc3IF7QQ5E5qeEuhriNf+tZtZYsS193pnPE
         yA9KLa44Dp3LA6BSGPo2US02KSPCTddJcWS0vFYKK65J5bzsxDDn+sNOK+zI1yvNtsJP
         e3TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797083659; x=1797688459;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4KXJxyOaOsSs73HaDPqwIFW9qVB+2uykprCij0iY1MM=;
        b=OAnRZorX3HkeAC/JJVY1nV8THEvzGI0iNkxwgtHgkH2vjvCjlzSqRaMxyTRIAnFsPt
         KNTYK7ExC8LbV8HeTgoRqOZP2xpsOYkj7bQfAkkTFEr/xeXg1zQ2bjm0D8gQG3p4PR1o
         nJvj/2rvvl3LR68b+wvtR49yDJWAZMgT49BlhLpMrkSIKqnfqqr3izVor67t7VfJ1hLs
         tz4LkE0Q+82hTg/T4Vp9d3881KN6MpYe+YyeyB1PdJE14BWWX9mEYAm+y3QGif6OIGfz
         lKVfu6g4Twa3PiBhssxUe6V7fPxwTNYB+vEGHaSr80jQfsdzucbKRM7psKrYWEdy9ET4
         xLUQ==
X-Gm-Message-State: APuU4Z/J7BZrAx6cnK93edUSLSteSnl32V1SOs5SaGA35qdqh6XIt7CJ
	ZtHMkIpQi5LpNaJiy24mjVNvudsJmA7rczcFhZ5cTESiYN8j8zLWRmKJKzIrCPr9
X-Gm-Gg: AZFdTZcwM9tsvMVSmB00HGelYb+afjTgQfvZZRZg9XyB9cb2/3BhN6SndxGeHD2HunV
	y5cEb33d7CYR4iDA8s5zexp9gAeAbxZ2loAZDRs+Mrp0Wag8c8AyTTqGRYOj2CtiVf+5wj4Qxi0
	OidiK8q0GntNQ1oHuQveFZbeWz4USg+epU467X4W6txRh8x618j6eUc31SbvGBLMoVaI8hNIpXE
	tLwPqvmweho6d5gGxqnWTM7kpHHgBWkE2CPux5+GKXydGeQUNXjjLkJJAu5Eo0O0owQmnI5+/4N
	Bpe5psazNswu6A+t8yb+FYIi6vsdieYgDHT+qklZXyLaVQ0abQv1zfyryoaHPPeB26cZVyBSgKQ
	2UHMkovDrGymI2uswUtiyLfhM+uzYIZ2E1sSPZPRWDxJqqRF4XUBhpOsJHTf4Nvf0VDxK2o57Le
	kowHgrK93GWrk30PjmHVAiULX71+GDKzsVPGr8P3fcJmsPOZXyeG/DbTQYda1lwmlTWbZns18J5
	js1M70jlQUYldA05+T5oxUVwbDA0T5db8JLZov363wjhhTW5IfmgcyTTiTdgF2RCoadea7iDUBC
	pm528zWSGeuZG/QkA7Raw+lh7b8JETx2DCiu+BvIy/owCtUKV31u85dubA==
X-Received: by 2002:a05:600c:3111:b0:4b0:a307:46f8 with SMTP id 5b1f17b1804b1-4bc34d3e220mr32263355e9.10.1797083659324;
        Sat, 12 Dec 2026 05:54:19 -0800 (PST)
Received: from ubuntu.home ([2a02:a03f:a75e:9a00:55a6:84c7:14c1:2068])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a79e417sm100643295e9.11.2026.12.12.05.54.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 05:54:19 -0800 (PST)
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
Subject: [PATCH net v2 1/2] ioam6: drop the packet if no outer source address is available
Date: Sat, 12 Dec 2026 14:53:53 +0100
Message-Id: <20261212135354.6310-2-justin.iurman@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261212135354.6310-1-justin.iurman@gmail.com>
References: <20261212135354.6310-1-justin.iurman@gmail.com>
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
index e8be0d922f74..8f4f200b5af7 100644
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

