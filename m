Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797087381;
	b=xI2RT5CCqnZqMWt4RlRsPq0k2rt/2GtDcdeAOqWu3zwDSAvKKQC+6DC1fnMjkWdKusx1
	 r4+AH4pmc6dHX3bJ6ZXEDOyItScsPqxsauXLkMXONt3bJ2/faqTzwJCFqfKo8+CNsSx2x
	 iWcDyW2cz5DlTpZ9jxhtzfQOaql6gI0l76tan/dovS869D0ddHd/Gtv7hlVRMniqDWs21
	 sq2T+j4Jb3Gvqh1UdplgEZbrtBfAp6UvWr+65ALwK99D6dOf+lGrQjWtUFcLTCEjBywHN
	 9fLnuKE8Qbk/Nu9E/9W9uOhxn1JQBe/H26X7XOYQAE1Y9SAYoe/LfJto7nZyH+H7Iiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087381;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:X-Google-Original-Message-ID:Date:From:To:Cc:Subject:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Rw/zESvXOop5nragUwD0du406Ma5BsNg0v1e47Y0h7w=;
	b=AH5WrpP31/e3LKFp+Y1r8Ri5F3Bi16D8skAaXfRJ+DE9GLcZSRBbt030WYwF7H2OKlUq
	 zp3uQFirv/2NobYRA3Y6e4lGZcbLeAhWBZfxDfgrqAqcJvK82uAzalkO6WhPux8FY/KYl
	 Y2uC/e5G/nhPoULovSSYCCDPRB7hRB+GXjJBLc/1TqfkGIN8p2Xc4DMuzlEzYs5rchguH
	 jxudLwRXBDwOaDP2BQ/xWmTiArg/DfschI/wN0FhFeCEGco4S5jAGOZ1SkILbA2BHII6S
	 HHV6nE27qVIIS4DrTBA0ahDf72hPY20XbYL8d+8EfF1LtopgZZcp9rANgqLC78hKyxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h+xVfEGo;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F2BE606A31D
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 14:56:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F2BE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h+xVfEGo
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so1396549f8f.0
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 06:56:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797087380; x=1797692180; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Rw/zESvXOop5nragUwD0du406Ma5BsNg0v1e47Y0h7w=;
        b=h+xVfEGoJt0J3diAEz57KphTZBwQepg+2j4GsN1Ko31ABUL7xckmuN+lpHlMlqEt3j
         Ltu9efdVKtZIvTGocw0MGyqWhptcSYCOnTRLACdOuxoBxphjWqyBJdltpaKJktXcEean
         E3PwBITiQll0I9j/bm+xH1NQ8FgwQgP1QOykiy3EIiPeQzfUfBmW4iOQ4GthNF3aA3i2
         wHSeP+oB28VZ7E0OLdvcRPAYhaXUYBlKtyW80J4bviTqYWPgT392jkMlKPkww4JINUPn
         T9WS3+Oo4kzz43eVrqeo12cKpjoIOATGfdtxjXsQXPc9prFQV1KKZxWCIMRgmQSiQ2Ch
         XpUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797087380; x=1797692180;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rw/zESvXOop5nragUwD0du406Ma5BsNg0v1e47Y0h7w=;
        b=CJdHwE30sQFOg0xfREMA/GJ/HjI8PCObNGAgEHBBYH9or3li4uAkpq9Hfy9BTyzOuR
         Q6PW85GR8qCTKn41sAEWEwwgRRteIxltk+S8kUnrL58NZhOEKczeLW6hLcQ6rEhq7L4u
         G5FH2VPrI2BH1ij1rdPSappr1Fi42ujXGuG9qjxM+DBHjyYk+pfRPdbhFZbDhCtJtFnT
         Pgwd6dFH6s2j64g6AQlWo+4V9UoMl5DHrCKlwlMUDbAVySILaGmcfdjhmENzvCvoHcUF
         IwuXIiO0snfZcJA4eLYkzXRVu1KziaeCLG1C7y0KISTrF/QdUEbB8K5QzT1ITSw3l9v8
         s9BQ==
X-Forwarded-Encrypted: i=1; AL+hErFn7fZc2wTYDVD+ytoJ5xpy/Y36Pdn6DzM3o4K4eXUhw/UpKRJGhp5fCz5vb/Zqm3wPqJu/6yw=@vger.kernel.org
X-Gm-Message-State: AB4q+uE51VmXF1C5gqAfpFlNr43mn0fJ+1WC34DBcfFYirU9g8VtwTtB
	Xdr+ura2wyW6jV1uR20LBlb2yNVBxcoUpwvR3XvjyBcxPAZDb3+6dYo1
X-Gm-Gg: AZFdTZdNLo34+TYANMZBX7/IomZ5BEybgFV1jTvlMRyAH10IgXwmhNo7Wcqj9bX9x/o
	sKudcY0c8QQe6DR9yNRLz4RWHlDKseGJu2zUQUsnXI7pzRhphSjVSz8g4eAHhxIKSCKIyfm7KSb
	j0sf3B7AJOExoEeSFJsDAs7NHFg7Fs/RNwtMRQkGCwSWjQS7bar57cwLn9SvsyDLeHnXLFxBzXO
	tRaccd7DbM0zpwYF0xJUtUL8fK1UeZVmpew01SrW/asdTIlZK0CtfYOggi7HuQ/V4sX7OamllAc
	o+8y1PHIuTkDF8lnZZ5huQXMcbwi38FERdemfPhU36I9RiTr2ms5nwzvTslJymztmbqxaiNLHjI
	eUbRJAk3OpSPNIIQcr3Gbmj5YTdQ9O3chNfodE2mk6KARWTanfv2KyT+3ugwhuJQnewbhIjqEKb
	RvkQe5sE3KD1H1SDZqDOeL1CtHxCJ4ZNc92YaHlhasGcxGimCcIK/rDuELIFHUSzU9QFM0uQqbM
	N2w6Y+jhwn83eq1SZjAt1QFbGtcvISb0+ioLYw8eHyP3XnP47EnCk8Eb6qaqCoTh6/kln0REkK0
	J++CJbVyWZo2D+hb9z4gKLTCrLep5DF+2lT8Wmf8l0uunFfuLKSwgGD5lqipjWc0XxLuITOAcaf
	HcYAUMdGy6pvmg8+k
X-Received: by 2002:a05:6000:2309:b0:4a6:4862:28fc with SMTP id ffacd0b85a97d-4e5572ea5b3mr2127877f8f.7.1797087379802;
        Sat, 12 Dec 2026 06:56:19 -0800 (PST)
Received: from Ansuel-XPS. (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b33eesm13214303f8f.9.2026.12.12.06.56.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 06:56:19 -0800 (PST)
Message-ID: <6b1d6093.11635741.f2518.c166@mx.google.com>
X-Google-Original-Message-ID: <ax1gkGZJkWPr8W7P@Ansuel-XPS.>
Date: Sat, 12 Dec 2026 15:56:16 +0100
From: Christian Marangi <ansuelsmth@gmail.com>
To: Alex Guo <alexguo1023@gmail.com>
Cc: Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: dsa: qca8k: hide multicast addresses from
 "bridge fdb show"
References: <179707898833.2592380.187092426537116975@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179707898833.2592380.187092426537116975@gmail.com>

On Sat, Dec 12, 2026 at 12:36:28PM +0000, Alex Guo wrote:
> qca8k_port_mdb_add() loads multicast groups into the same ATU table that
> holds the unicast FDB entries, with the port set in the entry's port
> mask. qca8k_port_fdb_dump() walks the ATU with a NEXT search filtered
> only by port and reports every entry it finds through the FDB dump
> callback, without looking at the address type.
> 
> As a result, every MDB group on a qca8k user port, added with "bridge
> mdb add" or by IGMP/MLD snooping, shows up in "bridge fdb show" as a
> static FDB entry of that port. Running "bridge fdb del" on such an
> address goes to qca8k_port_fdb_del() and can remove the MDB entry from
> the hardware.
> 
> Skip multicast addresses in the FDB dump, as the b53 and mv88e6xxx
> drivers do and as done for sja1105 in
> commit 02c652f54650 ("net: dsa: sja1105: hide all multicast addresses from
> "bridge fdb show"").
> 
> Fixes: ba8f870dfa63 ("net: dsa: qca8k: add support for mdb_add/del")
> Signed-off-by: Alex Guo <alexguo1023@gmail.com>

Reviewed-by: Christian Marangi <ansuelsmth@gmail.com>

-- 
	Ansuel
