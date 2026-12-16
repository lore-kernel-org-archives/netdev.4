Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447392;
	b=wzoJ9king0pbeqaak2zPaxfqW1gb/+jIgXvD4lwMKkdvBNT9A0DPbOJF7SzpSQGica3M
	 F2YB6C4OjS2osNrczhBPUg/vJQ9IFrbRnGJcUhjuRoFOJSGz+yZ+vB0tehWCn0tZyYjMJ
	 tJaLo24cl7YB7sNXCA0S39GH67KMQ2lo5B2clAWti/HLcwav96W4ziFyLEUNFl11RYzgT
	 THWYkDjmftqv6Q1gppMAzyS/lr2habPpkkvxquCKZmGnLnazrKfccIdd8Tl7cdC8UOJXQ
	 CeN+nRsluhvNZmik5uVLkyXcHXw06N6B/2V17/OroCN6tbbuDzYTwmT+8KnZtjeY5OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8/dzCf4Yq2AHHVDFcBnSC2kzcRJsRIaCgeFRBxOs/j4=;
	b=nMkP2cCVumTimGGPI755rf/rMu/xKg857Y+NGMSzNXw5r6hTtzoHi3N+36fXv9/0/Q9e
	 dmly6QsFgVkj6a9CgmjW8ao+rOOlR8LpGrB9bpo8ZB33D4LXLFlkXYWvMPGl29ucKIEei
	 b4duddfBgMRTNfsmiWteoSzXy5rDsFXlaeI3CewD9BcLF3+7q4KFZnZGdRLn6yvS30DG2
	 dbXNBwjIYuFE6RsUGmKGFRrNTOxF786ERktl4oJ9csDs1WWRaROgCzQHlMgADsdfKE0tI
	 yHd5RdS0ERENI4c09hfV6qbccPw8wgO6pZcP9RzBn6D5NIyoIGaiLMoDzAv2FddA29Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=I4dKt4dE;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA869606A685
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 18:56:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA869606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=I4dKt4dE
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f47a86637fso13648975ad.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 10:56:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797447391; x=1798052191; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8/dzCf4Yq2AHHVDFcBnSC2kzcRJsRIaCgeFRBxOs/j4=;
        b=I4dKt4dEDVVSr7hT2gMmIytvFvDcqYgNemIBexbaYGozP50gfgp+yj2y3NuVkcfquj
         eywQWjs+C7T1vkBM+D19oeecXF6BLWdDZ1aF6swmco05mJOspCsqQlTkKhUDdL7QlVKj
         80zQxLGokxzHu9nVcs5eHZ/mD9Z9oyMfp5dliBZDQQXoQAxN0cXRK3Rx/d11XsdksUhe
         4KQXFMoJPlBgZGYHo4OVhwZXgYo5zQsy9oxsM+W5BMbUf7I3ilGlxExuXxCnXHBO1B3j
         7TGpZ546Eb0VZTGjTCeTCl7cD4Uk9AHOe9AJ4Kvszl0jE/6szJ0QxBrgqMSlqnagoM17
         h1gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797447391; x=1798052191;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=8/dzCf4Yq2AHHVDFcBnSC2kzcRJsRIaCgeFRBxOs/j4=;
        b=KdyhL8J65+to9gncK/b7FozUeBz5oh8GG34McX1rEm5K46vlRPh0fa1NBS2f9vVG/2
         YqmF1+HDyvUwa8hPEdDjqv3OMGfr9ylvfU7FFC6kYEyO3fbwFGWd/80TjxLZIkXDM6Sv
         DWsQVXsf/KUdCW+Zj8MixmLl1Ge3MnmOo629qIUTHXI1WTyQ2TzBduIcFTIJyTfvvTVJ
         AlMDR5jS1v3j9yxx1yfFZLDfUxmMIX9KRQZ5bpOpoHPiAaVkYs7Fka7lXFvuQoAO69Zo
         f7tWRvlQaBxgXx67j+3aTU7Q0D8cjM6LpXNoAEW61NTKLMxrpQnTg/kqJE3GLTGRUONA
         PfRg==
X-Forwarded-Encrypted: i=1; AL+hErGE4QSjvdS1gDM0UQOdcJScXdtZGYlH66re+loEzhDFPcmigJbRlcqPMr7Pc14lKsgVo+6G9Vo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHT5vOlZRzzM1fOLlhmRsIhJqljKLxYyArtkHcYRvNXFX/c2/p8
	K5V9D3aF7fQN0UewDLJxw4tbUZOy1uHY8V01yDFAju8CsRjFOiWCVKJzoHMIp1+kwW7cMHX0v30
	HaVv1pg8=
X-Gm-Gg: AZFdTZeEyZ8/zBt16iG96FgJs1LLebZEqrIJasJ8h42agbS01uUG5nzXcXkePj0OyaZ
	1VZk/rWMJOHzEDwDzr7WOf2lassV71/TiDprXf8QOGWKhuztikyYaxOT7Y1FwoD8FXSGraDtBdF
	1sYc2LDcbtM+Nv33mAJJxqVqrv99qa9XrjwvDR9Ia0APbHkvTa8KcmBUkMrz8UUAjQph02hpA2P
	BAEaVH6tc3Re3afOPYYgSK13v9TLuaVKmiv3IrNDn4sGX2gR4/RbrANH3FBDs+oLxw/MXm43azy
	5jltlKvp8d3lBXZ4RkZUQwRp52JKimSdaErGh36PrJw3Y1vk87otPKUdvVS1wyQBXf8BlJkplCg
	bswZlK6T5G/VBbDAnXuBo2KoPqC5CYrRQNhbZE2OttImOmSSee/1MyaGbwZamQ3ojR5xejbRc0I
	XFWJwQ5O401/rotJsKVijXgeyxlNHAWnakYoFNLDyWhA9cwPNhDSzVM/DjxITH8OzYQLmuztCei
	aJNZH9P8zJeHoHFdimmQ+3K94U2Clj1SzuYBjPpeDpMzIIs2Gm8QOyuD6EQvAOnJY7qheETPVO5
	LXQj2FSYbG37/tBy2f6AvGgXEOXOw/QQprFOYHQvIppWbN8JuG50n7kBOgOcyZ0HkC5D5QkC8ms
	2qLCqkZuVgMIW8PCNzobcXAUL09f11HFeNbo=
X-Received: by 2002:a17:903:468b:b0:2e8:1929:c8e4 with SMTP id d9443c01a7336-2f51ff11d8dmr33959285ad.60.1797447391189;
        Wed, 16 Dec 2026 10:56:31 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a66903sm53914515ad.39.2026.12.16.10.56.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:56:30 -0800 (PST)
From: Graeme Smecher <gsmecher@t0.technology>
To: gsmecher@t0.technology,
	bpf@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH bpf 8/9] tsnep: free the frame copy when XSK zero-copy XDP_TX fails
Date: Wed, 16 Dec 2026 10:56:21 -0800
Message-ID: <20261216185622.5655-9-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216185622.5655-1-gsmecher@t0.technology>
References: <20261216185622.5655-1-gsmecher@t0.technology>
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

xdp_convert_buff_to_frame() copies an XSK zero-copy buff into a new page
and releases the original. If tsnep_xdp_xmit_frame_ring() then fails,
the copy is leaked. Free it.

Compile-tested only.

Fixes: 3fc2333933fd ("tsnep: Add XDP socket zero-copy RX support")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/engleder/tsnep_main.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/ethernet/engleder/tsnep_main.c b/drivers/net/ethernet/engleder/tsnep_main.c
index 5db04e209dc6..4018999e3a18 100644
--- a/drivers/net/ethernet/engleder/tsnep_main.c
+++ b/drivers/net/ethernet/engleder/tsnep_main.c
@@ -755,6 +755,10 @@ static bool tsnep_xdp_xmit_back(struct tsnep_adapter *adapter,
 
 	__netif_tx_unlock(tx_nq);
 
+	/* With zero-copy, xdpf is a copy and the XSK buff is already released */
+	if (!xmit && zc)
+		xdp_return_frame(xdpf);
+
 	return xmit;
 }
 
-- 
2.47.3

