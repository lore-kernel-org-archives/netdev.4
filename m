Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796068572;
	b=wJdYzFd0ri3XQuumjeN8xSyvTNmLtGnCCRo8cP9sMNHJMwx54BNnRevI7P4Xij4KcFh/
	 qAGLgLOQR0sNGhKG0vwWS/URrNIONF8u2Aa1zXfy3PmLuQ8IJI1UdqG5DPiM0C5KHNz1S
	 ndluVp80ySPTrtcdWPP2Bhr8ZYPFdFt3RYp6AbrtgrYK4ON/iCz6Q2SgDHfpugLuw52xY
	 O5c6LdEudVJSlRnkDQEakZZguvbfqLnIRsJ/Vt7m2RJGpJaym3T5dFqHcvPj6B6YwiMaO
	 w37Q2Ta2wFZgawvCMfjlcy4xl1GLHOTNvcIgFN6qXHw8Uci3VoI/i5NuesoGFHvL5fg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068572;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ilbfXUILd2wMbGsWrPHngq4Jf/MQOk7KEPBDdwGBxf0=;
	b=arf2GSGVVRrTWx0/WsRTifsEH9YVUNhUd30HWvMMy5B6Ay+/VI3hJC8gc5hitxuPXdeH
	 W0123Qnn2msEYzJmjG4JZ67CkQ9OEdHLg2pkxVjvCkPBRyONACZO+S1UE/vfx9PxDXVc4
	 1Nx6TQEPAiWHpya9vPyIyq3THa5bGewlAC4B8eltNmdtdlSums1zVC5DS1kHBLjN93VDL
	 Fr4FWyCeclwUoq0v0nUPCameOmLLza/Tpl4JB1YFT21stBEuLQE9Wnj86aEAlKcoPxdNI
	 +fQsYlHR6jFeYW6ZEsZgsEpXOmqY1WJOIOnzmEgLbpdBXFbk/xQ3zB8pESDhA3pjc/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ybi3ppUP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.50
Received: from mail-oa1-f50.google.com (mail-oa1-f50.google.com [209.85.160.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AEE2606A325
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 19:56:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AEE2606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ybi3ppUP
Received: by mail-oa1-f50.google.com with SMTP id 586e51a60fabf-48ed188ee81so5748622fac.1
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 11:56:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796068571; cv=none;
        d=google.com; s=arc-20260327;
        b=nEZGPMnFKaPQknxinTTW0IjrxqQWd7FXehcSdC8Ivdv6jutzWxB+wDTCvi3iKeiILX
         cTP/UhozWLHkYZyEz5y6cZS5+d1h3PrsGz4ROvFJKv6+CxBvL+hmAi1disbyUDuoILAU
         rGb2kcIQ6uWzV8k8AZHgHcvAAyeda6Z2owWglNoiyThPjdFXBSvNYX4RPPbBLakBaffx
         SwfxwLz7WMSXB7Y0wBCnbsGrtsjvUvM8rB0wW1sDISD7CMet5xzMUgOWWy3E1kZv/dV2
         yaU/g18r0ch6aqWDCYiFzDeyfC9RSqvNDKh1brE6Qgcgm6bUXbEjCMlIU+rZkRZLvSYv
         F6Ag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ilbfXUILd2wMbGsWrPHngq4Jf/MQOk7KEPBDdwGBxf0=;
        fh=ZjmPI09sCgIoJ2U34N54ZnOkiZDoLQi2X1lxL+4j6gk=;
        b=o9Q27R4m6rj16a1ewbeaOOa6Un5qo61Wra3IN3xDigrp+Zmo+pQ4S7PNUMRhQdEFmQ
         xYlQzm/1Ik4SmYDRmC6MvC8L0TbNh7drHJTFcUNty2eKlgeFwIFk6FhdZyk1doD/Q8g5
         v+vZlTCiQjl95SQ1YhY0ykadGP4bKk8l5qhjL4no93n25ThwesClrXj7rp7HTLzt/TUQ
         iYAHUFKU3Jg/gbSmzlPsT9uVQpGyfVOQPTQTyMOON5gpidGQJOT68GT3ssf4ko8XLBdJ
         FQd9mCKEXXirG5GydMDPI4USPhGxXMaT+AWkN92bFFZfvvkm0UkaDpnLi7UYwSi9p8XC
         o9vg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796068571; x=1796673371; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ilbfXUILd2wMbGsWrPHngq4Jf/MQOk7KEPBDdwGBxf0=;
        b=Ybi3ppUPYv17pNxqYpN+GfhV4WxbGH/ybhAKquSVbdp2YiKlPqj3u4Xn6lcIsEG4Ce
         HL1l4aLmrdIWYT+jEjVH7KzoZeXs+ICJ1veVx6aY/2xkdKyaIevUT+tIfOyQaOn2OTLl
         VCBPuJ1uCJzaatdgdEmHaPkHcWjEZamOH+sgEmB3dBhnV9DdjoIgxFDz72U+VkpWMuPz
         /N+Sxl9Hz8b/72MYLS1Fw3ur5DXWxcJfseg8/W3jQZ6STHrJ0PDV7wIZTVVTH4qbX7go
         F3j2ea3DQlif3vMRPHVTlMyQSAogNFqpRSmIZ4rmZKkUxK/23MaFhPKCUHwS5aRXpiag
         nDtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796068571; x=1796673371;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ilbfXUILd2wMbGsWrPHngq4Jf/MQOk7KEPBDdwGBxf0=;
        b=gWXZvHcYlzWZokO6WtXdbuWPaG6A2mJyaF39bMD6yCBQ2ndRpAo/l9BsJStjMiNa4t
         yfMDtT7D5xu7IFeX6dEruGOKDRhK4I9KzTrqb3NiRFz85awhLxmXj/Apds8VarWfBKKp
         qz16R7/5OoCPb+xhvi4Z/8QpJ6zOMqGJuiGMK/sUC9U6Yc0MX3Jqak8TkkB21pK/S5MC
         J5rm9yQBGvv2yoSU2C4OELM6hmsIz/l8aFC3VNdrDtQqQ4hw0YuQlA0kpH1MKybEuUaN
         fuwskEC74j9AyieVJiFj3z0F3hY265ElOnjg8Npx+CN7Ov0xhaxfOWbwNewXz8O+Zr4K
         mJPw==
X-Forwarded-Encrypted: i=1; AL+hErEljCYlN1pmeUHtfFd1Ckq9eBUtVUCRCNoH7WUKBoDsJ1J5DaCRUszjm6CsN5HCFF9bWMzcNp8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/tPXw7FZOGJ7s2S76WBkaLHF3BXRXDs8Usw5X8ggPOGl9VbjlS
	95+BXKxw1v47xwO94xCFlfeL24nLojwS0VdXqvnCYFpFr+0RRFAh7ZyFAqG6JUrH8y80hW1lAgF
	pBg0mWHDmfbeWjJ384qNEdxhNnQjIePtJZeBkpsXE
X-Gm-Gg: AZFdTZf/ALuFGQjvOjfMllNAnBv9X7osz8j/b/I2+I8wkwcuQKATZqBxQEgE3pkwObh
	KDhDIB9UD2sAhDE5qRq/i67GyxMPYoWbVzMwgOPq+hACpKDzmwBglMtOisVSHUpPixVSA1pVLog
	9KeFLtv/GWKyNepocB2AAO4jruZqVyCtTLABgcysPeGiyQzjAs8P8//Z74I5Zw6cmSmrBnxbMyz
	za5Ulw8RB5yI3yka1QrO+kYl79D6nXSBVvGXwTBKgTVfQAmyhsyTHpQD5oQWHioZXmAs2slhaKX
	rMQ1jl/uLlwhBJaT9cPSUsyiKuAXYE/78qrvYz69mLexTXgaXDL9zNdIkWfgPr8qxEhC7fyNXCQ
	ZgZeymMMLrBhk3iMrusToJzycHcYEkuIfFmDuf1iyZJ22bkShzEmw7dgzOHxfZj+8ebhFEWO3Ht
	mZVocObA==
X-Received: by 2002:a05:6870:65a3:b0:493:5dc4:e58e with SMTP id
 586e51a60fabf-4bc85eeebcbmr32935267fac.37.1796068570520; Mon, 30 Nov 2026
 11:56:10 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129174146.34295-1-yishaih@nvidia.com> <20261129174146.34295-13-yishaih@nvidia.com>
In-Reply-To: <20261129174146.34295-13-yishaih@nvidia.com>
From: Jacob Moroni <jmoroni@google.com>
Date: Mon, 30 Nov 2026 14:55:59 -0500
X-Gm-Features: Aa3M54onjwv6sPKWtJJ6fAlrKf6Rn1qeg_APS9x_FFW21mSdW3AHbBDlsk94-e4
Message-ID: <CAHYDg1Tnn_V4deya5EorNG0h04Sxx1o0=7tkwaA6S68C-3nkWg@mail.gmail.com>
Subject: Re: [PATCH V3 rdma-next 12/21] RDMA/mlx5: Verify UMR CQ polling
 against a hostile NIC
To: Yishai Hadas <yishaih@nvidia.com>
Cc: jgg@ziepe.ca, leon@kernel.org, linux-rdma@vger.kernel.org, 
	netdev@vger.kernel.org, saeedm@nvidia.com, tariqt@nvidia.com, 
	mbloch@nvidia.com, kuba@kernel.org, pabeni@redhat.com, edumazet@kernel.org, 
	davem@davemloft.net, andrew+netdev@lunn.ch, dtatulea@nvidia.com, 
	moshe@nvidia.com, maorg@nvidia.com
Content-Type: text/plain; charset="UTF-8"

+       /*
+        * Read each field once, so a NIC rewriting the CQE cannot change it
+        * between validation and use.
+        */
+       rmb();

Out of curiousity, any reason this couldn't be dma_rmb() instead?

- Jake
