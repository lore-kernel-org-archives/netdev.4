Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797895904;
	b=CcEdKrUyGopitwtTM/0oj/XOWiWFCEIkp8RHgSZyYZJ3m1sxGoGXs0zJ4CHjFpymTHkv
	 aXew8Gj8fPmQv5AD3A/HvgCVA/gQ9iF0gQnF3ZttK10vZSaWcwG240EBNKvsbhChXXVEF
	 Ekije9F8j8iMgH4d0rOXFQvIA1mVwJydAr3xAR3CAXcjOBF9+7GgXysr5Xcg+1aqpK/Vh
	 pczBquIg1aB8KfTu/eZ7h3xnErWoOMYLzbRQ6g0rv/hi8llKw0wRSF0KSf8pCN5LYN+Rz
	 WhtlkGX+45Qv2HQXA9XuovgXPcKG729is6S8TLUbZsLTduKVAWoWF6t7o3zJOM7W03w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797895904;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=sfmoQxlK+VMYSP5ojvFNrdFgYaOGdiGkVqrYAI+lziw=;
	b=BXd9u9bBc0JkQseVe9L8vPvaYUJM60MsWp2kHTPPbEoK4StvlwrdTEL+yBCEMtnR71/T
	 JLrp38eEBR/LzsE77CyF6NU+3BMGYfTc9dbz/V34MUf/6R+CR566nYOw20mT9obwvJ4Ad
	 dmGhSZDJSLZ/vCnOJkLujH4iXwiL4+mBPAbEudJX8vS1iVcFmj8TZBgLkmRLRUUaU6QlO
	 04Ig1MjJyXQd7sZDNx/WHGnCX+kfJ4HeF3JNIOQ/NCnnFX5H/fyc1fs6b1LGquuHbXVnS
	 RWAUm1LrJC3qFTWes200SeQHdfKEWnEaAyCEp+zUqNd4+Ew+j20vLa7AzvGgT6EU3LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=illinois.edu;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.231.137
Received: from mail-oo2-f9.google.com (mail-oo2-f9.google.com [74.125.231.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51227606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 23:31:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51227606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=illinois.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-oo2-f9.google.com with SMTP id 006d021491bc7-720041f1898so110140eaf.0
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 15:31:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797895903; x=1798500703;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sfmoQxlK+VMYSP5ojvFNrdFgYaOGdiGkVqrYAI+lziw=;
        b=YfxP5Rn2O3KwzJJ6nu+tA4VUdFievzv5Al0MR9UWc2SklV8qlqco0wyE3Ddt/R2jCA
         h7e2G/PwrdZ8R6pryD6n+cIQmObVgho42C/PR3yEqUtGilVY8kuQSzMAelO2R1k8Vskj
         kY3f45J2KuZG9aXT+RDW5qLvLDczYDRENx3odOmusycRzLzj+QZks8jc5sctmC1d4+08
         1pdt5ZKrvD25ptzZGO1y4raATs4jFpxsmToQAG58WWXEr17YYo3/bnp+xvL0Umbwqj8d
         KFM6/wnd2UazY8I06+BHi3TJaKZLb2BXTTXMu50Ks9YWy7fN2KvW6f1upZRfelmzuLCY
         A9sg==
X-Forwarded-Encrypted: i=1; AL+hErG6pu1YfK9v/QalfMfC/hDOWQXjXpp/8+sczbT7xN5JZ/TX+qAiF3dj3wbOFD71YPW9kypxTEw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFW1wLS9bHAtzGoOIOnQoxqbPiAebp8+ZwyYL2hrC/DyJ8L+ZsX
	4fSzYANF5cO0XhHkF2/gk6IUfccgtrFsRcBqCDk+bc4HibcLsNqtKd65Zh1dM62mE8g=
X-Gm-Gg: AZFdTZd+nxDttIBIVJnEtuazhvHRluleYoiH9Fz736zGkLrDNDbot9buyBnVKPcAm9q
	rq7jtggJsgvyHpM31xIndwnb7TjAjohWZ7sl1YY2jYavvCDXa/a2L4eCD9DaqAbAQoV2es9RZIL
	cwyk2sNaWA7NnokXwDfFq8qxjU4wKaNQUgMaC/rvF5q15e8UIx0lM2LaHBZ2rjVX5HQx6MlBJ7v
	4iH418ZHIGBHdhco/4LeoRvKeCSXZ+/AKul1t9jM+cw2Op8Thf5xWF+o4I2Zmkkc0eLxd4alfno
	4moaZXzpgAQ0XeDPZ+giSuWyCZUDEf8rrCva2vYwLTIMOtzA12RwbYkRotriSPQyeh+s3mVeVP1
	K8HDYDNfkGyBilX0rBTg6C95ZMb16bH2KYXSa9QYuYFEU7KElJtYMM4tWhnCthUlImPUgcOOQce
	oJcgiPSze1jq2uDQc1MdldJjYsIOLxKNT5miMon/zj7Xg62gwoD2Vo6RUd6VL7GPRAxCryfKKG/
	KzmGtPVaJDdLP4AiRYK5ZjxOYAe3QTkIFZKBC4+ehurnRKEekf2qOV+KYR3bYNnPRO0lSaWMr6x
	cqwIUJ5xjlVL4XTZetyIAzH7EgaSMjNSNK4Kw0TXyaEXiTA=
X-Received: by 2002:a05:6820:1610:b0:73a:6a0f:ef2 with SMTP id 006d021491bc7-73ac5aee957mr272810eaf.40.1797895903233;
        Mon, 21 Dec 2026 15:31:43 -0800 (PST)
Received: from ise-boba ([2620:0:e00:550a:d40d:fecd:8072:9e6f])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1ab624sm9477053a34.4.2026.12.21.15.31.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 15:31:42 -0800 (PST)
From: Weidong Wang <weidongw@illinois.edu>
To: Joe Damato <joe@dama.to>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	hayeswang <hayeswang@realtek.com>,
	linux-usb@vger.kernel.org,
	netdev@vger.kernel.org
Subject: Re: [PATCH net v2] r8152: Initialize the read buffer in generic_ocp_read()
Date: Mon, 21 Dec 2026 17:31:41 -0600
Message-ID: <20261221233141.2933031-1-weidongw@illinois.edu>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <ayl3stOSLVqHdcxW@devvm20253.cco0.facebook.com>
References: <ayl3stOSLVqHdcxW@devvm20253.cco0.facebook.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, Dec 21, 2026 at 11:02:10AM -0800, Joe Damato wrote:
> I looked and all of the callers of generic_ocp_read pass in valid data (unless
> I missed something), so it seems like the failure case in the commit message
> is hypothetical; a future caller could pass in an invalid argument and cause
> corruption (?)

Agreed, no caller passes invalid arguments. The case I meant is the
RTL8152_INACCESSIBLE return. r8152_control_msg() sets that bit when a
control transfer fails, without detaching the netdev, and it stays set
until a USB reset clears it, or for good once the driver gives up after
REGISTER_ACCESS_MAX_RESETS resets. Meanwhile
rtl8152_get_ethtool_stats() ignores the -ENODEV and reports the
uninitialized on-stack tally via ethtool -S, which needs no privileges.
ocp_read_dword/word/byte() use their stack buffers the same way, so
zeroing in generic_ocp_read() covers all of them.

> The patch is technically correct, but it seems like this more like making this
> code path more "robust" and I'm not sure it's really worth it tbh.

It does need a real transfer failure first. With INIT_STACK_ALL_ZERO,
the Kconfig default when the compiler supports it, the values read as
zero today, so there it is hardening. I can reword the commit message
in a v3.

Thanks,
Weidong
