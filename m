Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798565237;
	b=JpBZ7VVqLoHL2SfgKaA1+/xHAqljEdnkhJ0W4wQ74Day/K/4Z77kWbH40ZlDdvNeq9Pv
	 nTezJskaO0qFJFgw7DyisraLN9isV5/SyvHlJUnkNcR5KPj3fG6VT7VB4mkuVQGaEiv3+
	 mUsXzE+VlzyaHsFANvl5xsLUA8vsmRPbh4G/3IyKuj1yjwvybXBwsoquU8n/U3+f8WHCK
	 eU5+o5obiTouxZILCTVGfEOLCHGfJazfPUWcg23rEkeQbyjrhy39exPuunoio2DTW2PNl
	 fOqdZCa39G+yMFJ/u9UmxzStuebsyt+tNYt5qJHCQbet1bJtpEjT1IkWrBhE7nXY+Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798565237;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=m8b2VTj4aaxuVZ0BKEH9ZMhKH0axw3HC5mo5ld0Mlfw=;
	b=mVRJXwYjQ/sIER1AN7fYZyccrX1q7r0BNrvGH0BsNEtk3xG6TnIfs9pSvbkGngEtRKEc
	 ZXN403z5n3LoKLH+QH7ZFgix66OOOc98/quttQs634/jX3wz3EzyeKb24VD4ii3v7I5wL
	 XoMzorGfhrFx+BeqxjmHmRWx/mrIoc1HONaaEqFmwq7dKA6GzG12S8Bsb780d9YbZiGoA
	 ucND4ybhy1wfo4J+LQJvayOfvjcb6VKI2iyA6BRcB5AgcBZqjZgj/ZsIQI+htdBRXzr0y
	 OzsQFLIr8g+PLlBJjbf8EcEbehw+YZeX3xZ6JHU8qcq26fG/eD5K8Rjnp9CKi64DeZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WsxcQ1rx;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB349606A335
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 17:27:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB349606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WsxcQ1rx
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38a3a7cb097so12094341eec.0
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 09:27:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798565236; x=1799170036; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m8b2VTj4aaxuVZ0BKEH9ZMhKH0axw3HC5mo5ld0Mlfw=;
        b=WsxcQ1rxViFXfV605vh9Ntd83BHigMVt9CudxTfGpOUwsrgVx2CLuCVqsf3lqaeF2g
         T04iH2d6uBkEonmXsTAGXt6sPiiF9VFWR14On243YdSoDU71rqxrafsqdMhVynsepc04
         QKbcm2tm3cwZePENO602JuktQZdlPL/CpLsBMazW9YeYfLvnBCtjK1Z82PObXB0DoUm6
         ocdTcrOZmLGWloDVfWvyTqEySOkpl7CaewE1l0ZX8EMJ4tqmJWSPwkZgvqmfgZqkFeg9
         kPpgNCwpZsVvRejTPDhirg/DepT1JZknVnKa+Z3pZza2LiB+bKcjVFlXrBZPyHWJQ/A0
         up6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798565236; x=1799170036;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m8b2VTj4aaxuVZ0BKEH9ZMhKH0axw3HC5mo5ld0Mlfw=;
        b=Mbzah0cCaTGqP2446xIK18/DItpfPKeP54bXaJaZfHi9dPdhmE4WsEZ0Ristjog3t4
         ncj6A7WWUiKSlBAcV1bJCgEA+oOivjFq4LX5HboAZXrUjEILpkuv/IlcBpG5/x+WJPPS
         zeBk0BlMFRJoq/IA/TIHY+EKeccSWMWK1bIzCEK/thDTH5s637ZG6lwzEjHVRV+Iyv7r
         yaKUsU0fY4PR0f9XZSoTHbyJVsCkO6eR6PO7PXEozAj/xyvXqiqjOy9lalLTTdYHOdYs
         7dAaX+exjj8XzPBpjm3TybFQNZXxtMnV4urAelyJTVWindeMVPIbTv60xSb+o8XONn9I
         exig==
X-Forwarded-Encrypted: i=1; AL+hErEgE+BvRDdATY+rtA4KpzsLLaFNvYXDM2KbSyr4A7eNwQ2VhCl+dle6eWFzhCqwqN3qDDTInyc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEsdqW5hatOGUGdAzmw9uoR0eHOAtSlXTEh022C1R0G2USVrh/U
	YylyfWyUwTkAUBYG8Qv+eFfkmkPoamMmjYmDi8WFi3Ls9ufIurZzkMsp
X-Gm-Gg: AZFdTZeeimNKXR4Oa6OqoiWDyuL9X2WQXiJg53hvTvo+DF0IHV4U4O+aZ1lI62L33z4
	NSUES8DkdqgzYxzvCXiN27MlbycoL+5eVEygpoobmi5g2KHCx3aQndKKEKyZ9lI2G6F96f0jF87
	pLtRG5j3qdosV1hMfsA4GgPT0rqHIsoWnDUWMaXe0KtS5Pq1Eg/4Oi+Sd6poVl31kiKCOOkLS5p
	qfz3y8f0f8i4NFLzyDIQ8lGCzJ8RASaA34xL/yukAFoO9O8DtNWZzMoDOWRV7ZEzWgcpLyCafKv
	mIJ+6iq90rMcjXbmLuJfuJ1HyyGJkQLT2REXWpGd+9aA9EnwY2uyoj57UOIvfclmd7JmRwL0U4r
	BL01YsmzAdeWcOgmA7l48NqscxmrqL6IzLoSz3dXBV414QmfyrDBlueRI5W6n3ajiJtrIgG9Ren
	ljVi0ronPLyPL/Q7Cls7a+VYPmhqNvrmSbL+kZ9oKFemUXjI6fxRKVGLVhnVrMGaQW2HMBtmdob
	0E8/sSjQraTOgwF85S1IlTexA3PlRhanKw3Xq87WtT5kXEgncN7KSZYddZXJU+zs0gnZQcHtsT4
	Djxv+nl53PgRwKyO3TZn5s7qQ+M+1yxQAxMnZwMx0sM75m/4oGKsZWm4jl4MWI8UVTYwxrAYwRS
	FV8MIZ7GLQvwC
X-Received: by 2002:a05:7300:e60d:b0:38d:9cb:e8a6 with SMTP id 5a478bee46e88-38d09cbf4admr30262434eec.16.1798565235715;
        Tue, 29 Dec 2026 09:27:15 -0800 (PST)
Received: from ?IPV6:2620:10d:c085:21c1::11d5? ([2620:10d:c090:400::4:aafc])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm79038800eec.15.2026.12.29.09.27.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:27:15 -0800 (PST)
Message-ID: <0135039f-8bd9-4db4-b5eb-52a062254fb6@gmail.com>
Date: Tue, 29 Dec 2026 09:27:13 -0800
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
Subject: Re: [PATCH net 3/4] veth: turn off the peer's checksum offload while
 XDP is attached
To: Valentin D'Emmanuele <valentin@devling.xyz>, netdev@vger.kernel.org
Cc: bpf@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>,
 Toshiaki Makita <makita.toshiaki@lab.ntt.co.jp>,
 Toshiaki Makita <toshiaki.makita1@gmail.com>,
 Lorenzo Bianconi <lorenzo@kernel.org>, Tianyi Gao <tianyi@cloudflare.com>,
 Vladimir Oltean <vladimir.oltean@nxp.com>,
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>, Shuah Khan <shuah@kernel.org>,
 linux-kselftest@vger.kernel.org
References: <20261228224107.3297441-1-valentin@devling.xyz>
 <20261228224107.3297441-4-valentin@devling.xyz>
Content-Language: en-US
From: Mohsin Bashir <mohsin.bashr@gmail.com>
In-Reply-To: <20261228224107.3297441-4-valentin@devling.xyz>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/28/26 2:41 PM, Valentin D'Emmanuele wrote:
> XDP_TX and XDP_REDIRECT turn a CHECKSUM_PARTIAL skb into an xdp_frame,
> which has no checksum state. The receiver drops it for its incomplete
> checksum. With XDP_PASS, after the program removed the outer header, the
> stack could accept a wrong inner checksum.
> 
> Turn the peer's checksum offload off while a program is attached, like
> GSO. TCP with XDP_PASS gets slower: sendfile() by about 40% in a KVM
> guest. Completing the checksum in veth, which must come before the program
> moves the headers, would cost sendfile() less but send() more.
> 

I was wondering that the software cost (as you noted) may be too high 
for certain use-cases which may work fine without this fix such as 
XDP_PASS. Should this patch be sent as RFC?
