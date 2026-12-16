Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797392446;
	b=RAAmbAYIwUGboWLYrhJHaimbdk61OIW03m9HU6ztE7ufs3gP9DpOlxQN2N5Trv6doIVb
	 rA2hpmRQ9S/XmZiVtdXQ0OzlYidHAykmlCX5MovxvW4Ktok8GlCBhnx7mqsyIKrEWz0Bq
	 9Yp+gALmD5s6dPlysmkA2Y+5pdPolrclbAuyLqxU5156iYaFe9vHuKfUH6SqvFh/l9rPV
	 0Kstl+zls+OMuGZokE6r5FJIS7ZdxMrBjZ/QFP5ARJD6Ctgvdu02pIAFAsRBLhISS26w7
	 0LDunhV3iPwoGjSlx0e/NfyZIqSXrTT3Mpvzg/MnyE6J1TdD2qViyCUgnxA1mxht6iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797392446;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=+UQHD488glSvcN8UQ24B+UU5LptoYp/q4AllCQcO0uk=;
	b=apWLldD3Rpp3oT4baG24bOwa2ARBqoBs8YDX7XY6zNOfMhn0yGiUhp4FLKnZYqqjC7l5
	 dQtXOXEC4/xkcFYeCAKz19GoMnOaRZHI8L/EnsVbzeS/o5mP5LLmBPP8TaCWvQBb68HCw
	 6rdgqcwyCF/sWKMObuC9P6U+LaOmvoeF+biSafkYOigiBgO1350+e7YT1YrruLnGPEmv7
	 Nt+FumZWWhxS5BtEBz1xUsYxgVS5TRoWj9xsejMAkgXz10UPmDtEK7tuJAdDT9yy8FEqf
	 l0NhE9Z8uZtA9eaM/zjFztc3OfE+NH6DNiHP78i0sJU+ErCnaXM+CuieNrZINo1yeTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xLIvAVwG;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CFAB606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 03:40:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CFAB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xLIvAVwG
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce170fb9dd4so900384a12.1
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 19:40:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797392446; x=1797997246; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+UQHD488glSvcN8UQ24B+UU5LptoYp/q4AllCQcO0uk=;
        b=xLIvAVwG3oeakhEj3i7it9sClC67SCD7wWOngqdwjA1YBMoZDcLRkiwZUPWLygIoC8
         m6xWmL8Am1xp/Fg9jpb4co5MuehNf0Axej5nd5ik5l0EijYJ3Ubf0eZK7jOG70huJxnx
         hMRGdnmhKrNnYIMekW2zq19/xbze8VpACpDBreqBMCgSQCEbFUygTUXnuWwLRUTJgBnr
         WsCoBKeOqnK69hth5Ud007c6J18T9CENzgb+4zMi650QklV+fjMA8MaC42hSAFt5tlFx
         KeoSOwZ68VwPDxwup34h1aarLCzH1QThk9Y6H9e2Bn9J/CkVXskJvfQU2bY4YAvIlwqm
         fThw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797392446; x=1797997246;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+UQHD488glSvcN8UQ24B+UU5LptoYp/q4AllCQcO0uk=;
        b=V6dQWEF9FXgdunlmOIRbkYLc+GVh84V4cjowNEX1nrzVaiyAOTXm0z1h58G+zisvbV
         vSZW9FlFb8Hj1S2bpNJHGjDY6J7C7xj7UAGLwMAqbQXD3paxRxuEjqmnBHA+CFYWR4YV
         Pw8HGbRdMN2sn8U3f0PEcxjEuMUZ2Ci4hvWPUtOwLVXSZP7gh63uPy4zM5vRrVY9ZVFS
         QOPSq6K5ec32Hen4LzCUGjFBSE7ZAvZuyQPKEGhB1ln+MswCuuEcgBcww+HJ24LMzety
         kzeXahBGzcfwUVt94ncN3yzo2Nl2dYMzu7ZA00rggrpOJCbbJEnFzWmRWXJJoULYo9vb
         t4Aw==
X-Forwarded-Encrypted: i=1; AL+hErFha/qhCfJqdeza+3PyOkr7E1PmoYOwZyNo8PKao3ihv5X860G0TDgRtaXx6tXetF6g3zDAdzI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJ5SBYNSacOKmLnf+Q9jlLnOaxxfx0xv6kqDbBt/fyGs9hPXRT
	EqSsH8oUGnDAT94fZ2BdMWevhzQDuJn9B13ux/LFJ/wxfN9cY5Mq4xuo
X-Gm-Gg: AZFdTZf9snkYxInmMxYl61OykNKn8CBcB8BhpHpg7FkXZrnAb9z6Y7dcdszCvRQQJD4
	M9J5yOHbFqhrxKL1zJRCrCVEjJ2cefAC+Uu0PYZ4DW+SmdApGRi4jjrsWtXXYYdDm2FGuoTkI8e
	tvJw0H6Cv/dKAAzW3gQfwzAFrGD2qwOzthmLx+nyFrzQ4tILIyuKR4FHlDl35GCAKvrNvaI5+zd
	5UHwfdgYfHfTmlIPWswgLHXFet1+F+1vzHQ/OcVZ+jtnozmVV6KpgpiQg6MsVqkxLD+vP9Havcx
	PQfpqmQphoVXaVjcL0cyl5d+CpnDDi3yEXTyT/r6v2dqBmDLLi058/fRSnX9Z7nvbtIMK8kP3Hs
	5bspalJDdT06C9hPIZfuPxEHKo8dD+qk5GDBYuTn3hnrKcONj435GYxq4GqfGg1LZk+p6gEYJ9x
	smtnSHS9NuU1RZ3H0qRdH8shxT6cDK8tH4UmN/AZ1SgmZgqyZSx7UlvCF8HJ7BLtX3W6ILK5+Xz
	e2/IGjz9u5dmaP0vYe2VOz6ZWigLNsJJw82Ci9A36GpTN8J628tDvJAYnQxkLR79IFU0JMFALJZ
	9jtjTF9kj57dUFKsocrwquoUKr5jyptzac2kH5/Mj5zM7vVfVn4Bu1+r7KXJEkB9JVMO9+NKPYo
	y2PR2r8cSmjLO
X-Received: by 2002:a05:6a21:8a83:b0:425:6871:483c with SMTP id adf61e73a8af0-4282e01b8a0mr1440074637.4.1797392445687;
        Tue, 15 Dec 2026 19:40:45 -0800 (PST)
Received: from ?IPV6:2620:10d:c085:21d6::134b? ([2620:10d:c090:400::4:1fa4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf6884asm894678a12.11.2026.12.15.19.40.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 19:40:45 -0800 (PST)
Message-ID: <dee66820-889f-41d5-b630-bc4270af945e@gmail.com>
Date: Tue, 15 Dec 2026 19:40:44 -0800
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
Subject: Re: [PATCH iproute2 6/9] tc: tbf: compute the burst time from the
 64-bit rate
To: Dave Seddon <dave.seddon.ca@gmail.com>, netdev@vger.kernel.org
Cc: David Ahern <dsahern@kernel.org>,
 Stephen Hemminger <stephen@networkplumber.org>,
 Jamal Hadi Salim <jhs@mojatatu.com>
References: <20261215200559.1930298-1-dave.seddon.ca@gmail.com>
 <20261215200559.1930298-7-dave.seddon.ca@gmail.com>
Content-Language: en-US
From: Mohsin Bashir <mohsin.bashr@gmail.com>
In-Reply-To: <20261215200559.1930298-7-dave.seddon.ca@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/15/26 12:05 PM, Dave Seddon wrote:
> At a rate of 2^32 bytes per second (34.4 Gbit) or more, a burst of
> 4 GiB or more is installed too large, by the rate divided by 2^32:
> 
>    # tc qdisc add dev lo root tbf rate 40gbit burst 4gb limit 10k
>    # tc qdisc show dev lo
> 
> shows "burst 5000000320b".
> 
> The burst time is computed from opt.rate.rate, which is capped at ~0U
> for these rates. The kernel recomputes the time from TCA_TBF_BURST, but
> that attribute is not sent for a burst of 4 GiB or more. Pass rate64 to
> tc_calc_xmittime(), as htb does.
> 
> Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
> ---
> Before, a burst of 4gb is shown as 5000000320b at 40 Gbit and as 8Gb at
> 2^33 bytes per second. Now each is shown as 4Gb. A burst below 4 GiB at
> any rate, and any burst at a rate below 2^32 bytes per second, are sent
> as before.
> 
>   tc/q_tbf.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/tc/q_tbf.c b/tc/q_tbf.c
> index cbe11025..728e6189 100644
> --- a/tc/q_tbf.c
> +++ b/tc/q_tbf.c
> @@ -217,7 +217,7 @@ static int tbf_parse_opt(const struct qdisc_util *qu, int argc, char **argv,
>   		fprintf(stderr, "tbf: failed to calculate rate table.\n");
>   		return -1;
>   	}
> -	opt.buffer = tc_calc_xmittime(opt.rate.rate, buffer64);
> +	opt.buffer = tc_calc_xmittime(rate64, buffer64);
>   	if (opt.buffer == UINT_MAX) {
>   		fprintf(stderr, "tbf: burst out of range\n");
>   		return -1;

Reviewed-by: Mohsin Bashir <hmohsin@meta.com>
