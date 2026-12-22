Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797902574;
	b=4UOIYDCw1DvC2HQI+eY1w6dFFLUkMYnDYtvlvoHj37jfFJ+gyGj5ozhaqW5wUW0obBWJ
	 oIS8XjCwN6piZfwRoBrD7jpdUM3b1tgVYT+yPkwQCeAi4GK/+63YTmDPk9DbbzbUptnGg
	 +dQQSSSBoX2+tERP4selXLfD61nEjqTVwGtNeYz35mY1ZfhrhCuoLg4e5W73apeR0hXKA
	 QqCFPcHy4M53aVGDUAVVZhg1+8mezSVmLckISuL2aarudOrMQJGVUpYnm4biZB84p2LnB
	 7GhH+8llap1+XUgemvI1EqutiQmMI3uCCoyPCew24JoVXQ/u2WVBwnAx6By87bviHew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797902574;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=R+9GQqgTZ/K8V77L0EPcyRC8/QmXbd7SXC8E+lenw1I=;
	b=32jzcyynhSn1PgSLyvU7qO6wwZYOHZfPb6Mpk/r8o7SNhSLxBvT6SieeC9wu/WIDsuAt
	 CFUd1OEduzYdycjoET+qBFJGQqDhO/tJSnUJk1/LsitsdgTtw1jQZyPumMqRFFmO1Cm6t
	 RfviZ8VXvGEE4DN2KpTiNKOKNr8FdMeKk0u3EUsfJgKnndj2Lr5Z1BtXhkOygbY1SOgGt
	 HhyhZCy+h6npztaPvlDZRis+LsTTzxWwxkY0L5z80s2aHrTCQeZ8XBqMKUIx8GFSM/pPu
	 3agxGeORoeschibG5QBBhLTB82TQHIw52qV85TfXwDtRIqJX5uP/VZScB/t9fwwRhbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fGRilFcd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79D8A606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 01:22:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fGRilFcd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F21951F000DD;
	Tue, 22 Dec 2026 01:22:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797902574;
	bh=R+9GQqgTZ/K8V77L0EPcyRC8/QmXbd7SXC8E+lenw1I=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=fGRilFcdinX8c1zl9tBTSgP/dFOF5EBVmo3m9pSRn8yLcrv/yqUOrL8OoPSMiFvUB
	 rQff21PVKkNoxWpG9lXKpRnftVDomQ89keJDg90ntY69LUVi61232b3e8d4SAkAJHW
	 6/KehNKIsPNvjMWCG2TlEe4CeuXO3gk+/X1qapDNVud5GOa7IELWZxId+5Nym3s8c8
	 pXTmOPUJaBvcuFtwuks2btqqXcV3qvB7d+br7OHFGhuDMjBXNfKkdC9rjHCaoQmzl+
	 fJ6U65LMqHzcnhUEA+wtfpl2YgJuZkZEX1la2MbswzJf7fS/up4Y0t3fw5FrgW2fbJ
	 tGrMGa7YNH0fA==
Message-ID: <540f36b8-d691-4231-bc0c-6b33de9bb9db@kernel.org>
Date: Mon, 21 Dec 2026 18:22:52 -0700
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
Subject: Re: [PATCH iproute2] ip: lwtunnel: check for the seg6 HMAC TLV before
 reading it
Content-Language: en-US
To: Stephen Hemminger <stephen@networkplumber.org>, netdev@vger.kernel.org
Cc: david.lebrun@uclouvain.be
References: <20261217174111.160273-1-stephen@networkplumber.org>
From: David Ahern <dsahern@kernel.org>
In-Reply-To: <20261217174111.160273-1-stephen@networkplumber.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/17/26 11:41 AM, Stephen Hemminger wrote:
> diff --git a/ip/iproute_lwtunnel.c b/ip/iproute_lwtunnel.c
> index 91cc772e..bf15de4b 100644
> --- a/ip/iproute_lwtunnel.c
> +++ b/ip/iproute_lwtunnel.c
> @@ -120,13 +120,15 @@ static void print_srh(FILE *fp, struct ipv6_sr_hdr *srh)
>  	else
>  		fprintf(fp, "] ");
> 
> -	if (sr_has_hmac(srh)) {
> +	if (sr_has_hmac(srh) &&
> +	    srh->hdrlen >= (srh->first_segment + 1) * 2 + 5) {
>  		unsigned int offset = ((srh->hdrlen + 1) << 3) - 40;
> -		struct sr6_tlv_hmac *tlv;
> +		const struct sr6_tlv_hmac *tlv
> +			= (struct sr6_tlv_hmac *)((char *)srh + offset);
> 
> -		tlv = (struct sr6_tlv_hmac *)((char *)srh + offset);
> -		print_0xhex(PRINT_ANY, "hmac",
> -			    "hmac %llX ", ntohl(tlv->hmackeyid));
> +		if (tlv->tlvhdr.type == SR6_TLV_HMAC && tlv->tlvhdr.len == 38)

a lot of magic numbers here. Are there reasonable names or sizeof
structs for each -- 38, `*2+5` above, and even the offset of 40?

