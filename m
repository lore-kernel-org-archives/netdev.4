Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299894;
	b=AAjtqFuYiSoxyRI3UpEe5dfxJyoFjNVDcl/gOnBpxRS2bwjfZlfP/ab84lwYllsDAhUx
	 k23rbiKihXol1EzBc0NvlNnHYhm1gTBiiuci1+046YY0gkxSz2rM8w7eA7ecQUp/4a5Kw
	 /wbpDVxO4q68WYvZ+KETLJm/D6eZzfQ2FJ4Iq7DaC2QTq+u2Szt4RPSuhGwF8ggdViZnc
	 8RTg9vTsz4X28CKcdUcqDywTVgjeuu6E6tfQYyIwbKEQkYnkP1fH7RrF0gD4HRjr4xXJ7
	 AaJO22YHZYdfTNLNiuKtJFGk41AkyAqGAYyzco37BrngGTs8cXey85FDtFbnrGbhNSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299894;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=rqNTlWgnFlwy6V+33rih9l4G5zmq2HSfLF1P0gfnQ+g=;
	b=KHXdsxdTR2+d85F6rCC6+om5NSIlLRHTCLBqziVZfq6H0XRVzP3XVKlysw7w5H8nO+nU
	 wLrlI/hayYDRqBIZV7LD3D5qqY2GeM0cT+6Bt1dntiPG7LcHY5xaSzOgRPf2oCcZhaUcT
	 UouE2qV3cDtEkkImZpJQuzTBdwPHd0kivjv09sEnZ++UggMZGdgAwJ1oTRBlbrc0cK3+I
	 ZsLy0TtOzcG2y3H1jeYp7ig3NnUrwW4TDvLimgXQ9NMw++02U8kWI6dth0su/oQOASTy8
	 hzOXTzPQZYMIwyDah+wgmfgNwOAwRmSD/O9utFwbetcOIIm261QgZFyzmPKH4W5+zjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=openvpn.net;
	spf=pass smtp.mailfrom=openvpn.com;
	dkim=pass header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=KKBEt7Zp;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95C86606A32F
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 12:11:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95C86606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=openvpn.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=openvpn.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=KKBEt7Zp
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a358881793so7659472f8f.0
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 04:11:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=openvpn.net; s=google; t=1796299892; x=1796904692; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:from:content-language:references:cc:to:subject:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rqNTlWgnFlwy6V+33rih9l4G5zmq2HSfLF1P0gfnQ+g=;
        b=KKBEt7ZpN14vqyL/vwZM6KyJnWpdUqksoFgPuKZ0Bkn1Tqd0BcIwQyvYw+688VhnuD
         xdKgKENmokxnaPHrS78bdlNA6QOaHJ28Jz1OJ20GT93tPgeUU3sGMUKBnwZgCSeKXU/m
         OgSO3geBa/zSqT24eFL3+/cU988lb+evRAwJHYaRpMX4VDPRz6INfFcEQebm0jLUkSn9
         +3QQNVi5wjNbC98t2zYqb1REI9GtNyJPjGth8Vk7ksyHow7/JYnwFS2E79ScqzwVol8s
         4r+UZvUyXbwsR9fd6Q9aMLDrGYb90XvgMZQKAk8Wcm/3peumHZZbDllIep5pjeuVRt/P
         hxuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796299892; x=1796904692;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:from:content-language:references:cc:to:subject:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rqNTlWgnFlwy6V+33rih9l4G5zmq2HSfLF1P0gfnQ+g=;
        b=cTb2ofcKW+MCt3gZZtD3iouMvDq8gM6cyRaZX8KedFgJtlO4F+5nROyAjsfzZt1R0P
         NGsJWyjZdzlcuWvmHBuNeE6G6w5vWFKuBaxcvXV/QLFUF2dXHbFwe1/JiPHs3ioREYfY
         j9Y76uA56SAmItO17OXJ/S/yn7MG1r9ELeas0nxcG2O+ozlNk+EK9lx9U6F/lifEPyyD
         giqsQT3qRTyIYuGjvVow8rIOES3v4iv+MK4LhzVXlCdigvjKYLc+5sFbWd7arCjnTVs9
         KAQS+TIrOVxbxUMXnPo1paIcOn/qadPY0+xnKc9ia54ItC5CP95/323P58wYjYBmwllx
         DxFA==
X-Forwarded-Encrypted: i=1; AL+hErGZyKBzXxfljT1qoKnfp0jTYak8UL7lUHyMp9VgE7vSiZQIeTCF7YwuHnS5Bt2RgkPyVr3A1Sk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9t7AELPPw5PJiQM/Ma2cRprpgQKS01W7nFC5H52s79jqYQRZTQ
	IhL6GU0it/ytDn9/au4iTXx38VvHgRCd9bGBTiQovG/VWed8fIUFFbyhAcRXufZcHKtwYzNNOEm
	6PHU9qE7GmcANz0gZnRqbCwb+cb+Cayzw8YUXZmyx1POp+6x05qE=
X-Gm-Gg: AZFdTZd49K/pAXvb+DCRLctrO9zm1UPRdDl6LSTSUCC09u0y9JAJeld7SisGNux9GjE
	Rk8y9nkjBMVTH/10vbyeI9umhREhxFXycj6uWAKkGh7h2KiGdISY+aPYmS57V3MaQcLddcS/4I6
	FIBXfkwWFP+Q5PrvQr0koV2nB7n6cDXjEcHXw9xN/sh5ECxh59H/pqxPi6riMxaclUH39Dg/nLd
	Y2aDXORC14wbFFbLuibOzEWaj6U4F4/OI+m3egJvNW5k58GtORgqsabzJUk8ytUY8sQL8QOndhK
	DC4M4PVdabGGx3AC2rA6sf/nMjbZjEWBaOgGpAxVX8hFYwfgdAYnxVKkjhYkFUICc7HnG4sFnn4
	KI7ErepgW2Ma8g29/Afiv9kVAuwHo/BOE+XVg9Nt58Zt5LwX7wShAf8PNdTUxcNRGSGGthlMyDj
	tXx7pbPcNE2NKVAlKPqcHw0ZjNBvgLcnKgPS2PFNRHPhIE8JA1UIT8vxsrCYLCa4bnrA32BrQcu
	WCVB0Y2X44nwcJt77w1MC4fZcS84Pyh3zTwsCP27YQ6yMF8WgJYnFKwv9N5paXE4L8wWdKYO+Ps
	zNKCOpO4Ee9GQyOsVl5Z062UcNm+fs0pWdLQC8ZzYf84EL742TX2qou1EBXen00=
X-Received: by 2002:a05:6000:4a14:b0:49d:7e8c:e89c with SMTP id ffacd0b85a97d-4abb6a26cfbmr80384649f8f.42.1796299891906;
        Thu, 03 Dec 2026 04:11:31 -0800 (PST)
Received: from ?IPV6:2001:67c:2fbc:1:f04a:8d4:7500:8584? ([2001:67c:2fbc:1:f04a:8d4:7500:8584])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf6804sm83836366f8f.10.2026.12.03.04.11.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 04:11:31 -0800 (PST)
Message-ID: <724fe803-c093-49b6-b385-5b02b7b5daac@openvpn.net>
Date: Thu, 3 Dec 2026 13:11:30 +0100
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
Subject: Re: [PATCH net 0/7] pull request: fixes for ovpn 2026-11-24
To: Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org
Cc: Sabrina Dubroca <sd@queasysnail.net>, Ralf Lici <ralf@mandelbit.com>,
 Jakub Kicinski <kuba@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>
References: <20261125002239.1191542-1-antonio@openvpn.net>
 <187600f7-06dc-41b8-94e2-62b06ce2c528@redhat.com>
Content-Language: en-US
From: Antonio Quartulli <antonio@openvpn.net>
Autocrypt: addr=antonio@openvpn.net; keydata=
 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
 ifS0+hzvnPVD9wXa9kdjO+0H
Organization: OpenVPN Inc.
In-Reply-To: <187600f7-06dc-41b8-94e2-62b06ce2c528@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Paolo,

On 03/12/2026 12:19, Paolo Abeni wrote:
> Patch 1, 5, 6 and 7 are not net-next material at this point of the cycle
> (likely regardless of the specific RC number): low impact 'broken since
> day-1' changes are targeting net-next (with no CC stable).

Thanks for explaining the policy a bit better.
We have more fixes in the pipe and I was wondering what to do with them 
- but I see they will mostly all target net-next at this point.

> 
> Even patch 3 is borderline at this point due to it's size. Any change of
> a smaller fix for net only to be reworked later in net-next?

We'll have a look. Then I'll respin the PR with 2, 4 and possibly 3, if 
we manage to get a slimmer version out of it.

Thanks,


-- 
Antonio Quartulli
OpenVPN Inc.

