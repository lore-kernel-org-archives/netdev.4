Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810630;
	b=GdZhqdCCQ67q1AbYXZgvKgTCsb7i7OSitKjPA9M/MaG6c3ZgxeVtsTOHLiNk+hmuMGHW
	 XVJiXG2XwD5/B38g4l9UNTIjqbblTg587fjsrC4q07zBRCoWlOU3xPgoVcHHTwdBkoWQR
	 vVkXBTexptKvpVMXvHXhHj1BBXOknXYEz5a9oX7tfK3HoCJsycZEhIBblGmdsDaYSXAJJ
	 Voh9T0ed9pCOpow6yjjrpzs+ZIQl6Cxxyts04AskgS2K8A0VN87BjrCmQYlpoIFDfHVFv
	 j9YYAGRBZa0DlhI0YaAukTVO+xIjhFFuE54ZlDlFkCZPVKBApFz/ryJfJKqdKFMOklg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810630;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=8JVJLjSE4I27yD2oZS4cpAoD41syjg6M02OsQAqAG/w=;
	b=Nlws6U3rUuOzRhSwPWsGuyDyF3IkkRoq0R69HOzIqSIRiWCaf6niene96ePk5PzJ75X2
	 JIYCwD2HYK+4SmO8Z1Pk9RPKxtQNcwy43MOV4oIvDNRlaTNjRNS9uhNHPR9T3Gs1aebuk
	 2k1p/+VdskYoMgrzJjY0LH53tuObxvmAqBi+HW2KB4mUnzPEnrwPKx+42R1Ex+dyrE+/j
	 pt0eYvxq49phPd8tnJ51IPnmIV/ROjztOMAwx790aDu5IeGLYTt22yYBgy1nMp/fnsOpI
	 nMn6z58AxZXvdCJSab5s5UTBlrWj+kT1txMI13kD81Vn/i0wdnL1+omYNOop94H/DqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b="hjN+j1D/";
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F259606A32D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 10:03:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F259606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=hjN+j1D/
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a357b1c649so450432f8f.3
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 02:03:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1796810628; x=1797415428; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8JVJLjSE4I27yD2oZS4cpAoD41syjg6M02OsQAqAG/w=;
        b=hjN+j1D/b7YL5M+zoU2GRybz/Kig3dqypprCJI1vni0tMmTijMWB2WbYuEdtr2z3SG
         yL0Ww52yW9eHb2M8ymxWElq7+dxwdsfY6JIV7BGrZRgVB4sA3pKC1hkY/V1D6KvLLIfo
         JVluw/lQmHZktrtiy7J8R5y0rFpjBtCzJnofs96LDqXFMkiu7jNcExYyMIHPsf7joT5D
         TGxDS3lggHGT5G+R9tff8gFsWM5ytrwlM5oRaN5R9KxCbhiPqvC2cj2gnfBfWwt0gEVk
         hr45B0JreTi2rv8dRNktmU1IjjK3BAt1L0/DQU7BpaCiXbkE1CF+W6Dl+KPrnqFV+HNy
         1Wtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796810628; x=1797415428;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8JVJLjSE4I27yD2oZS4cpAoD41syjg6M02OsQAqAG/w=;
        b=mpe7qsNt5f6+xMnlG89LtkWz7VDglHrbx/SAhcokdAjpfHYm5WeM179mIWa9Oiqv2i
         JRHtuZ+HhcdfsnUDueHDGMdRFVO+nc9unkOrsURHLxDrUfvzDfAid+Jwirr1IOLEyYu2
         PUZL/ghtctyZBsn5ITZpDKAG8HG56sAQqOPoX/ix0keoPKynnC1xGE9wsVaXAjNLnpXh
         edFvWshfLAkUTsfY2nXlD0gecLl1r2ubhKu7EMi6RK61iqP0jxvQlzV/3A8Zw5FO+au7
         SzSN0LtQ4XngO/BmT4NJ5uuhv1d2h/KWCm1dufSd9UMn8YLu1x5slrB4ezc8T2FTHIrc
         QuYA==
X-Forwarded-Encrypted: i=1; AL+hErG5tpW0S+Prebv+7rBiXJGfww9fxqCr128+VuPilWQDH4ea4JgEw0g0y3vRTZQtDapKoiuJisE=@vger.kernel.org
X-Gm-Message-State: AB4q+uH41sgueaTFDJsKMMy5KJLPzXhpKTYcmiQ1UI6RnJ4b56qTg8EB
	73J9/OmjevY1val4RCXc2KqCHhYVW+YueYKe3SkLEArFW1QPmZ28MY2ihjAFcCi5zdcMJfs7v1A
	sP0jTGJs=
X-Gm-Gg: AZFdTZcNrcp3S3PupvtAYJuiCjrVxWODBT7IycA5aevO818OPe4PKLX/YmG5UlM8AwN
	G94CZXLWng/s+xlIh0O+HnWP6fKzaAGGmHOUTnbRweBuIb+CaI/6z2WWkJpGHPI91JDgSFSOQpm
	aIXimt8Njm0dHMtZ9lrbn52FYMJ8UTBn8IMmXMFEQjuHPMGUQtlOz0Ns4YkmKlNs9YzEgU9ouE+
	xZhX7ftlNoDBxUyZy/215xJWbiPEaMHBk11Xn/sEfPJupip7D/6MultAKicx4c3+8oF6OMCaNDC
	uEJA+FnqLV1NFBptyXnoVNEKH1VhIjpzJD/AnzpaVH0rp3Nyue1W+Ni3X5mHPhAXEDdjPQOXMdw
	O2vNg7h6mhm1knchVh01lLKxs3X8Rh81L7VMN1MudQU39EaOk6cCu/2vkudUw+qIuVlP/bJO82n
	vLac32oJssHxVf2MsLJVzdqwgToP9SKaXHhT53oCUjw+jtIMVFNTi5mp/U8ppItWgxkwFalwzSr
	KlOpMJt17LsXZNgrF8p0DH6MmutpcB1VDD/mv7xiLqiD9yaccHn5luLzgnZZC2ubkU4226DbwIn
	Kwhs0v+IAEt4Dhh+YynFPfZnGH2J6s7DmJAmYERd//r/gsVMhzFmdKDiNA==
X-Received: by 2002:a05:6000:238a:b0:4ba:e268:831a with SMTP id ffacd0b85a97d-4e040bf7578mr4213427f8f.6.1796810628071;
        Wed, 09 Dec 2026 02:03:48 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c81370sm5517292f8f.51.2026.12.09.02.03.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 02:03:47 -0800 (PST)
Message-ID: <31c368b5-4f48-4a6f-9bc7-91ef78d5f444@blackwall.org>
Date: Wed, 9 Dec 2026 12:03:46 +0200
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
Subject: Re: [PATCH iproute2-next] bridge: fdb: do not truncate the brport
 ifindex on flush
Content-Language: en-US, bg
To: Dave Seddon <dave.seddon.ca@gmail.com>, netdev@vger.kernel.org
Cc: David Ahern <dsahern@kernel.org>,
 Stephen Hemminger <stephen@networkplumber.org>,
 Ido Schimmel <idosch@nvidia.com>, bridge@lists.linux.dev
References: <20261209010023.629652-1-dave.seddon.ca@gmail.com>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <20261209010023.629652-1-dave.seddon.ca@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 09/12/2026 03:00, Dave Seddon wrote:
> bridge fdb flush keeps the brport ifindex in a short, so an ifindex
> above 32767 is not sent correctly. The kernel hands out ifindexes in
> increasing order, so a host that creates many interfaces gets there.
> With 32768
> 
>    # ip link add br0 type bridge
>    # ip link add pa index 32768 master br0 type dummy
>    # ip link add pb index 100 master br0 type dummy
>    # bridge fdb add 02:00:00:00:00:0b dev pb master static
>    # bridge fdb flush dev br0 brport pa static
> 
> leaves the port out of the request and flushes every port, including
> pb; with 65636 it flushes pb instead of pa.
> 
> Keep the ifindex unsigned, as ll_name_to_index() returns it, and send
> it whenever brport is given. Reject a value above INT_MAX, which only
> an "ifN" name can produce.
> 
> Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
> ---
> Tested in a new netns per row, with one static entry on each of pa and
> pb, then "bridge fdb flush dev br0 brport pa static". Entries left:
> 
>    ifindex of pa   before          after
>    32767           pb              pb
>    32768           none            pb
>    65536           pa pb (error)   pb
>    65636           pa              pb
>    2147483647      none            pb
> 
> "brport if4294967295" flushed every port before and is refused now.
> 
>   bridge/fdb.c | 7 ++++---
>   1 file changed, 4 insertions(+), 3 deletions(-)
> 
> diff --git a/bridge/fdb.c b/bridge/fdb.c
> index 05f093b5..70fc9a57 100644
> --- a/bridge/fdb.c
> +++ b/bridge/fdb.c
> @@ -758,7 +758,8 @@ static int fdb_flush(int argc, char **argv)
>   	};
>   	unsigned short ndm_state_mask = 0;
>   	unsigned short ndm_flags_mask = 0;
> -	short vid = -1, brport_ifidx = -1;
> +	unsigned int brport_ifidx = 0;
> +	short vid = -1;

you should keep the reverse xmas tree ordering

>   	char *d = NULL, *brport = NULL;
>   	unsigned short ndm_flags = 0;
>   	unsigned short ndm_state = 0;
> @@ -894,7 +895,7 @@ static int fdb_flush(int argc, char **argv)
>   
>   	if (brport) {
>   		brport_ifidx = ll_name_to_index(brport);
> -		if (brport_ifidx == 0) {
> +		if (brport_ifidx == 0 || brport_ifidx > INT_MAX) {
>   			fprintf(stderr, "Cannot find bridge port device \"%s\"\n",
>   				brport);
>   			return -1;
> @@ -912,7 +913,7 @@ static int fdb_flush(int argc, char **argv)
>   
>   	req.ndm.ndm_flags = ndm_flags;
>   	req.ndm.ndm_state = ndm_state;
> -	if (brport_ifidx > -1)
> +	if (brport)
>   		addattr32(&req.n, sizeof(req), NDA_IFINDEX, brport_ifidx);
>   	if (vid > -1)
>   		addattr16(&req.n, sizeof(req), NDA_VLAN, vid);

