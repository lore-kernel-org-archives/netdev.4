Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797464676;
	b=HuE9y4d4NvO+KjgZj8JTo1rOp59RsZXJzrAsSyw0uwjGmojecfEE+BwG7zOBI4eTT516
	 b7G63eQrE5uAsb/iyiYMZB1W44INENlcGw1gwl/UuVRZHnqe/ypQ8ipNWgedTCqGt1u4F
	 OREyifzG+ELpR+XpMagTpgmOqShnAW1Gj+hvWZA34vVhfRbiMhb6zs8VwFJi4U2RZ5Yvd
	 DQcPg9tRc5mbgwCKEx+k18Og/YMyrxJ6+h2Z4T/PnPKltpQ9Jsb+FFNrO6DO8/3KiFMS0
	 fG+Hfzz2JejJdPiCI9vqJUuF4G56fOwVZIZgIl5pvsTww1K/Lri/h81o2xzAi/AIi5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797464676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=vd6zU0RCkDyjfe6pBwTQncB0XgDQByZPMZOSGkdnvyw=;
	b=nZwDLmiIFTENkIZMqtaKwkBqvSsk5SU94/00y6Ti4Afl/PKi23cDv0BZz9BWsvYndXmb
	 MohDN8GooYEPeSucb7j/5/8OyBh88Zp8oNvfxPz6eGNhtjrpFjXD6B4F+hPR3tx5z04Nd
	 T3gbRYwEUlmjkqmdNoBTUSbjc1dWfOD+yioTh8jA793uokerC9RIPsT+kMg7j5LQ86vxv
	 eG6dIPXKQFOU1vqOGgKF5kwwIWUTasdAyB2s8tdkoc0N7JxRQ7iIge7YrkO/vJ28LKvU8
	 vpKdfZs/cFPhaSgvpAXb81pQAfG6Aci6kuRpcSUg5B/IHZNhsi1IIWUBCEmI1oKJILg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=R0ZJm34I;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C0C8606A321
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 23:44:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C0C8606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=R0ZJm34I
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8b4c8b51b58so105390b3a.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 15:44:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797464676; x=1798069476; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vd6zU0RCkDyjfe6pBwTQncB0XgDQByZPMZOSGkdnvyw=;
        b=R0ZJm34IC0JNnI9z1AbNRGZCtJUDoUVooi+cnUoXtMEfgFZEsauoazwhrEfu+TOVpb
         jSHtrlJFJ3gX+ZaI7xBKdqcAFyCz7NhaCtRl9Dw3jG/oUv7AxsZn5KptGtbn0xLwOEs8
         401ckI7NsXhvIzJJnYj1R1vHrw4Ct1nfdXePxsaUHzH0QynGzSqXaCxCyJ1IcLFhXmef
         qtrK0/Nza4R+EENV9ToDBM6JH2iJuoz9gZN+Avbcx61O4iqTolreF9fIWdj0Tgmv8Uli
         RwYr8exltDt1oDH950cyd02x3rJQr6+G+V1zsMcexn4HUetlLChXnzydpZE7133dxoQR
         zFqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797464676; x=1798069476;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vd6zU0RCkDyjfe6pBwTQncB0XgDQByZPMZOSGkdnvyw=;
        b=bmfpP/9rL6lU7g2P36XgIT/B9q6q5xi/lsejwZ1JrR/BrkimUfTUtTE/uA9rVu8Lst
         CG0oXvezE6zMgU5yWD7iyLF0EfMFElywHe3upggmyR/GdI+CwjMgMo7noOmX80csZbim
         0GpUs7nO8KYjmkUadZRA618wSpvZOfv625C5+MMeXBMN1VZ3tab0xMVQp+UP8ExgbjRj
         6pI3KeiFC9P7w3aEi+LbpfQBq+0ivKO07O9NBz0kAPg3DsQk1d8md0U6uo6mx1tY6w6e
         sIUd0tdHVCf0poRdmTGc6P6tN3xrMCKHs4dkBKL53M3RneBsDM8wCGp2nwo1qFZuF23R
         0r6A==
X-Forwarded-Encrypted: i=1; AL+hErEewCw8RAY674rNhVofVUuWi2zvGfKn5SRGYWQK+QJx2DdIJoX++Vzc3KIm3WbiKthBF/Dngaw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJLgu0QkJGX55a+Qw5lk9t7dOsY2bVpjZTmqyEFz8XmL1JS+za
	ES6IzbSbqYJk/gCTgiMFw1+1bQwKaGaKfKfDri9zqUZZo7YGHfs3jedWqPuyvEUkjGU=
X-Gm-Gg: AZFdTZdXTQ+qxn5VRqoc9LnN9CxPZYtR6eHTeeAnkPcbCDz+UD3dZCgf8juS9LwGI33
	zsPOUuWeL/UZhHiTzD2bCaZtlvxyy84Bf7E2Ei8in112o/Mscp8SYTY0aWNADZ9PApuVQE877TD
	No8DcOAuIbds+Socvc8hm0mEMyIHbrDICBSUtPfonX0YwEg0JUpwDZNfJjduQh1znRAFHZ1LoNv
	IGF06nz9WEvyUNHQBEABhVzewpDsTvdKuBr2unZKYxIf6jix4Re9HumpNyHbISWhYHGMr4X9yQt
	5hk4T5yhdgDW45tat6Sxu7+nwENCGzkA1gFXctnif6HS/aNVkpyvRLP7zKi3jXXWdRsGNpactbE
	s/oaXj2+C9ji5vu5mekgsjTPvP8QdTb1CT45oRufIMBlOgEjBHmli9NcCXxxP/XMHGmLYq3ZcQL
	eOzMwQ+/7A+Imc7V30WbhGDRj/M2xeHQnjzoz2VBI9bbvSNvhnsb8lk9g6SKMn53bB0o0+ErAXH
	v3l5PtXs4NiKASJcuX/Z/FI/TivDcdWMmNTNrPNCjuKYrQGKWG9GzNcrzkRbNlhettFBBdLMhca
	VZLopesDhXJflH0+7Z6tzoRWJ308iQfDLOvokbcYAk7n323zAw7UlxYuLObCOin/FRSjQiAFVB9
	G/caGPPpKuTtf7rH0
X-Received: by 2002:a05:6a00:6c94:b0:8bb:b7c1:aaf6 with SMTP id d2e1a72fcca58-8f0a322f53bmr3688049b3a.12.1797464675578;
        Wed, 16 Dec 2026 15:44:35 -0800 (PST)
Received: from [192.168.1.27] (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a6a27acsm6500460b3a.54.2026.12.16.15.44.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 15:44:35 -0800 (PST)
Message-ID: <87bdaf6b-55d6-45bf-a206-cde5b33d1d4b@t0.technology>
Date: Wed, 16 Dec 2026 16:43:09 -0700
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
Subject: Re: [PATCH bpf 0/9] xdp: fix truncation and leaks when copying XSK
 zero-copy buffs
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org,
 netdev@vger.kernel.org
References: <20261216185622.5655-1-gsmecher@t0.technology>
 <DNMELOSX4XEP.33I9I7NH716BD@gmail.com>
Content-Language: en-US
From: Graeme Smecher <gsmecher@t0.technology>
In-Reply-To: <DNMELOSX4XEP.33I9I7NH716BD@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Thanks, Alexei.

On 2026-12-16 12:28, Alexei Starovoitov wrote:
> On Wed, Dec 16, 2026 at 10:56 AM Graeme Smecher <gsmecher@t0.technology> wrote:
>> xdp_convert_buff_to_frame() copies AF_XDP zero-copy buffs into new pages.
>> The copy drops any frags, truncating multi-buffer packets (patch 9), and
>> is leaked if it can't be queued (patches 1, 2 and 4-8).
> 
> xdp and driver fixes go via net tree.
> Maciej already posted a fix for the redirect leak of patch 1 there:
> https://lore.kernel.org/all/20261204193929.1168874-3-maciej.fijalkowski@intel.com/
> 
>> The i40e patches (2 and 3) should not land after patch 9. i40e is the only
>> one of these drivers with zero-copy multi-buffer Rx, so patch 9 makes its
>> XDP_TX send multi-buffer frames, which its AF_XDP Tx cleanup doesn't
>> handle (patch 3). The other driver patches are independent. Any of them
>> can go through other trees if preferred.
> 
> A redirect sends such frames to ixgbe too. See my reply to patch 3.
> 
> Patch 9 also has to wait for the fix of the redirect leak.
> Once the copy has frags, __xdp_enqueue() starts to fail here:
> 
>    if (unlikely(!(dev->xdp_features & NETDEV_XDP_ACT_NDO_XMIT_SG) &&
>                 xdp_frame_has_frags(xdpf)))
>            return -EOPNOTSUPP;
> 
> Without that fix every such packet leaks all its pages.
> 
>> icssg has the same XDP_TX leak, but is not fixed here. Its zero-copy
>> XDP_TX also looks broken: emac_xmit_xdp_frame() calls
>> page_pool_get_dma_addr() on the copy, which is not a page_pool page.
> 
> It is broken. David Carlier's patch fixes the DMA address, not the leak:
> https://lore.kernel.org/all/20260625063121.24746-1-devnexen@gmail.com/
> 
> Pls drop patch 1.
> Pls resend patches 2-8 plus the ixgbe and ice fixes as [PATCH net v2].
> The ice fix is in my reply to patch 9.
> Pls resend patch 9 alone for net after these and Maciej's patch land.
> Cc xsk and driver maintainers.

I don't see your replies to patches 3 or 9 - can you resend them? We 
identified some bugs on ixgbe and ice, so in case these are the same 
issues as yours, I will post a v2 tomorrow regardless.

Since icssg's DMA issues are fixed elsewhere, it seems reasonable to 
plug the buffer leak here as well. I'll include that in v2. Since I 
don't have hardware, it will be only compile-tested (like several others 
in the series).

best,
Graeme
