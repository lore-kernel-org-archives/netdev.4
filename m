Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462807;
	b=VEcYSQ6U0Mo65YhSwtH6SfV5atf3+J3Z6DfqQlwHOWQMzIi4m0S9t0EFr12buiu/gtyB
	 d0XckOGT0J9KMQ1Wnx9//68zGthYEYpIWEuJXr5O1x+HGCpsmW9H7mtBcc+Uu11Awy7Cb
	 Itg0YTQWgyFVH6DumgR2OtTmNM+pLXjvv0dk+SlpxJ9mVQXJbOEMs6KQ0U+UmRRDjnYoM
	 NtLsL8fbFtKpMuiwZ+mBnMLxGVpQIR7EGrAQaqMCalZAtK7nVZHIoAFc0sDeWQNmsnW4N
	 RABJa6g+6wN9pIyztaNQ2GWnClfUryabR8luXZlWVW//BCYPfu15ZT8n9aR8F2cG7dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462807;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lzXXQGS+Skp/uHuHswYQJPCsqrVvm9cyaiH6PKlKdxA=;
	b=ed88043CX/kylznJZDhlXL5bhQZ563ZzQrAuXKmhfzQPYaVBbt6PBdZf4BtI7M481jIb
	 P/Azkbypppcbi6vHG6a+gAA7qwoXVhzgpcNnVy0Yu+6mpfqZN5NYDLUgs2VyoqbT9Odoz
	 P0DSbaax2Pay9VkA6Otz4eLQ+s0zNwMovRbabO785hS3HNVrF46W/XTXNnCIXHAsOcFl7
	 KJrlsE3CaiWRuK3nq4w+5L/w2euhDgBGQeMwUHdC9VjaAtz5XBN3zcEboHyTyChntnuE+
	 AGgCiQe702zGWxeHsvsB6OIMMT0KIE9cPl+3gYOpVPvln60p+0EA1+uK8U8HN6EkP6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gfbcrx06;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF4A6606A321
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 23:13:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF4A6606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gfbcrx06
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-48e47347279so57726f8f.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 15:13:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797462805; x=1798067605; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lzXXQGS+Skp/uHuHswYQJPCsqrVvm9cyaiH6PKlKdxA=;
        b=Gfbcrx06mj8lONujZXT78hN4wBgrkHfwxiqaNTRGmS5kcdb1+ROWC1WJo/GT04jDr4
         rPzj5ysVN668H2lZtY5iHBjtn5LAeWSw011y7vEDCZvrM8P4cXmFUZbEZ4kiiaLaE866
         Jlaqla7mtSvIm/odEBKgq9QNKV1ugw5xgQMhjhD5wA5itCDUzUuarv0avCgnoGsYzTNv
         ccIqaiG4k09A9D6JjSgVM4jjY+rIUjhyhIbYMhoCcyNDEvjX/jQr+gFAvgzJ86MNZRmd
         xKB1NaTOb8bg4Y0sWGP7eVHHeUpsQPA4y+175lQwM3HwmhTggVtIqXUtfgOplsi3usQA
         VVmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462805; x=1798067605;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lzXXQGS+Skp/uHuHswYQJPCsqrVvm9cyaiH6PKlKdxA=;
        b=orZC4Q2uRLBfosZM61eORCfPCA6eF97VAh+xF0OX4cLgeL8XTWKqfrHCdHZGYn5NsA
         rmeqy12W9KMB3kV0BP+NzvNmTTB+R3f0S9grQn3bEU+Vc32v37rPA31r1IBMjnha9Ay8
         xr58Oegzcd/WMVwm1U5BBb2ckexEH4gVzrH9JY+qqt/KRFtEqoUrBRPSt+ehZKdIsaP5
         xFVOpEyl1NoNEv2bCUmek0CynvxZLVLKOWDutkJhDA+eu22FGaGQJsBD/NIemA2NCBJS
         l7773mzU77WO5QPR3boLmccu0sFbPICM+lT2ISeLe0850YNm1V+4FInpf86Vrq8DUYKE
         vIoA==
X-Gm-Message-State: AB4q+uHqFQ3lCVKRRZouy7Qab2HBWcMLr/pixUXrxOs2jTIFyKfmrkH8
	8vrLPSZnOdIxHAOvRY4GGegcC/6MXiRr3vXBMtzkK9CgZ2aaXeWDkBbRBm1FZg==
X-Gm-Gg: AZFdTZd/WMpJcCE707JVeAZLFHWRbw44YeOSBzs7aGqMvzJsEITYRiHGlF1oVflBCNV
	VYG/LBYIPn21BtCV9vnOjlAYFnGTX1Inz3FNnufFbBNmsWPhbFrZIgKGFRUw64/AGlW/GkIEw8e
	BI1fAHLARjHEX3dWdUJj3j7Uopg6icaVfAE25q9QJKsoy2YjygMdhh8Rh2PlIVgJXOWxPrDaCiM
	72FrQHqG80Q8sVdJ2ijUaxNUaSpz1iKHIe+BDEz0M3lk4yRpUlKJ5KQLmmJs4hXDJBeU01jsZu1
	EMD1KwoR/PareHHTWbYMGnZWMtBNaEIZ8cx04RtXwPaTKIwSbpLkGUbF6Sv7LxFo62PYYc7i2c7
	+bXDRMa7p9jaCkzwq/pkuxNQty2Nzt3IPxj1vjxj1oUhFGsOtAsT9D7SiWEroXRg5kvG0+glAk3
	pUgqOGM0x8h9e4fxjms6Yw/Y0bzP8dV1omwxgyxt0MIygK6ietlSt4RXBMh1a+gYmNxqbD7B3Ow
	8M6x2uAXOrwvuOHB2oUq8RJ/IMhNeI1a91ZJY1krweQCM55nV51T1OcEFVwjOR8NCF4ww3eVub7
	IfdgTvqaZwyVLn5ZgcY8xEKpJZU/Vd0aEcZslJgoRJnE0FB2rOHeOfkC3Lby+h6H4wG7nIJidDO
	uWbJUn6LyQMzEsfNP0euXaA==
X-Received: by 2002:a05:600c:64c7:b0:4bd:8348:62ab with SMTP id 5b1f17b1804b1-4bd936c0edfmr66764395e9.34.1797462804967;
        Wed, 16 Dec 2026 15:13:24 -0800 (PST)
Received: from andreayoga.wind3.hub ([151.76.34.69])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd92e49c51sm88799745e9.6.2026.12.16.15.13.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:13:24 -0800 (PST)
From: Andrea Parri <parri.andrea@gmail.com>
To: netdev@vger.kernel.org
Cc: Eric Dumazet <edumazet@kernel.org>,
	Neal Cardwell <ncardwell@google.com>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Simon Horman <horms@kernel.org>,
	Jakub Sitnicki <jakub@cloudflare.com>
Subject: Re: [PATCH net v2] tcp_metrics: replace reclaimed entries under RCU
Date: Thu, 17 Dec 2026 00:13:18 +0100
Message-ID: <20261216231319.4917-1-parri.andrea@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215155004.2824-1-parri.andrea@gmail.com>
References: <20261215155004.2824-1-parri.andrea@gmail.com>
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

Replying to the Sashiko review of this patch at
https://sashiko.dev/#/patchset/20261215155004.2824-1-parri.andrea%40gmail.com

> Should tcpm_new() avoid holding the global tcp_metrics_lock across
> kzalloc_obj(), tcpm_suck_dst(), and kfree_rcu()?

This is the question asked on v1, and v2 doesn't change that part of the
patch.  My reply there:
https://lore.kernel.org/netdev/20261210124947.3448-1-parri.andrea@gmail.com/

Thanks,
Andrea
