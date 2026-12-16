Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797392220;
	b=PUHdxXBhffxMQaGcpiKMMKrXYi7owk8jx8cIjE3w8U0ZAJyCb/8hM446y79eP7tIXC++
	 fhsU+0H3UcjP2fMm9P//LiqbX85ICKgoZvFPa5lmXMP8H5vVNAkBNMd7Y3bXAtw/xE0bh
	 t3fWWAOqfTpvgHPKN0KbQmzGfweocL33fGhBsm/6tyn8mI/vtzEP4RClsTML78onxav9s
	 s96xKNfT+ObHmJB5oth9eHpz7V+/JQFaZDe5DHfOKmRuBw01aMWgRAXdP8eWPWpm6nwYM
	 dLAGT0QevN9ExUpgTUD0yMsHWsxM4RG3ecwbXZC6uPhU9Y95Db8R2EayIEwPX6i9Oyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797392220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Wa6KSJjWwy5Yg+mq6K6R/xYaGO/P9vF87baboRzaajE=;
	b=TMNpDnStwDU3C6nNWB7n5hu7F3wIMyNGoHv3qP+CtahefFp2lSay8LvDw6lo2YZ7TNlO
	 V4MphNwiS9G7NCF/UoyFnIJPuirj0LX1im1Val6zEzGT3dLZuoP0B53ILBPgXDIQQ8E7z
	 cJrMWApRASOzC3MM105oLdOfl9KyLTIof+cHEg090AHWeEYsmQxQptU5JjSmbsS0xeIMX
	 U2Sxy8BsiOAeMdGMCHmi6j2MEgFGhYcGwOl1t06tLWdpBFJNfYOeFN5LLr2Uz1ZqjIfup
	 raEvbx6f80QRYO39XSEhBofK0Fta5ouqYEhYc8LxT6eblsMZklWJEJh0ucIBXj2C0Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sAQBKqeV;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C98A606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 03:37:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C98A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sAQBKqeV
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso2031136c88.1
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 19:37:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797392219; x=1797997019; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wa6KSJjWwy5Yg+mq6K6R/xYaGO/P9vF87baboRzaajE=;
        b=sAQBKqeVYUYHsTihSSDdcUMSBAo9s68pvwYov6t8kaJWeVT1Cs/jpfeO9PuU2JrMYS
         T7sCpSHDEgOJlXGsXahrU+fskUvfwdniLL3FvSdDzJ9zCLKWnLzsnYK5pN9gW6tiKiMC
         KXJyB9Po3n01SCGZXuTEw0F7v8tNZa9bYNabTg7SIWw1dlCyDeN5+IxeAYZka4N+CZA+
         1JENz9Q78M2PG8ELuSFoYxdurafTkEoMsrI6gY16JLyPNwDShCmRzSUxxqL5JRCExBiH
         kqQ0bzaIhCReL2+XCApeIpCwsGFPG96HE7yn/iDcQIZOn363vynM3jn3UVQCzy7MWMBH
         zE6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797392219; x=1797997019;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wa6KSJjWwy5Yg+mq6K6R/xYaGO/P9vF87baboRzaajE=;
        b=PbNLvCACDMAuy9IwS+NHiQqPJ9F58VVxEbYT/QZ/2WHMGCPUF+k3eGpohaTrXyYwTA
         5upUu/nQXnvbYYgx8rYahMxOV+TsQKUj6a9aET670Un+nplPF4Bjdm4ur5IhwAtD1Xwq
         6K2PkMUd9BDCphmxOm4r46TklEgnOgeSpfXQ2zbGyTkXzipwt034nP4t1XeHkIppwaBU
         6xdIMEQOZfjLTFFuD+sSXkm07+UzUD1AXySQ2x5SGLFRsWuX2jdygByQ6aBU7lQ9khu8
         KZbb2ubFJIwVRwB03CUWRpDzNw13/X5IUnJvyO29L3FgzGxG15vs0Q+OUFIOrMa3bh74
         wVLg==
X-Forwarded-Encrypted: i=1; AL+hErECL5JbyI1fkSrhFOTkIDMYQy3NdhfQuT+/R4U6y5JAfQA8MO7eu+bm/OI54XSK99yPgv6Ix5w=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5KnbnWgoN6EX0qHJRVOxgmX4cekjPfAJBIBWHFZCPm64aKnDS
	J5DWjjfj9Badqx3h7/yQ7kMu1yFenm7pAPNtjgs1h18+dWuBbt0+vHYI
X-Gm-Gg: AZFdTZcwTi/YRhMvDa9Ox8X1Fg5s0jRPFBdZVwyasf/CvzZomvB5vKi9vYLLlzLKHwR
	P8J5kJNMGJY93rZw56k0bJM8XO+M/O3EHkRa5dJpN5d9EC7hOhLhumyaUb6UA/T40ze59qxqjfs
	O/V2crJ73Y/uTclBb/iad41aXQPr2BnYajhiXQhL4EGb2PuQLuU+A0RPgA8cNZAeIe4GgZNhnfv
	a0y/XdeB3PxzCsDYKK6fHLnvekF6Lz7ic0R9AWyALTL4c/HX36c7cByD33HNBXuoHoDktwFIb+B
	MmGDlwhFGJyiw20x8SVhCvmYWByJaUZenWG3bxHNBfa28ZMg2R8VcW+Y7ibrF3+zYpzmem0wngn
	HdMEiQlfYDp9P8qu7z7yk/VPLCvJXqbjtfjkmePpTREzMO+SljxHhxn0wgu6G5doVwInrU1PoWm
	U1VF9psaPtI/GulJDD29DgJe7S5j0u9cwUcdDsAbaZLk74XUmzi3IqkVnWnzvxujVlICcCBNESk
	Kub3eoQtw0m93RMY7MpIEMW8lLPU2RG09ZjGn9gxrZabW9+d5dFpTw0BFlXei+kFVCcnHQp88jN
	RRBnzS0/ymQZKaAT2TK4z+OGgbgmwUDT+j9woDapnYeg95pTRcKJP/whii1dDchJHUdLvk9MP3l
	exb2yMXOgbydo
X-Received: by 2002:a05:701a:699e:20b0:1b5:d483:8351 with SMTP id a92af1059eb24-1b858793ec7mr1734567c88.14.1797392219167;
        Tue, 15 Dec 2026 19:36:59 -0800 (PST)
Received: from ?IPV6:2620:10d:c085:21d6::134b? ([2620:10d:c090:400::4:1fa4])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841f8cb3sm7930897c88.15.2026.12.15.19.36.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 19:36:58 -0800 (PST)
Message-ID: <6a7eec81-4a11-4600-808b-e0ae41bb5415@gmail.com>
Date: Tue, 15 Dec 2026 19:36:58 -0800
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
Subject: Re: [PATCH iproute2 3/9] tc: flower: print the whole pfcp seid in
 JSON
To: Dave Seddon <dave.seddon.ca@gmail.com>, netdev@vger.kernel.org
Cc: David Ahern <dsahern@kernel.org>,
 Stephen Hemminger <stephen@networkplumber.org>,
 Jamal Hadi Salim <jhs@mojatatu.com>
References: <20261215200559.1930298-1-dave.seddon.ca@gmail.com>
 <20261215200559.1930298-4-dave.seddon.ca@gmail.com>
Content-Language: en-US
From: Mohsin Bashir <mohsin.bashr@gmail.com>
In-Reply-To: <20261215200559.1930298-4-dave.seddon.ca@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/15/26 12:05 PM, Dave Seddon wrote:
> The JSON output of a flower filter with pfcp_opts shows only the low 32
> bits of the session id:
> 
>    # tc qdisc add dev lo clsact
>    # tc filter add dev lo ingress protocol ip flower \
>          enc_dst_port 8805 pfcp_opts 1:123456789/ff:ffffffffff action drop
>    # tc -j filter show dev lo ingress
> 
> This prints "seid":591751049 (0x23456789) and, for the mask,
> "seid":4294967295. The text output is right:
> pfcp_opts 01:123456789/ff:ffffffffff.
> 
> The seid is 64 bits and print_uint() takes an unsigned int. Use
> print_u64().
> 
> Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
> ---
> A filter with no mask given shows a mask of "seid":4294967295 before
> and "seid":18446744073709551615 now. A seid below 2^32 is printed as
> before. The text output does not change.
> 
>   tc/f_flower.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/tc/f_flower.c b/tc/f_flower.c
> index 6fc2c6a1..81e43a70 100644
> --- a/tc/f_flower.c
> +++ b/tc/f_flower.c
> @@ -2795,7 +2795,7 @@ static void flower_print_pfcp_opts(const char *name, struct rtattr *attr,
>   	open_json_array(PRINT_JSON, name);
>   	open_json_object(NULL);
>   	print_uint(PRINT_JSON, "type", NULL, type);
> -	print_uint(PRINT_JSON, "seid", NULL, seid);
> +	print_u64(PRINT_JSON, "seid", NULL, seid);
>   	close_json_object();
>   	close_json_array(PRINT_JSON, name);
>   

Reviewed-by: Mohsin Bashir <hmohsin@meta.com>
