Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148790;
	b=dfZXhiaT9Dz910wznfnLjPvpCcshf6csmPJof1Wkzw02aftzjgTPnJzG+5Lwmi388rLR
	 y8lgmES0mxHa1Qhg1KdIOB0oLTu5PvxVq7oebqRfHlyoZcrt96pW1VKqtO3oIti/ZimJf
	 1VKpnqwt0oqmVoGUqLOPRqk3wiqG7XoRNoBzDmow8M50pxA6RRmN1mgf+RK49OUMiuhvG
	 uZ4RJPdRYw6dXtqFD2fVWUE3gfuEfG7WKKISQgDz3FgvgKUlTdTIsIHf3dstld1o8KEoX
	 fmyhacQE/W+8yanl4sdqmgu4UXuYwJ1M1ioodAeYTUAsX60WqXwIk5UfmCmRowmF63Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148790;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=kyqKxxpi1NJ40/Es+zLhAbmXa4xjdnedT3x6L7azJ+k=;
	b=2iajMz/A+k1BwqsyX5Tuk/7P+nCUDCVpL/hVf2xLKB3WGnGpLpobK97swgDsnopVSNMQ
	 JkwlgWqhxACCFYA71rRRFlj+AixoNUob3dcK5965yKtmcFwP8r3Th1GAICqQ2YdkNct+X
	 Dp0+bL92rTRcsYchhEVlJGJeBnQ3G5fJrCXxUzFzFro4pdU21lFzN/lVRQl6wcTWYJ6ul
	 wATkB/ZRanlC0yV8JZEHEZeosbVQs+SnBLthDNxMnLCm4gNWCZLng5Umdo5qdVUu2iWQp
	 KO249CCgUa1ueVIhkyKX+ObWtoXmjswELJPVehXsvLHhGscBo9jV5hzKdZx67YHGjDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lk2Go9Js;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DA17606A329
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 07:59:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DA17606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lk2Go9Js
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-3874cf36e63so3498609eec.0
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 23:59:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797148789; x=1797753589; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kyqKxxpi1NJ40/Es+zLhAbmXa4xjdnedT3x6L7azJ+k=;
        b=lk2Go9Jsas+cWhI2hbKuSVOhIFldz/lJsiXcEo4NqxGdINC6b7RbbtA1sJrQbQawtE
         dgaJS0zJmKY17l8V0xHVsVvXz5t58D+B3iRf+OCxDnFK878g3XMwxLgP0I7R4d8d2VHZ
         bgq3Nw8BPegeQ/DQ5DXWP73G1/LnyFLLi/CxSnWd0q8ZLIWgsDly+wzS5NGhq4zSij/h
         N7ZjRpIqJiiNprLDU87XykjBx6RplbTAszY3ghOndhN4BVTwQaRrKrK0Iquc/DeDFsAv
         5ZzNcbZyBpMsu9cKW6mVPR0YU7+5wWVRxPoQIaeTzTzHYgGAgCfhb2THgrXLoWF/m6u8
         D+Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797148789; x=1797753589;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kyqKxxpi1NJ40/Es+zLhAbmXa4xjdnedT3x6L7azJ+k=;
        b=t2ekVxSrGBk4Z/PWwQE62mC5fHfWo3RchY5PCP09dTLXxQV60BMSl/ulm8TAuNF/7s
         rrqqbCvUoybpDIYwYomeebBdz9g1QZH3prgICmliMYOPqvDEvD8mwctzcRydrCbyy2u/
         Nk7bFXNWr+vtFNm3eqhUl1GLiifs2X0N3eI8epUjVtmhi/P/ATN9cVvDHBQ3lb0bpQBq
         ycvsHt+B9rHIe9oP6yQXEMQdcBMgwObYZsQ3yEZvmxFVJxBO0Fqn9cEHLpMYokQy+CKg
         PcfOY0dLSYE1lctiuO+jhA/nfUtKka61b7/Gh4ycCx6u2Utyxb2WCF25MxC4ThA4WXpS
         WN/A==
X-Gm-Message-State: AB4q+uGVUASINDUO3cldxWgixsYTzFemOsFyJkqlveHQk59feZi2zyk0
	Z2Agp469p+FpTkGOA4Soe5C8YO7z+GSBA6CNQf2RKhVrclalsY7zmmNk
X-Gm-Gg: AZFdTZdL+a4DPNn2Z7D1CcdYkc9wyCTqDXGZ6neKmTiYz5z2kB4O4BnwpCDX1VUBj3n
	5VsS9FK8RcpmKcvxsxS9fDF+XPyG0bh8nXVCuE6w2px0fw0BT7Nv1ZXr43BYnrqy5GLsdC+vlVO
	KKdJS9HkS1NqGftH1sAqD1ycPPjhXJvxaWG8fTyB5I0SVKNydcc8TLZQEX0lhktnXYTl6E8oIHR
	PJTu7/MYMazXD/+Jo12iD6F6oY2sfG8cbRkU0u+a897HnwQohjZUQOVHbTQ3Uqg/xv791uz+hM3
	2BkEygkkZ4IqlPRSHr/1r6NqFNBRUHHrShtgV5VKjTb8wLCk/33/cNrK+LUPE9EMfMp9+vIaCaV
	PL3XIzRb3f1MCwx94fqPKm84GvHu1ELWqK84qVWzKvyIz4Tgl167r/Z/ckpZiPn1FgYrAHhjI35
	Z9Nuf5DiE9/DDpolD0NwT4wU6epc6KJX4+X98fqjd1yL1dVsrevFmH0Wlbtaqwtx8rWe0rwqF+r
	p/f8We/DaHELs+Hd6kFvKShH52JunlJLCyrirJy2U+rc8jCZ5s458org8bA9EWdwNpNjFti9otG
	ORRIONo7BUIAQgcgqev4kT7eSnk0XwycfMIkQ87MULvby/Wdk74=
X-Received: by 2002:a05:7300:80d6:b0:386:a816:ca16 with SMTP id 5a478bee46e88-389fc93a7d3mr3792087eec.15.1797148789019;
        Sat, 12 Dec 2026 23:59:49 -0800 (PST)
Received: from gmail.com ([2a03:2880:9ff:63::])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76d76efsm17239156eec.17.2026.12.12.23.59.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:59:48 -0800 (PST)
Date: Sat, 12 Dec 2026 23:59:47 -0800
From: Narcisa Vasile <narcisav.kernel@gmail.com>
To: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>,
	Alice Mikityanska <alice.kernel@fastmail.im>,
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next 2/2] selftests: net: big_tcp_tunnels: run sit
 with checksum offload off
Message-ID: <ax5Qc/87aDPtuhul@gmail.com>
References: <20261210074300.10401-1-yanhaishuang@cmss.chinamobile.com>
 <20261210074300.10401-3-yanhaishuang@cmss.chinamobile.com>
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
In-Reply-To: <20261210074300.10401-3-yanhaishuang@cmss.chinamobile.com>

On Wed, Dec 09, 2026 at 11:43:00PM -0800, Haishuang Yan wrote:
> sit was skipped with checksum offload off because it did not use
> gro_cells on receive, so no packet larger than the MTU was seen there.
> Now that it does, run it like the other tunnels.
> 
> Signed-off-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
> ---
>  tools/testing/selftests/net/big_tcp_tunnels.sh | 5 -----
>  1 file changed, 5 deletions(-)

Reviewed-by: Narcisa Vasile <narcisav.kernel@gmail.com>
