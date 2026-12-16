Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797392130;
	b=AXHRj6iLXIN4jRn3vPDtU1TwM2q80FCJ5C7MOfl7UBXuGik7O62PGtwv28W96rdhSKS+
	 3Ej8CDdFW2olImaLwC8mYK5B01IhZY/xP6CM+76D6oOzb7SBQrgvbS2PUCbSW3T+ztEAL
	 L6TYrfDeKaXw9fdi8A1dgraBLIv18FCggsgYKbSm49+nMEsPwuN8LhNJmi/JARYzMboL2
	 oPUV3cPzgmutXzyJiAN+cK65gOAq1YItHsIBQwuieX31/bUO9egygMc6Hs5UTi93OHLsD
	 iBMgToBvfjrukVgZshHWQdvoqHwKuTRaJeXrrkcIXZihcCcxUm1C22Luh9o9gjXnm5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797392130;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=pG0RMViXwu0JqpwLCqeyWotLG08e7LsUgrssw+wL77o=;
	b=n21bCTEDjUSJWMmqr6usWX6LtawgZbGykSoHkY5+9R6gd4KrnP/Yp7X5GsgsmmFvWrIZ
	 ggpSoeEvjPPjjJL0trNri+D0OEj+yJeA1F4WfGMWqDyB+4BLMbINqOqDD39Nkt7DPxmv2
	 aKKj3N6KX3PfAf4S0IO4ZdhbGnkiKE0JHmot2Arrt8ZKmv5bEEDG3MXzP7Mh6TKihTTNv
	 ajSNx+i5/Ucuvk9MeF073n4GqBcxfExP/2TuLcXNoDIi1KIppamLwR8efB647SmE2S0LO
	 lPNiVx5nwFCBuHwbQaOx4k16RL1U46ySonn08UHYevrrzxMPgqL9L5dVif4ltNlgdbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gro6DIHy;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CED9606A32F
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 03:35:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CED9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gro6DIHy
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38a456f1491so3885897eec.1
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 19:35:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797392129; x=1797996929; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pG0RMViXwu0JqpwLCqeyWotLG08e7LsUgrssw+wL77o=;
        b=Gro6DIHy3HoImia6+AsQWFnxibBUZYZKlnRbB232ucaftQc0K1XJaUWGwV1+jiz0cX
         q5sitS08m4DwoDOue5xKifz7CWT3JWUUUxpuVPC8hKhE9mFdjGoMeE6O4JINXxT39yXg
         xQ+K6FDqlThJ1kw8i8wLVbPkXC9Xb/aDHxhJL5ptWXpra2axMFagfv7qeaH85RrRcWDn
         XmzvD+C0ObrBnm2187BCYTdokihUMgssvC9ZCeHgt/o8F+SXxK4TRW6rE5HL6KF5dzsY
         29EmIUnaO/BiGDDQzlGCMvGqtGKqiFygNcfLZzD3bWyS+9xYIWMT36NQlvMwGhMxxiRe
         UPzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797392129; x=1797996929;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pG0RMViXwu0JqpwLCqeyWotLG08e7LsUgrssw+wL77o=;
        b=Ghe8Dd2YruKhMh9hYs3LWOit2YXr8i0ggTgix+Enh28clR8bDpBnmyxvmBXOsPgKUx
         h0iWe5CNwYqab19N04h2jWhkzHvc2YkjbTEozrjZSD9+AO4s2OaUolapxizf+ozP2gzY
         kq+mV8YH6h8FP5PQ2BS+OTll3Y24thlP8ijolIkZEPPsXqD3OqnSM6YVBfua6GXByjNz
         xUulhhuZu8gzu39Q2h8saBFCjHTFl5dLUXMULx28XzBDSLHzE3yDyG/Rp+X1Ed98keov
         76en1Y7KOMXZV0XnU/Bh6D85IdbRm2EOGQ2YAqKhYJQVEdMjWQfyeEqv5KoqvuIAFLav
         YczA==
X-Forwarded-Encrypted: i=1; AL+hErFdCLcLQdmOCaC75c+2+083WWp8lMjrhYpBFiJcLnCf9/an8dr+zQN7/L2gM/vlDgJYbNKTjCg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdfYD9sLKB7Zmlon1bBGcC3z/dAoSQTMV5eAlEsPMDOCx8AFGn
	jeIFH4TzWkLDHLIntUh1m7gff+moiNMjRu+DQcAkGKnqAet7sTvOOQnqiZQkpuQr
X-Gm-Gg: AZFdTZdVk0rqbzhm9sFHuAesQUrCIuaZy8RlN8uLRtBfgYXI5Klo1pJeBqYqmvm1vkX
	Uz6N+GzHphuh5wmT317tECD1D3S5j/rtHKULeyBAo/HqCv+BEyce289IwJsX7mJdlNLp1RAWKRP
	WXUJqzw2qVuD8seOS7oT6Q8Bya6EIEamVU3GHNZZO0m1Fko8g+DOzOyT2Rb6ITc73bNeH2RAFZv
	Y4X5qWnc6E63MQix5mmbtpoUisHcsSsk8TzWiXQCyq5T+gtCDK+k1VFyv+ni5ig0+K1Lqi8/6U9
	2Haf7kav9/y//8igCJZMM6sqw0z9G4n5VH7XOSiHFnNbN7saxzfZhVXVO0P6khIDQAnU//wf46K
	oQnOD2eKdrb0QP9Mr67FXyKU4/xNCY5Jo92GWQAl1ZUn/TjdrorGmkG5rEG2JFIxXGKXlDb3aNN
	94JOG8deL5Ic1mc6Msoy85RjuQbu0Eto1MsC2zwXvWJnWQprXQVoNbWAbWYewKvcx247x1n8RCZ
	7LAWNY7IXxDL66n3l40u9QqLUsZMrxKUccUlakHnxfe7/aulxOkgWLoAJFTP9f8LyLRvTE0Jxc7
	4qyphXCaBVg72Tx5F56QmtWLOQlwGZeo6O95LV+BTY0EJvymEW0+G7sZaM9A2RJL4HR09EBwKQS
	45DdOzCxuWxKI
X-Received: by 2002:a05:7300:3248:b0:35d:4185:5395 with SMTP id 5a478bee46e88-38a546393f4mr2071362eec.16.1797392129297;
        Tue, 15 Dec 2026 19:35:29 -0800 (PST)
Received: from ?IPV6:2620:10d:c085:21d6::134b? ([2620:10d:c090:400::4:1fa4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a682d0sm9472768eec.27.2026.12.15.19.35.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 19:35:29 -0800 (PST)
Message-ID: <abbc5268-e336-4276-8dcc-7687312a1937@gmail.com>
Date: Tue, 15 Dec 2026 19:35:28 -0800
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
Subject: Re: [PATCH iproute2 5/9] tc: police: say why rate with avrate is
 refused
To: Dave Seddon <dave.seddon.ca@gmail.com>, netdev@vger.kernel.org
Cc: David Ahern <dsahern@kernel.org>,
 Stephen Hemminger <stephen@networkplumber.org>,
 Jamal Hadi Salim <jhs@mojatatu.com>
References: <20261215200559.1930298-1-dave.seddon.ca@gmail.com>
 <20261215200559.1930298-6-dave.seddon.ca@gmail.com>
Content-Language: en-US
From: Mohsin Bashir <mohsin.bashr@gmail.com>
In-Reply-To: <20261215200559.1930298-6-dave.seddon.ca@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/15/26 12:05 PM, Dave Seddon wrote:
> A police action with both rate and avrate is refused, but nothing says
> why:
> 
>    # tc actions add action police rate 1mbit burst 10k avrate 1mbit
>    bad action parsing
>    parse_action: bad value (7:police)!
>    Illegal "action"
> 
> act_parse_police() returns -1 for this pair with no message, unlike
> the checks next to it. Print one, in the words of the pkts_rate check
> below it:
> 
>    'rate' and 'avrate' are not allowed in same action.
> 
> Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
> ---
> With action_errors.t, to follow in a testsuite series, the 4 rows for
> this fail before and pass after. The other three lines and the exit
> status are unchanged.
> 
>   tc/m_police.c | 4 +++-
>   1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/tc/m_police.c b/tc/m_police.c
> index f5c538c9..cd62c4cf 100644
> --- a/tc/m_police.c
> +++ b/tc/m_police.c
> @@ -164,8 +164,10 @@ action_ctrl_ok:
>   	if (!ok)
>   		return -1;
>   
> -	if (rate64 && avrate)
> +	if (rate64 && avrate) {
> +		fprintf(stderr, "'rate' and 'avrate' are not allowed in same action.\n");
>   		return -1;
> +	}
>   
>   	/* Must at least do late binding, use TB or ewma policing */
>   	if (!rate64 && !avrate && !p.index && !mtu && !pps64) {

Reviewed-by: Mohsin Bashir <hmohsin@meta.com> 
  

