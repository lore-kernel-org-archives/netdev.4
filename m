Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864728;
	b=vPk146vaHzFEXhk+DF5EPxG+ymaMZ+VfOH8isFiY/406gE86yKw5u4qPc47+Zit9k5yF
	 +/+GCix/vQQH6xL1jmx8hM9/6uwVbXUHuCdSb6h4TpRhJDVpc3WhLijWMrNmrs/Dlkvz0
	 M7DOovrB2yjKIco56Yo9ZCOvvM/9NsWS9iW7u4R+q/JK2SzoqGGDza7NFNNa1zShsXv51
	 jU4FCU1ZGCp+wNYa1M89TEL2uThLcOM36QnrWC8mlpnWiBOVPOTLXhDGacUfVPEcfWr7e
	 FGpi9E6x3IwaIxSJYBEhoMouB4cKf4Vvgd52sq8dbe6lAknNg3YwEACh4ZWUeMDs7vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864728;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=uHhat25I5SWFSaoY9ANT5M0fGz+MzJeOnG07BLb2H7k=;
	b=x/vNsdywOwu5548hm0LLIEePV0mw3lj3ahPi8QwGq7cHFo45nzD+DF3IvaVigCK3zcuw
	 drU69CElx9/4y3WOLosXWylZsEC+npU8I4/Bc2yyPqWrfNssZuBEc0DY5B7EBY94+5viI
	 Td5hUN7tw987XImM/TTD4NjVrKwM94zGrZ2CB87msStkdj71jM0kE3NqlWckLBeS5ZhO+
	 BPGLfaX+sEfM9Rxeypk2FIhi5/Bd4YNDi+xh4IFODa9i0baJYwHgF9FKakUs41oUXSta2
	 lkwcjHZraF7lj2f4CqWO/9y4BKRS9FBCo6VgAo5ertVv/y1dLeBdJaxU7g67Mf1pAWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ieee.org;
	spf=pass smtp.mailfrom=ieee.org;
	dkim=pass header.d=ieee.org header.i=@ieee.org header.a=rsa-sha256 header.s=google header.b=PFUcNG6S;
	arc=none smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4140606A334
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 14:52:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4140606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ieee.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ieee.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ieee.org header.i=@ieee.org header.a=rsa-sha256 header.s=google header.b=PFUcNG6S
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-72fdbc0d8f7so879581eaf.2
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 06:52:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ieee.org; s=google; t=1797864726; x=1798469526; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uHhat25I5SWFSaoY9ANT5M0fGz+MzJeOnG07BLb2H7k=;
        b=PFUcNG6SaJr6oH+wfpbylL+uG57hCMWGhUg3n05CPJaz1Q9LyMKddWwcbHp6WRPHWW
         15giTR6Ua0zsDE+OoE+aC3l2oUGl4s8VBSoN4K9rUHVXzqWGT1+dZYq6PwdvBfKxsbx/
         sb9YSuygXQOnmyev31taNfhIIwnrdAzeRDmc8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797864726; x=1798469526;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uHhat25I5SWFSaoY9ANT5M0fGz+MzJeOnG07BLb2H7k=;
        b=lHMxtVLOsBpAhfGIpWyQIGtjnrdo/+44/uby671QWXR36Cc2E+oZc3sXGFAU/oCPPz
         78dAZjqHfT45eCXSw2BPb9fLSQTrAw6fOHr7b/5aMKbokv4GUtIRe3u/erfBj5EG9XAc
         m8MHDFERdDwjhey6ZbWTnnu2say0MRm7sMZyRvhbxh+sC3EWWWqzucjgKvIwmV/F6MxJ
         4hiD4lw55C7TsY0s3bJVUBfxllGudZK3VP9tQfc4PUZTuW0vc4AWYyUZ9nmUJ8FTW587
         xUqf+FU26wJAaYAPPsxyvW5x73gdTsj/sgF/unHhl7n2ssABaV0zN/ckoefdhob/8K1F
         8w3w==
X-Gm-Message-State: AB4q+uHOiCR8b26nVe6GVa7Z6W5TtXoTN1gxKhJiBUONsszPjsrRSjLJ
	dvDHPI17v4nRA/w44n4EfFf71+41RrOYCuPOAFV4d08cBiqPHpJG1CmSRLF7CNww16iG7F+YZbK
	9gbRTyQ==
X-Gm-Gg: AZFdTZfV/k4aOhBwIwj0Gf2Du0JTOy5HSOSTEBryyewlUEIpHUubgo51KmuTsD+/nrX
	fmVZN//VhOf7AYX9WMC4IgY/olQSiq0EugbnQllceXoS69CC5CL5u/89raN/78pYlsZPVXhSPUd
	BbHUJzOzusWV3+C6CdShrfFHSAP/VW+1eHRvwfVClicSBHczzoneG0pM5lynFu38UWDDvV0KJpn
	PV7nTcA3d7awJAFnbMxhdTyMb5xBNJYIN7tHFyy78VFKNv8mpVc9KCKwX2pGaXq2f4w/XF0iA9s
	gP/wE6yL/Th4Z8lClBMH7h1TiWj0y0wQ3Cy8JWwCk2OTKvAy+GUbH5CegygvzcF6nEP9yScuc42
	Fl4NsLo+bJL3W8gNowqYPIk6SJR7PBppf2lBQ2ZPLVlPAjsYRHCJw92X+5V0bbwr62Y230LoBns
	nZAVWx93oD8OHnAdY7okGXni/ORiTTyceySzhvbZe7iuN7VSvaR0gdjAv0WyNvYylUnZ5lvSDXp
	G9d3tgwn24QfzMSNT7oO5SZV8OSRpPJZM929uh1SYjSV67r5YVc2XGOxPxeS8NGm4wB8KYtY/ll
	nzXx4oQAfe+aJBTJMxEavbiO7axyDyjdaACpOMYrqezbRqRD
X-Received: by 2002:a05:6820:2904:b0:71d:fad1:5d5b with SMTP id 006d021491bc7-72ede24e647mr5075827eaf.20.1797864726596;
        Mon, 21 Dec 2026 06:52:06 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.googlemail.com with ESMTPSA id 46e09a7af769-8665c53ca2bsm5290521a34.25.2026.12.21.06.52.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 06:52:06 -0800 (PST)
Message-ID: <fdd75c02-0ace-436c-9630-3b54957c7084@ieee.org>
Date: Mon, 21 Dec 2026 08:52:05 -0600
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
Subject: Re: [PATCH] net: ipa: use atomic_set_release() for modem_state
 transitions
To: wangyang <wangyang25@otcaix.iscas.ac.cn>, Alex Elder <elder@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org
References: <179784542789.438758.8435227566049237943@otcaix.iscas.ac.cn>
Content-Language: en-US
From: Alex Elder <elder@ieee.org>
In-Reply-To: <179784542789.438758.8435227566049237943@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/21/26 3:30 AM, wangyang wrote:
> ipa_modem_start() and ipa_modem_stop() call smp_mb__after_atomic()
> immediately after atomic_set(&ipa->modem_state, ...). Because
> atomic_set() is not an RMW atomic operation, smp_mb__after_atomic() does
> not order it on weakly ordered architectures such as arm64. Moreover, the
> barrier sits after the state store rather than before it, so it does not
> publish the preceding ipa->modem_netdev / netdev teardown updates before
> transitioning modem_state, and ipa_modem_stop() reads ipa->modem_netdev
> before its atomic_cmpxchg() acquires the RUNNING -> STOPPING transition.
> 
> Use atomic_set_release() on both exit transitions and read
> ipa->modem_netdev after the atomic_cmpxchg() check in ipa_modem_stop()
> (atomic_cmpxchg() already provides the pairing acquire ordering).
> 
> Not build- or runtime-tested on Qualcomm IPA hardware (verified patch
> context against current mainline).
> 
> Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>

I haven't tested this either, but it would be extremely hard to
reproduce any behavior where this would matter anyway.

How did you find this?  Was it simply by inspection, or did you
use a tool of some kind to identify it?

This looks like a good fix.  atomic_set_release() ensures that what
we did before setting the modem_state variable is published, which
is what we want here.

I also agree that in modem_stop() we should wait until *after* the
atomic_cmpxchg() (which implements a full barrier) succeeds, so we
know the data we want has completed. That includes this assignment
in ipa_modem_start():

         ipa->modem_netdev = netdev;

Thanks for your fix.

Reviewed-by: Alex Elder <elder@riscstar.com>


> ---
> diff --git a/drivers/net/ipa/ipa_modem.c b/drivers/net/ipa/ipa_modem.c
> --- a/drivers/net/ipa/ipa_modem.c
> +++ b/drivers/net/ipa/ipa_modem.c
> @@ -356,17 +356,16 @@
>   
>   out_set_state:
>   	if (ret)
> -		atomic_set(&ipa->modem_state, IPA_MODEM_STATE_STOPPED);
> +		atomic_set_release(&ipa->modem_state, IPA_MODEM_STATE_STOPPED);
>   	else
> -		atomic_set(&ipa->modem_state, IPA_MODEM_STATE_RUNNING);
> -	smp_mb__after_atomic();
> +		atomic_set_release(&ipa->modem_state, IPA_MODEM_STATE_RUNNING);
>   
>   	return ret;
>   }
>   
>   int ipa_modem_stop(struct ipa *ipa)
>   {
> -	struct net_device *netdev = ipa->modem_netdev;
> +	struct net_device *netdev;
>   	enum ipa_modem_state state;
>   
>   	/* Only attempt to stop the modem if it's running */
> @@ -382,6 +381,7 @@
>   		return -EBUSY;
>   
>   	/* Clean up the netdev and endpoints if it was started */
> +	netdev = ipa->modem_netdev;
>   	if (netdev) {
>   		struct ipa_priv *priv = netdev_priv(netdev);
>   
> @@ -398,8 +398,7 @@
>   		free_netdev(netdev);
>   	}
>   
> -	atomic_set(&ipa->modem_state, IPA_MODEM_STATE_STOPPED);
> -	smp_mb__after_atomic();
> +	atomic_set_release(&ipa->modem_state, IPA_MODEM_STATE_STOPPED);
>   
>   	return 0;
>   }

