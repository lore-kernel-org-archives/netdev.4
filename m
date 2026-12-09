Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825277;
	b=uBHajz/dq+8cF9MTldGB9rwOEyV3dZ3/o+a5G6oG7IL9abP/sSkksUiuilnFz+QYGRrg
	 bX3QSbUo/n10vnfgkkJbj6770gLmwDWSBCrodKH/djTvM8+pXhDRSvYVx+lkHDWclz0X/
	 8B2/LcFmMKkZtaik7HgS9e2QYmcOs1k5psKAijMsWslB14+ZrWL/2mqWVuJIdf5v/85Mb
	 73AAQX/mGRf4nD8TbuFrPe5FsM9r+U8foKcdIAPpGB/I2BBNJAH76Sz6AO9ZtMD/DjqAO
	 /a2fR00LF17VYnuFoYTknA5JEQYtwNXFkyHUnTmvgClpZxwfaBKa9Ery51RMZ4m2PTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Reply-To:Subject:To:Cc:
	 References:From:Content-Language:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=psxSxJtc7kpTdOxf6m5b4vdRINbmS3rih7jKTXxSXe0=;
	b=gORfp8cv+z4e+Cps2SxIVJdcFM/vE6WtdXF9fbS2tHzDg+MSoQ3+cOiEcFKbL/ffnofe
	 B27sXbPrjindsy9U6Kfxsn1q1dK/g1frtvdsJVPvvs7K6wPlK9K6pxuykQLu7VzEIf2SB
	 S2Y2KeZrWfHRLWqwI1PJYoyvSCfjxI7TzP+z+/BGoqx/JlAYtFvajIw8SNwnFlFj9hAJ3
	 3nk9LMTNYqb2LZ4p6XbkLZU3tQsneeKgm5sB4p30uZA4zdl6fUklJRnTNd6ZPheAjO/Lj
	 9cBYoeO+eeWwpgXb+gVyE6KCKep8Kme8QEaG6m1whMYzBak4Thb62VcwjVj+FlXq2lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=6wind.com;
	spf=pass smtp.mailfrom=6wind.com;
	dkim=pass header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=Zo7Om9qH;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEA7D606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 14:07:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEA7D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=6wind.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=6wind.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=Zo7Om9qH
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb995ade6cso1005615e9.2
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 06:07:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=6wind.com; s=google; t=1796825275; x=1797430075; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=psxSxJtc7kpTdOxf6m5b4vdRINbmS3rih7jKTXxSXe0=;
        b=Zo7Om9qHirh340g2Px2bs4D5kU10IwRokT0XbRRssaBEV2W10zXiyBI97iLCUx3cGF
         ukihYKx1ugWUICpF7WsynCqRaMoZjJwQjWn6uWpSCPpezPcboUltFq4xIanHdUaajV1z
         cFEcbF7OWtL0vjx7FZ8TZUFpV+VcxcED79YZubXWl/0ESZSm/B9Qwvg5oq59h4VUYrWQ
         oRXLlmsaswTgCM2n1utEX969CYe8J4QzmJRtAYfrMowJnwkKaISdB0ORCd+rGDlH48FH
         Hnac2/b7eiQE5D/Z5+TOLpBfZKthxtELC1gqoBMomcMKfSZ2OYoWdSZkSM/4ImMkCE/n
         7xvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825275; x=1797430075;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=psxSxJtc7kpTdOxf6m5b4vdRINbmS3rih7jKTXxSXe0=;
        b=znl7EgfAru1Z4NdFKJ4uKpgnF5VfV78aY61EFvVXnUWHVJ7lnEHS76qmKtO11E4Yjv
         vu4BQ/6ud1e2Opr1Wvc7d7qzkra6DZkYWhJzv/LIcRxDMoezZSN/yRTZ2V6Qz4ZeKwPz
         kGoPFAlhe1lwYcparOYKk/XHM0+2fOfD25uuxtERsO17pCZ0gPlVoCTfJqpmCFZQxcEn
         YCBNUhSfnYlw3ohA44oJLyFHiFk7lT/6VMAscXG7UC990i6o3uA2sMbZNUqijW19yvn4
         MNll9w+uL6Y6/8kObcymWnzZPbTa6qPFECQwVQ1CEKYPexj9t7c1HWhos5pPKoBF2TC/
         lSAg==
X-Forwarded-Encrypted: i=1; AL+hErHuCtEdnzYpS/KtVV6YZDvSIykVD7hSNHHsqTrtWjzk4iikLObtpXd1Ifk7kvKS34n03LMGksg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+MkzWmeUS2lCEocPeeqesXYBpSNyn7QAqm/lEln9BoXexTPMjc
	O/M0lT01aJKF1X1KrgM6rLEzugW8M7bR+FM8KA8ndDmhsL2hKCQ5OMOICfT9zs674xo=
X-Gm-Gg: AZFdTZd7DRvU2D+hlel3pikDcSR9BO3dkKoyJqYzABN0RPL5BL5WAPl8rZaE2naL4Yc
	kAxsVAI5cKt7aAJvffPxBo6xjyLfJ4Y5a0M35Omy6LgEZFrrutHfVSa88kyqnbnKS0qe8eRhFN5
	wqA1P5ojFHHRClrHQkXzg7hwlAnCkw5/FPkuVezhv+i38qIFI0m23y6D7tiAGCRkaXNtablCxTs
	xFotgt7HnxShpuP/eKYOGSmG0iImh49NAe2TVRtZArAAQsm5Ja7QzjbahYShMzFev2JN6Pj3oMl
	XgF/mXl1HKJbEklK3++eVItxb/m5nJNTcmJDaBkU7aORXwKc42AegvG4mGQ9qNuolgPqJDOUw9G
	lOc3KkzWb1HfuF9vOKLPAXtC6MXV6MnOU7akKMcMrsKGQgIFFXlfVGY6u5ZfhiXo6W8HLJZzxx1
	fDOtvdv13xlReMrXHPqoI6sPAUgyLy2077TGfArjwxd+lRf71/xIUUtdFr3eQfzjBC/zIkAQcY0
	R+dZQ3KcESrN0zucoDoEYiekgxs2u/NaXiOQcqPcrGXfmDNcWaXd6+m7GfRuQnynR3cj4vdxMGn
	T+CzgqnlWeB51UyJpZJg3JnBMHpx8jg0ZDdgm2UH0IQAP8eT5WevcJ1Nxci2RGXXu5zR68vTlGU
	V9d/a
X-Received: by 2002:a05:600c:6c87:b0:4bb:b631:92e3 with SMTP id 5b1f17b1804b1-4bc11f003dfmr19514225e9.2.1796825275113;
        Wed, 09 Dec 2026 06:07:55 -0800 (PST)
Received: from ?IPV6:2a01:e0a:ab7:2110:6a1d:efff:fe52:1959? ([2a01:e0a:ab7:2110:6a1d:efff:fe52:1959])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11d05415sm38719235e9.12.2026.12.09.06.07.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:07:54 -0800 (PST)
Message-ID: <946158c9-fa70-4806-8034-497c37468d46@6wind.com>
Date: Wed, 9 Dec 2026 15:07:53 +0100
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Reply-To: nicolas.dichtel@6wind.com
Subject: Re: [PATCH ipsec v4 1/2] xfrm: advance the route generation when
 policies are removed
To: Ralf Lici <ralf@mandelbit.com>,
 Steffen Klassert <steffen.klassert@secunet.com>,
 Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>,
 Sabrina Dubroca <sd@queasysnail.net>, netdev@vger.kernel.org,
 ipsec@lists.linux.dev, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, Antonio Quartulli <antonio@mandelbit.com>
References: <cover.1796810617.git.ralf@mandelbit.com>
 <6e2fa09f775662abfd36f301c1946fd8dba1ad61.1796810617.git.ralf@mandelbit.com>
From: Nicolas Dichtel <nicolas.dichtel@6wind.com>
Content-Language: en-US
Organization: 6WIND
In-Reply-To: <6e2fa09f775662abfd36f301c1946fd8dba1ad61.1796810617.git.ralf@mandelbit.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Le 09/12/2026 à 11:37, Ralf Lici a écrit :> Only xfrm_policy_insert and
xfrm_set_default advance the IPv4 and IPv6
> route generations. Deleting, flushing or expiring a policy does not, so
> a route that a socket cached while an allow policy without templates
> matched its flow keeps validating after that policy is removed, and the
> socket keeps sending in plaintext although a policy requiring IPsec now
> matches. xfrm_policy_insert also advances the generation before
> unlinking the policy that the new one replaces, which can still be
> matched until then, since the new policy can be linked behind it.
> 
> Advance the generation once a policy is unlinked by a delete, once after
> all policies are unlinked by a flush, and after the replaced policy is
> unlinked by an insert. xfrm_policy_delete also runs from the policy
> timer, in softirq context, where the IPv6 bump, a walk of the FIB, would
> run once for each expiring policy, so leave it to a work item, which
> coalesces the expiries into one walk in process context. Until the work
> runs, an IPv6 socket can still send through a route cached while the
> policy was in place. This also applies to a hard XFRM_MSG_POLEXPIRE,
> which goes through xfrm_policy_delete as well. The IPv4 bump is a plain
> atomic_inc, so order the unlink before it. Socket policies
> only apply to their own socket and are left out.
> 
> Fixes: ee8372dd1989 ("xfrm: invalidate dst on policy insertion/deletion")
> Signed-off-by: Ralf Lici <ralf@mandelbit.com>

Reviewed-by: Nicolas Dichtel <nicolas.dichtel@6wind.com>
