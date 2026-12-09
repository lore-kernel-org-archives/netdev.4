Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830043;
	b=sZWMIGBXpdAY2pN1rZ6xKbodeWAD/VfonKyRXRsamd/sYP2/AEy/4sxhuYWdEqs8Md7c
	 xd5845VjnlHc380T+nqYV1ZcnYLxnGzx9PyiyNazr5ErUrny7Lq38UDVUBv/LxWRhYgPP
	 0el4fdadnw2ueWNDbcp1QCVXiUQ+Bi9XJriFFbcT/+2kYL8kg7d/X/nfUuCuPxMuzRhsO
	 y7+bAezkrXCVPSaEac8KCCEbD/PYc/lElPcuAVjsXCffoHumxeT5JXpu0THHTQJbeGMKm
	 cBYVM1QMQyTpyBd+y3+ncwqeRZZvGjjtnHZjCd8y29U0mM8Vsk+FIcYq1LWH+tEFARA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830043;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=n7dlSsvBtb+qhpA4Mu8cvh2xMx4xpxJER7qghn2iecY=;
	b=eMPJr4kWkmNjM2ZuLHMD5ChYQK6pJ0n4tPVzCS/5KEbOqOakVdwnjrDjxt+LyUVQl7tc
	 DELBnReC8k69vZtP7najtNganw4pAu7P6lP8LcWluCjDuemkpE+KxznuUXmaoXf2DxFxP
	 RcIUNpwToNi3AdlId04drdihk0d59BZNrl5tO5uU8/3mQVf/R21AEf9GMwgPqdzG5R1ow
	 xtChUsKdx7PKlQVc3YUtCzb9VrPyfjrhqxP922EDyXJ+8oVnV2velR5JJ81JgPPQ+Pi5f
	 Z+i5ps9FNtbNlo9q2TH5r0rWfuv3o4z9fsKFUtN98wNecjvrUx94bu3r7Sy3joXUdxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=soKL806d;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5451606A68B
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 15:27:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5451606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=soKL806d
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-386ab9ab619so1777088eec.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 07:27:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796830040; x=1797434840; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n7dlSsvBtb+qhpA4Mu8cvh2xMx4xpxJER7qghn2iecY=;
        b=soKL806dQ/B48pVC+DoHLtieG3Bpu5KkvKtrbqjOv+AabHWIVl2wm3RoRGCHAPPS4f
         NHc6Qfv3tZ8vqrkVfksWylE1hkgS8y+6v25h7IPnV6dKFQ0qkV/ycKghvWvAGkJQyL3R
         7KD501vskMuJEvpiZD4cTRp2Y3EpeqbEQ7Gs7oMK9Xyv67xR35au2casRX3dl24Hs7ib
         W4HrGBchVo7Yiit1xSxaLh6QCO1TrH+sGqdJFNJuOIOadv1RoX4wh5v49djhGobgXox3
         qV6vjgBpJmttZeUt0GcMseOscaljmx2EXz5Oemlo8rMn//SBeI1A0LhuWoyI9cJ/5Ysz
         IZTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796830040; x=1797434840;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n7dlSsvBtb+qhpA4Mu8cvh2xMx4xpxJER7qghn2iecY=;
        b=hk+pvvW9Rrifh//ppS5ksm1hAOY4jrlrVtoCLaRopfdBzTdguPwlepLUqkbgnM6tf8
         r+VlpvJve6J1VKur/t+jOKJXcnM1v4xiSMNQANW6mTHGrddz0n/95jJIqZSFGTWTaiY8
         d9OlcaQi/+bK2ubzBQ6eIdUpDAU4vDtOS5+0ycxHptpxH1x/1fjAD6elFb+Qy9s03HsO
         ct5ywnrwm7l5uzU2x/jSicMu8nDd1/V7eeSelbAiESSVvVLYuh0jTn+vd+zeADyY+MT4
         1qhCRGGp3sN1VR7oxKG6lQFhLPkNR2bnwR5Wu6Re4iZCqmXwywKMhGmZX5EMF421AlmW
         +YDA==
X-Forwarded-Encrypted: i=1; AL+hErFjI31BDHREXso+UGXkzTJhTZXhNih5Z5fN08tN5NYSEEn9jHYHKLl44hp8B8E3ZY+XGlL3n9c=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ySVJeYaoUecI3MdStgOyzzabB5fFXVSvxLRXZzaTYj40/zlw5
	R9vgbRMwHPxD9oS1EJcZu+fREVdF0Se1javgubISjaK4qb2VLo0wcT8y
X-Gm-Gg: AZFdTZep/4bJq9ysOvaJqJW0fvVUfzETs9IItozgJU291mM7bT+/n31bBAYUp9t2QVQ
	yjopzX4FZbHBtOeNGhllmHDLQ4E41/U/vMY2oYPOU+bPE0t1wV94HGXH6JXS4Q7DlVa3pvMHudD
	29VwoSMv8cNKW7QLv8Ik6K8JotY+PGavMNcBmixdr5YXOVE4phjZHcdTANgIApidy0MOjKoxlsW
	GXWhqsoJZkHJbuxIIVUXrXcDRWrWqHUf0S5xTJhOCnzLJYdf1JoKqLee1qIfw4z4aFwNTN4woqy
	TfD9lam/HlMl1KCu7ngokayoGWMeHJ7vFsvvsVlrYgunQWmvP/RCbIy3dAjyRrtG/qtmsJsh5Ty
	i4JEKBMCalKm3i0F0Cr/jV4oTHu5hijQcGFCD++kynqejzVedCFYjp/9D2h2nIs4AfzIPJGiuE1
	ungZ1xxbqXgxrDTzNNXb06DokMzm27zhmGI10mwoRgcxNxGzx+3pBcFoN0Smeri3VVSunn1DZeE
	9CnjzR9qgwrF82CaPkIdr0F1UADxLeetwcJTPEAnhJYTA54QtAskBAirkMYNXlw/PUs2QtxcNNl
	FNMaCVkpaMAm6ICR/6LLS9VR0zxd9Sm0yWAkR/8ncIoOlBuLfpqSpQ272xVs
X-Received: by 2002:a05:7300:e60d:b0:389:c43e:5e0a with SMTP id 5a478bee46e88-389c43e61f0mr1896584eec.37.1796830039900;
        Wed, 09 Dec 2026 07:27:19 -0800 (PST)
Received: from ?IPV6:2620:10d:c085:21c1::1205? ([2620:10d:c090:400::5:c753])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befeb416sm12121214eec.29.2026.12.09.07.27.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 07:27:19 -0800 (PST)
Message-ID: <8aacf729-15a5-4fca-9e53-e04ff6d178db@gmail.com>
Date: Wed, 9 Dec 2026 07:27:18 -0800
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
Subject: Re: [PATCH net-next 1/2] selftests: drv-net: netpoll_basic: report
 the number of polls
To: Joe Damato <joe@dama.to>, netdev@vger.kernel.org,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Shuah Khan <shuah@kernel.org>
Cc: Breno Leitao <leitao@debian.org>, Matthieu Baerts <matttbe@kernel.org>,
 linux-kselftest@vger.kernel.org
References: <20261208192840.2808568-1-joe@dama.to>
 <20261208192840.2808568-2-joe@dama.to>
Content-Language: en-US
From: Mohsin Bashir <mohsin.bashr@gmail.com>
In-Reply-To: <20261208192840.2808568-2-joe@dama.to>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/8/26 11:28 AM, Joe Damato wrote:
> Print how many times netpoll_poll_dev() was called, to show how much
> the test exercised the driver's netpoll path.
> 

So just to clarify, this would be the count across the entire system, 
not just the DUT, right?

> Signed-off-by: Joe Damato <joe@dama.to>
> ---
>   tools/testing/selftests/drivers/net/netpoll_basic.py | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/tools/testing/selftests/drivers/net/netpoll_basic.py b/tools/testing/selftests/drivers/net/netpoll_basic.py
> index a4dc68c828cf..331cdf46edca 100755
> --- a/tools/testing/selftests/drivers/net/netpoll_basic.py
> +++ b/tools/testing/selftests/drivers/net/netpoll_basic.py
> @@ -290,7 +290,7 @@ def do_netpoll_flush_monitored(cfg: NetDrvEpEnv, ifname: str, target_name: str)
>       do_netpoll_flush(cfg, ifname, target_name)
>   
>       if bpftrace_any_hit(join=True):
> -        ksft_pr("netpoll_poll_dev() was called. Success")
> +        ksft_pr(f"netpoll_poll_dev() was called {MAPS['hits']} times")
>           return
>   
>       raise KsftXfailEx("netpoll_poll_dev() was not called during the test...")

Reviewed-by: Mohsin Bashir <hmohsin@meta.com>
