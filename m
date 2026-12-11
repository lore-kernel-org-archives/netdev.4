Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006965;
	b=DAfPGpt1gu2AoSZW3K2tCmOm93BNJk5aGRU4vPLCQe61iSHkDiSqHI9J1H7u0eH5zsQD
	 g8+n+he0JtP4Rwe1B/+3G6rrj5erH1xYcKND6Vh9gHpoRE8+0KEfqvNTHdG8VupQ/UHWN
	 PR40WW5pX1uJLJKfSBQrtnZUJylP/XCLxCUQHGx9rUFIw8D9zulyjt11IuK/UAGmcdKg3
	 mpswxLs1xjVZj0eJ2tp0qYCqg9+Cw892IUjI+CW9rndkQwEC3zGqZJkytWpH8aLQXXhD1
	 deLu8fQ3KtwhOa2s5O1hg7iTnD0uO/Yp8b4M2ztDAxcT/bGVWCyjzL5Hc/0D2pj+Gvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006965;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=h9sQZm30QRpJM3m1tmFL3qM+KBzfwFd3n8r5VodaVeQ=;
	b=OIWEIDrgtwOicz+gflcD7Tjgq/7Gy+aj7OUCGSqSOSV0BxFmF64TAfPoCvRjz48wdwkv
	 NR7awS05hDGASugIOKaCavaHzK95hdXh/5z9MHTPKThM+OxK0s/bBHAxvossZeTKN0NtB
	 vIHvAdIBHqoSiOPFWRFPygqMoxSbfR214gnkP6klMy8uvvf1AlPhv9345NXZ6slMpwtcB
	 R0mLNoa9sEvs33B1juVIU6vFx90WwVrOZvfDAQL6dXswAY0595kSjbTRg+CsZWCG9O61v
	 OzsPlp4GvprbKDo3YhRyYwe8KCBgPQ3Ds6JeKr7pTWF5r8fKuBOuD2x5CCkMFpMlBNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hEvNxdrF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36966606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 16:36:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hEvNxdrF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD1621F01562;
	Fri, 11 Dec 2026 16:36:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797006964;
	bh=h9sQZm30QRpJM3m1tmFL3qM+KBzfwFd3n8r5VodaVeQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=hEvNxdrF0kaTo9aSzPqOuc1mY43huDzsK1qra97SBKiR79BA1gdJkdgavYm9+x7AZ
	 iu1avrQMlpPrE0ifNAUtgw6Ce3HkFr6ch/nzpNOcLINK1G3UEuAVlmipFa1hHFkOMK
	 84eNpiH0aY27hqaZR3QK1Lpv1hhk3LHC02ptbWnUhC4PQhPFY/puR1eI7sgBoZDk44
	 CndXDKOutJJ0EU7CAnVpUblo4MS8y/fG7p+Q2uKe4+4kgFWd9QnU0KVl8DShRYscKh
	 TCJivGThYDxc9LV1P1Hd+DSd+6plYtiqcGzr1jEuaIUKNPI8T/1iUXJotyyqNehWUn
	 ZaHRPHGEkDozA==
Message-ID: <219d8755-354d-40d3-b395-9b36f7c078e3@kernel.org>
Date: Fri, 11 Dec 2026 09:36:03 -0700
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
Subject: Re: [PATCH iproute2 0/3] ip xfrm: check reply lengths before reading
 past them
Content-Language: en-US
To: Dave Seddon <dave.seddon.ca@gmail.com>, netdev@vger.kernel.org
Cc: Stephen Hemminger <stephen@networkplumber.org>
References: <20261209033739.2472028-1-dave.seddon.ca@gmail.com>
From: David Ahern <dsahern@kernel.org>
In-Reply-To: <20261209033739.2472028-1-dave.seddon.ca@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/8/26 9:37 PM, Dave Seddon wrote:
> The xfrm printers trust lengths that live inside an attribute: a reply
> that lies about one is read past, and for alg_key_len the key buffer is
> alloca()'d before anything is checked, so a large value crashes ip. A
> stock kernel sends lengths that match its payloads, so none of this
> shows on a dump; all of it is reachable through `ip xfrm monitor file`,
> which walks a file of netlink messages through the same printers.
> 
> Reproduced with crafted messages: an AEAD with alg_key_len 0x7ffffff8
> crashes stock ip (SIGSEGV, ASan: stack-overflow), an AEAD or auth-trunc
> with a short payload reads its key past the attribute (ASan:
> stack-buffer-overflow), and the same for an ESN bitmap and a security
> context. With the series, each prints (ERROR truncated) instead. The
> other 30 crafted messages in the corpus print identically to stock.
> 
> Dave Seddon (3):
>   ip xfrm: check the AEAD and auth-trunc payload before the key copy
>   ip xfrm: bound the anti-replay ESN bitmap by the attribute's length
>   ip xfrm: bound the security context by the attribute's length
> 
>  ip/ipxfrm.c | 59 ++++++++++++++++++++++++++++++++++++++++++++++-------
>  1 file changed, 52 insertions(+), 7 deletions(-)
> 
> 
> base-commit: 06b62d179bbb5b62cba965dcda48a613dbc59416

applied to iproute2-next
