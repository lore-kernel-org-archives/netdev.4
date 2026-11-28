Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795884547;
	b=ISjSgcMREkOeff/0oZZRCz7t54Jw5qHxVx0ACUdCVZ3sA7PBso2+fkdOUJrcFnP8YiwS
	 3xhnXExruwa2NEc3XuUn8ALdJMKaMLSYB80+gqe38nqzvI9Mk71vYSfo4V6yCEmYW5Z5D
	 /apGJShOWtYZd40oyQZ6suo6okQVNwZ4zdiS80ibRvfkgjD/lV4WiEi90RtDGKSpwbYwq
	 FabPCkqIy0EQIXk6eEJeO8kaJul6hlpII0fuZkBfm2m/GC4JIQDwuPNoaOO5TjX9VUTec
	 tcy1FsLIQbtz1CEaPMi0zbe3cBhgspnfuisqwlRe5UNpqEvHXy4l5lOZSu6vyw1Wi1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795884547;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=8OqGmw2SGfVamCZPfshvrjdEmwowQ0IvqMg1UoSlGds=;
	b=Oma8wdQLH8YHCQbH9RV7PF6hDEEBExV01rLk2XXLffb5gv0jeb2WQr2nx6A8hqyDURDV
	 EQTWtRKmpq48xWTaepvRD46KW30LzD2uSDlAPFn232pzwWew9uZNTwWEf9HKvxrT7gXys
	 zb7l7cxfYH8rojQu9pBZHH4R8s2149yqaGvfcNt8yM3rK3FjLNRJovpUVG4mZlYY32g1B
	 3gapTmO86m5hNCYRseFfMwkZxNwkW+R7PFOASBEYUG+okbUcKLMlLGP0KjjBOnlWLb7hj
	 heP14XyUj9WNk5EKefr7MIlcWU5pxT+UaAB8K+WmBERdNdbpimEXO/JQctrEJdJlZQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=NNPOuEnl;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A097606A321
	for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 16:49:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A097606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=NNPOuEnl
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b8a1f59d5eso12034255a12.3
        for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 08:49:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795884545; x=1796489345; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8OqGmw2SGfVamCZPfshvrjdEmwowQ0IvqMg1UoSlGds=;
        b=NNPOuEnla4149HTj55clLGPcI2MmPBNdbmLkQra7cL3fe/pwivLkttNmE12cxMJ9va
         sxn8mwbFu9x7luw3fPrZIti1I6ZFNRNuKOp3ZM2u8ujdMTc7QPHJmwZ/6DcbZNyCZ9mF
         Wq9Cwcwq4IdMXlJ9/DcB5wYWU5RzLsLZX1wugI6lW2rTM/B6k6jrrf9sX+uGg4bryhAX
         z2aSyNUU6ucIcqymmsw9lVtI3+cQgOecAzwME7sJFaVZl/q3E/zzxp7kkLH0zn9QzXb6
         E5pKV30LtkUeqHDPFLxywGcDNFH5WPuG9d7M+yC7Of5DVxNJuhH6KnVldlLUIqgxma9x
         t8hQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795884545; x=1796489345;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8OqGmw2SGfVamCZPfshvrjdEmwowQ0IvqMg1UoSlGds=;
        b=XlhjhjU87ND63SABO2v5MyN/07KbEBZhIcLrORTWbb2ULuNWWPqEAoMUKW/UT0Jnr2
         p+tDywo8ZbJYSgrZgQAAHw4x7MHqMZTzGGRGytMZ/nMx6nDxIxgU3Goz31EU1rasO90c
         M26diCHHFhv0m3qFgu5S+9W8lJRvRjWrzeGQfnuAR2UjbwAlBPwiAIQkgyXwqecGtEDp
         NWi+RkxSR24jj49WFx8aZbNDzgjXucr7D0QaWrzWuxHYw3XbWL7b6JyUaZIHcnmskgqm
         wTFPBUFucbDKJqLE5Hz0TD/sfxARV1mkDiEc1mH2PYx/B9gA9cp46JJYAcUFuCIShpmL
         XLFQ==
X-Gm-Message-State: APuU4Z8oqZMeMAHlXf3F27qQCPxhrj30HWIAYzNVy9/G7ujWDoDn5h/K
	LhYUaEEagNI8BlFrxnzhVA+BVx/TTIVcZ6fUXfXKUdtqm2bWSU+RDY8ug+tx9v59bA==
X-Gm-Gg: AZFdTZexzCxwoNN8JoNUm1Cx+DbtZzLmcassqjkGktrUBo6iES20dd+ZNzAUv9f/0GI
	2Ch9rRFdfjfgwlK8IZl+C/Xy0BstGD+eSoVbfFeC5SH8IbZ36W8wnt/IMBzsa8vroC6B0viUzKe
	VqQr8x8Bzn7HFx9OxvpFge9YimP8KSbEktoccv6WdanQFXM25SjhAVbyUJkFnVxshoLeW+1jo3V
	Db7EO0M+zvJ+vAwWqxGmNYKBYVg2jE7yF4t5UalIn4T3DZzw1kQxItqlK/cHvLv4lYAc2lVn5KB
	PF2luYPoo6lpYLDbMKIXBxJHKLOFV3oqmq5QCQsctI+rIJPE41xRmVD8+mtRwrngQJDzAHG8iUk
	QMx2qscFqLC0szcUJ/J+rsrZ2+lrB9VkemPSKM3hQPByMs6h3ircYHfDyKLb5zTJ7bgKC402kK0
	2ZrkBPTE2K4AfPN9JwTjPDhwlr0dbJYsqv50mc/POeUEFd6msa19n+spk03X2HkQftEDrwG7PCp
	8bXxhvRJ4AhOaqGwE/fDr5biz9Or2uxcGKnkygKLJe9KxwdezaTo6zIYN8jgh1D5bkdlfQ2FlAI
	LYyDJ6tAklonkqwTZSKMwEbevUpUf2kDI3v3W/OB7XSMlQJHKeDrf07JczwhQ083gJ1lDiLFKWm
	/cBrkf7xqHplhruGyXybEAh/FmEkmsHvP+MxrHuhDlBZbhJEHM+GxLw19GDy1gf0TbPxb9A1m5v
	35Qe2HOx0zK94oO0kk4AIN9jLJ/Gz9EKKiiGLKJekFelYZfSctrGgOQ3np3m2Y4GfKvLD6Cn8NM
	rRrK/FprSdGavjyC7kAEqmDQAy4bTt9QSdtBZzWQa4qMJNKPWQqAXPhjRVE0+/w2yfRXrYxD6xW
	jRSlomH39bbig8EPzTU1YT67Z1evs9it5NE=
X-Received: by 2002:a05:6402:400d:b0:6b8:7803:30ad with SMTP id 4fb4d7f45d1cf-6ba37e648b8mr20120651a12.16.1795884543964;
        Sat, 28 Nov 2026 08:49:03 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.145.248])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370e78a7sm11806825a12.16.2026.11.28.08.49.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 08:49:03 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: willemdebruijn.kernel@gmail.com
Cc: netdev@vger.kernel.org,
	davem@davemloft.net,
	kuba@kernel.org,
	edumazet@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	willemb@google.com,
	stable@vger.kernel.org,
	hassansultan@google.com
Subject: Re: [PATCH net v2 2/2] net: gso: fall back to skb_segment when fraglist cannot satisfy checksum
Date: Sat, 28 Nov 2026 17:49:07 +0100
Message-ID: <20261128164907.3052292-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <willemdebruijn.kernel.609ac1383a60@gmail.com>
References: <20261120044733.222627-1-willemdebruijn.kernel@gmail.com> <20261120044733.222627-3-willemdebruijn.kernel@gmail.com> <20261122164204.4058652-1-julius@bairaktaris.de> <willemdebruijn.kernel.609ac1383a60@gmail.com>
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

Willem de Bruijn wrote:
> How about splitting into two series.
>
> One that is not ipmr specific: patches 1 and 3.

Agreed. They are "net: gso: segment length of encapsulated GSO
packets", with a third patch that counts the SCTP header of
encapsulated SCTP GSO packets:
https://lore.kernel.org/netdev/cover.1795884313.git.julius@bairaktaris.de/

>     Checking only !(gso_type & SKB_GSO_IPXIP4) lets compound tunnels with
>     SKB_GSO_IPXIP4 set slip through: FOU/GUE over IPIP/SIT

Agreed. The filter is gone in v7, and FOU/GUE aggregates carrying IPIP
or SIT are segmented before ip_encap() like every other encapsulated
GSO packet.

>   2. Full fix (matching ipip netdev semantics): Segment already-encapsulated GSO skbs (skb_gso_segment(skb, 0) / software GSO) before calling
>   ip_encap() in ipmr_queue_{fwd,output}_xmit()

Agreed. v7 1/2 does this in both ipmr_queue_fwd_xmit() and
ipmr_queue_output_xmit():
https://lore.kernel.org/netdev/cover.1795882892.git.julius@bairaktaris.de/

>     Use skb_csum_hwoffload_help(skb, 0) instead, matching
>     validate_xmit_skb() on an ipip device.

Agreed. v7 1/2 completes the checksum with skb_csum_hwoffload_help(skb, 0).

Julius
