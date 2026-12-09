Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796846649;
	b=knVIMkrmGLN/rlIpTfjaiKFALKGMGGKBus7gaSUmOI5Hm0owEvR4iVL9KWmbtP1DWzhS
	 S2TTsYuAxL92soMQhoTLt/JvzoOznHo4o0xL0fdA329/BhcckK5+6B/lR7GGtizlTfJdg
	 0jbz1vESjaVtURkORd2ffLhBdL1qG7XeFuT0r6k0TPigdRO0LzJ67wDPAmGWQZAcAedMg
	 O6dq/t4jtRY5PgfAizi7N5+kz4YO0onBi0Q+3G7OgD+kA1YNiRlouiCwzkfTLcwYuPWu3
	 a+T6chyqMgCa1EQHoakSnVPcPrfFJgumDKK9550JwEKRCR/cHIJHM4R9w8e9/vESW1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796846649;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=8b/Klhcen8gydllCOy3srcMztMhTRel9UbiLLKakjt0=;
	b=Ru7LQ1dlpOQ6g0mY60HSzX634of8HSokAn+AajFto3LM069UklchB/H51AU4EpfHMrlJ
	 /wo3TP3v8qXtgdZCnd44yg9bwKXMKglud7RkozKlzb1bTANE7Zd6wyE+J2MDfsPnnptf5
	 hSnV+6xedL+6ip4MCT2KDmhZ2Z2w7FcqhYOPYke/ME3Pq11wnVJu0jg1D1PNvwOigB+uz
	 4vWF4tIeRfWzIzGU+QdnEY3BUccCTtBNDiNImB47Vi4pCccLek7X35xIGtFVYTQ3bsfvW
	 8Xf/3XskgoInmB+LpBrlbvTDCnTtpl29dHMT5Lnjx/TItEkvE0neCHVHT5Ni9fTjmRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fsSAs6bD;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BFB1606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 20:04:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BFB1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fsSAs6bD
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b41e5a1719so764785a91.3
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 12:04:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796846648; x=1797451448; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8b/Klhcen8gydllCOy3srcMztMhTRel9UbiLLKakjt0=;
        b=fsSAs6bDz6g+OLk8ctj9u0oMmw7OIp0Q0tjnl1VWpN2+kCiAXDPfDYbxUdLBlz5djf
         cvFwBdKeUHaC4pP8zu9VdDY0fGRsrZXsVxeGeyvuBk0GnLpu9dbTkPfJN3AW+nzOlfPO
         AgAkJQ3vDOL0s49Yv5Qb2hEaA/RxsZzw0M3xRBm1JxT+JG3v9dZdYgC7TPyuo+mhbwgr
         sqahm9CLO+UEsa1F+WmBBdo1xubxJCfcwXKwlS7owIKdJFGAGB0fENEAU/PmEJf5C2g2
         9NfeqwGjvy51pWo6aYBPiRYbcecf6MB6LZ3lYKHTaPkUqJVgEK3kr6nFCNXVlv7+clw7
         6bqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796846648; x=1797451448;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8b/Klhcen8gydllCOy3srcMztMhTRel9UbiLLKakjt0=;
        b=H1h6HSgYCInS8p53PxFw/BdCTNeX7u3iFtdy5swsc+yprDAQJun4Hf0qDCqvFFWdnH
         +vzg1MhRYj8mUqlWpdEYWiKxwIRmZKF4zmnkO3eTY8qEy4zseyfYvOlw/tygYOIxWrld
         1KZzhBGcpkz6Mzjqjdlm84oniQUvjASI2zRhpyHLgN/ffHGZiVv4pNKUb4lgC5S0E6Kd
         NR9iauvMJeft/LArTdqN6AXsDrRgkE2QnH54BL3NTtHSOvKnvbhgCW1NgrB+GE9dT0Fe
         QOYytQj/l8YWZ7Cic3SXhAIHyOenB/m37RIH3HgJ4nJ1+int15lQnWlHQNVIBGCNSgjx
         5Ixg==
X-Gm-Message-State: AB4q+uFxAGlesc4sS8uykhch/Ab6PrwpEt9NqFBb9m7xzwnmwwyd7ilA
	YhulObVgYnDmi20Em3A4mkelOZQHEqKXBO61cywVPgtItdhycoaEWiVaZwGII8FQcPc=
X-Gm-Gg: AZFdTZejTJqafCQCDTvyJKTQuovgNw3EQZOV7jyEgDN6D9olq3U6g1hqWtEuAYFcZNP
	PwPeBua8z3NBY9gQYPV5WD7xQAX/z4fDdnR4Rmvv9TTZcw0Q4VEtWKOvkT3DDfX4pxaEALa4QDq
	kKRhdgsGBBJaty7uSnmbwehZO4HXrHrbmOO7ctjiphhZ8baJ1ekHAngjMXe0Uf+B1inUeUEC7fi
	KzK2QY7L/X8EQddCqPUQvwCT7LCDC419KcDvlc0WIJNz011MuLTkaSP8T3WAsZTHq9pezbVoZo6
	feHKxNcbpAxVVIkQX0uxprPLZS2TePnNb8bDFfGXEtRl3ZZ26hZ1pV3fXcTC2ZLp2TlwyGgrfGR
	C0sMmeTf/VyzusKfYBTKRPP9ScbJnoLUTxDT9tbOCrppqkLfNHU7gB5Bzj/E62N10O82v38UdE5
	myNpb7vOxR4yT3MXlUy+qPQZVBdrPY2EemT5Dhdb++FUUcyELr0ZnjQHFEi7LBU0mAYjf50NYYc
	SkuLNuyFx602sm1Z8G2nVgEbEe/VPZj7pUaSFoD0yMuBmzSZ49VZ01ugmj/
X-Received: by 2002:a17:90b:5803:b0:3ad:d4aa:8559 with SMTP id 98e67ed59e1d1-3b86f36fda7mr3617795a91.17.1796846647962;
        Wed, 09 Dec 2026 12:04:07 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d398a1bsm622880a91.8.2026.12.09.12.04.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:04:07 -0800 (PST)
Date: Wed, 9 Dec 2026 12:04:05 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Dave Seddon <dave.seddon.ca@gmail.com>
Cc: netdev@vger.kernel.org, David Ahern <dsahern@kernel.org>, Ido Schimmel
 <idosch@nvidia.com>, Nikolay Aleksandrov <razor@blackwall.org>,
 bridge@lists.linux.dev
Subject: Re: [PATCH iproute2-next v2] bridge: fdb: do not truncate the
 brport ifindex on flush
Message-ID: <20261209120405.40dde986@phoenix.local>
In-Reply-To: <20261209182919.3045778-1-dave.seddon.ca@gmail.com>
References: <20261209182919.3045778-1-dave.seddon.ca@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed,  9 Dec 2026 10:29:19 -0800
Dave Seddon <dave.seddon.ca@gmail.com> wrote:

> Keep the ifindex unsigned, as ll_name_to_index() returns it, and send
> it whenever brport is given. Reject a value above INT_MAX, which only
> an "ifN" name can produce.

Maybe better to fix ll_idx_n2a to validate the result.
