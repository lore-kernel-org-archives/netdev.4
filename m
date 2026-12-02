Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204159;
	b=JK1+28KGPQN6OH6YHsV06GHd2+yKneoimFq+dJ2Yf9+4eneKkuDGVgKY0xT3flwvK+Kt
	 cswredMsdi2vpiE251+hwemfY8sjHrJkjxKaIj9DhTkEep0nL6GkbHZ3TGXJ8YKhTzXgW
	 xrbl6vFlxJJ01KOJPQ4n5Hj0o1Wu8h0vNQxP+RXC1AokUHh2f6gE9S8ypPa7gG6ZP2V5B
	 2HwB2FAhdhiluDLYB1ToHO5Ba6jDpalmsG7VKwP09MAQz/UDDJFNZl5PnbSLjGXGul2SO
	 HkRD0JI3FZ3XOCaEapjTRufp8aQcNkvkwkb3t+dC65jZkTq1dKN4AmJ+N+/oCcabogA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204159;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZguI8hmVl4AFZSldpzTeFCJNgrZ9xppuxGlhSfo5NZE=;
	b=eUkF99Sh15uHzIJLFj2TuDqGCTAbkOoQu5aqErJxB4QtgY+WxhZzPmJ3TCVmxcdMnv8K
	 DwcYy6ibN6rOvENDSuKAhDomhlMxKdeOMY/QAKul9aMhAyFTk5QL9IpU1vwfxZjI4YsLO
	 JkshEAWL7zBUe7v1aUIITdgucM93kUGoMDK3PrttfJ/0XHLwPli+61RpqwnZfIDT2FkaG
	 XnNaciBHGbY5ts6J8sEcVFNsf9/lQMBrkEqHerjwxa+QbrnGWICvvUb5zfwgBwEqU5VN5
	 gUgv4Jl/x5tRAAQAl1L7ypB4AP9DAGDAkr5svG9mcBUd8FpA4WFyYL6kTBDIfrjNUdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=A6jy3mcY;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=YEKgySB5;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5825E606A31A
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 09:35:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5825E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=A6jy3mcY;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=YEKgySB5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796204158;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ZguI8hmVl4AFZSldpzTeFCJNgrZ9xppuxGlhSfo5NZE=;
	b=A6jy3mcY/6KGCJEht2GUeeIeFceXlaOFQ23vA8Vn6whGdRWM7xGHJtLgaLe1TW1Nvmm2yD
	u921TsLlRWy39gsgmMua3/0MtL28wNKEO+Ubsl4dDiWKal3UGOzGh0rDtBR7XpnUXz2uQz
	dNa8FDjRRuq56xL346WEV52buxRmYeE=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-458-BzLH5jxXP5iJAXramWFFLw-1; Wed, 2 Dec 2026 09:35:56 +0000
X-MC-Unique: BzLH5jxXP5iJAXramWFFLw-1
X-Mimecast-MFC-AGG-ID: BzLH5jxXP5iJAXramWFFLw_1796204155
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bb8ae35aeaso105135315e9.3
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 01:35:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796204155; x=1796808955; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZguI8hmVl4AFZSldpzTeFCJNgrZ9xppuxGlhSfo5NZE=;
        b=YEKgySB5+HgzGPzp6DsWGkpOb3BmOougnhxwDdqhTFVxpRDmozssDRj8mAGCOdd3Cq
         XnG9f5zqo99+6OfAqNj5CgVUXZqhpfmgHlbdmZGQflnSmrl5cbJGpqk+TEV/qURnm0yK
         eQc833DoFe/Svx04/HNYFNGc7JYStpAWo5vQmLjMkzKrvysjvuyKHaN/9TNzrw/TOBvj
         RtmKYIgc/ryQTJ4FPx01U2yAni1TeMutWJ5eQr6V88mPwdXUqzmTq1ki8JL5XJo63n/d
         nizotp+LeWHLWzOMKqUVJFQVD6EnhLYHcv63AKxZ0h6iohekHX8/nGbYltCVTPv+Fb/H
         joOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204155; x=1796808955;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZguI8hmVl4AFZSldpzTeFCJNgrZ9xppuxGlhSfo5NZE=;
        b=CesWA4hClMgc7svGteZM94CJthhWYVOBM7fj6KFkT8lwjjYRK3E0RjufledKgczK5i
         8GG5unKOPD1IzuZKJFRp2+oc10wUrZEmWK/oX3VoL/jSPtlqIKAaxxeWgjHOo0O0wB+0
         fyKXk+dQuNxGq0yMh4nKgN6vQ6pdNtC8aoOz4HdIOKiRJsJUGsB0d2IUfTOru9eE2pVW
         JigAP+4B78E1fdo9kNegm71FZp+zer7jFVZSLXljLSiO9XAYJ2vUJBIRgScWA/KEi7JD
         cbtd2frTKHZm1JWqOzJOn4U2RDwDifCVOT/LZKgnyUyBwKfYuG93Y358L2NnebbYtVSp
         05zQ==
X-Forwarded-Encrypted: i=1; AL+hErExQ+IaopCUbcd2ujghiwEwxpEmM1WPrkZbGFbIBdnon7EPIPjNrnGK4tiAVLLjPSTg+oXF+gc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8d7qqQPWpsu33zcW+jCJoriUwnuLeFB5sPxv5bNGx64ifv6ZXz
	ZFQw4mRVG3GqJNxCWYFLI1WaEj/BNBNeQsmL9jbcl+puFjUkU5RFGKU9UC3qt60/ER8ic3O8Z4M
	/xYpyY54q1vH5x5eu9o7KBrdvAX5Q+WXxuETxVWBG+tpMP2Zn0KoxMwl17w==
X-Gm-Gg: AZFdTZdJqmG0zUQEhG7wq2QI8ucsEnscFgMoVE1l6acJqiHEEOKEATJOTHaZB3PaQlP
	Gf4aDULUes3/nlxSlVLK5SnwdxDaela5k0/pGbvLotRMxnGK6CrSP0/xXWndbtV+jRXdO9SysbE
	NnXC2lSy6l95LspKEqaF9AC8kG/U1UfXRIJrp2hCh5p0Uh9pTw3b15/qnB9LaUxNumsRqskZny8
	T7DE+RVEfNcsYyoQwa3PlwjqNcRHU68eXx6jdeLe/HWdCgjPzWSv0l4ahRK0Oh9xLam1Rp5YHCZ
	pQbc/ByIQQUB+jSrkE5u2SNkg4u7JPFQ9abOUMQwjufldV+NoRgCCw8px/ieiuCW4gFRwYHlHt2
	yvu7kzgAd037uTeySzIQogdwsqFgRRg5vTvmhfShYgNSAI7nfkXP6F/iWhwtGk4U1e9a6KMWYbi
	h+3DLuTTSXjgnqSv11pYpLHfotvpoTWguNuebUeMYSXUc=
X-Received: by 2002:a05:600c:45d4:b0:4bb:6994:abf0 with SMTP id 5b1f17b1804b1-4bb88817d91mr818373045e9.23.1796204155426;
        Wed, 02 Dec 2026 01:35:55 -0800 (PST)
X-Received: by 2002:a05:600c:45d4:b0:4bb:6994:abf0 with SMTP id 5b1f17b1804b1-4bb88817d91mr818372545e9.23.1796204154935;
        Wed, 02 Dec 2026 01:35:54 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf62f7sm75557435f8f.13.2026.12.02.01.35.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 01:35:54 -0800 (PST)
Message-ID: <7b2988d2-732c-4de2-8f54-8e6ecb08ef3b@redhat.com>
Date: Wed, 2 Dec 2026 10:35:53 +0100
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
Subject: Re: [PATCH net-next] bonding: roll back fail_over_mac if enslave
 fails
To: netdev-bot+sinfo@kernel.org, Hangbin Liu <hangbin.liu@linux.dev>
Cc: Jay Vosburgh <jv@jvosburgh.net>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261124-bond_fail_over_mac-v1-1-9caee319331f@kylinos.cn>
 <179552388563.3294.14587394953378202358@kernel.org>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <179552388563.3294.14587394953378202358@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/24/26 13:38, netdev-bot+sinfo@kernel.org wrote:
> Hi!
> 
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
> 
>   - How the issue was discovered, e.g. hit in production, hit during
>     development, syzbot report, manual code inspection, LLM or static
>     analysis tool scan.
> 
>   - Whether the issue was actually triggered, or is only theoretical
>     (e.g. found by LLM and not proven at runtime). If it was triggered
>     please include the symptoms, like the stack trace or kernel messages.
> 
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
> 
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.

Please answer the above questions. Also any changes to have this
scenario covered by self-tests?

/P
