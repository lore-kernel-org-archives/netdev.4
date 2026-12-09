Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796789097;
	b=2s82OW9Vf9ar3Cdw8Nl8IHRQqRwfbSP0j2jae5WhFcXFtxQRMYqo+T1xO0J5FcWFxlB2
	 QcCZ/pMz9nFxvJf1jLmMXwud1yRU43uW0nWvP/9jbIpQpY1OXKaeIW9ruqa+U3Z5DDVvf
	 3USrzle17MA2fQA3fn5EE1oGuV4kUyj7caF/+VqxOgqlTi1NLiOvBtzEpQxOpF3l4IBiz
	 k9Xb4QdvIk8u93knxs2HMuhdtuW+zy9qV+cyYHcTjRE6XzLjV7wpZ+MiNe9zHba2wdMRe
	 /uhFly9i8T2QskTSv5M3TkMsLg4Up3x/myaF7mQztCMjcAoAsSNyupNnPyRy6lxFsvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796789097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=B2E0189xEcbfXgzRCLhaZYA9wIZaRRXAQTycFncYLB8=;
	b=DOSetu+Ixi/hhLVJzz7yuOlbhAQ+J+Xc+rNf+sfG+/bQBNQy0bZQmSpMCxXWMoIu0Hof
	 mIiXpP9glVIpyjKAnBvQkpfEr5+MtBiY3s5c8lVldyUk1Nx//QOrRMQ4JiIOVU48q/h+i
	 aZmsRu5ETumWoQc8QXRMCaV3EbFBbonJih+X5rq1XsHxZTz+7cULWgbYHQtShMWDwy0NP
	 dHEzM+83mYn9S0+bdxW/iuBTPr7U8saNI0/BUJCiU/pGWkZAadh37aqqRIEidBvQ0Smzn
	 GQY4dB7RGAtxVWAQV8qdjn6Hi6k8E85cofYG3ZVr6N+hWdTnEyvL7QDn2gkTr33h3/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W5DYjBEz;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6CEC606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 04:04:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6CEC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W5DYjBEz
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-38753d0732aso164630eec.1
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 20:04:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796789096; x=1797393896; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B2E0189xEcbfXgzRCLhaZYA9wIZaRRXAQTycFncYLB8=;
        b=W5DYjBEzUcaRUaImJ+mI3ty1SvFScNhaIzeZOhoJ0VAUG+xGwoDIy1MRDWuUxPt79H
         HrHODdjs+JkPA92ejAtA7HejpGCR6fFDt/9oi6dn2CTT5t7367hoN/Ah9yTjtC0ZAVml
         r7M7wq2r9LJ5wEpPN6VVH5FkZsEcpYCCJ2UyfVyYsWq5gyBX7qsYLFZYRfrOp8IdHN7l
         /Xgu+9oF5NF6NlAb9rDRvzyP+FE+pFTHNiStu7kCapr+qbw8Xf1Ussbu/xIeIXViRKXY
         BPAsRuIUFLY7+UY4IAqUteIgvEiZT1r5rghdGrUeL3Q8Zyv8FGjmVO8C3Ol14Jsu5XBn
         DTmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796789096; x=1797393896;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B2E0189xEcbfXgzRCLhaZYA9wIZaRRXAQTycFncYLB8=;
        b=c+X6PuIDXSPlgPgs5OWtTmKD6L3FPE0nIdYeNIfd6g7aF0E2CFNv080jjXq3+eCqA3
         vjsemRWy1uedGKC5+Sh7mDyzI4IImnbjAGLs608aQ6RMyqxle05GIaGLWhkp9Ctz3HIQ
         xNnpgTBCF5KeYvP8kLEziv1niUgZMc9+Tg2CB1G8YxwUMeYxJeUMH1gdVMULPYNc9tpf
         w1pNXCAniZYrxzHRsQya52gb6ZDEyJTZuLxyMWTWpHB3JNeJb815e7R/A/c3i3ytw/+q
         0OE1Ao8Oqc2xTGbt5XWVu1XUWgmsIvbqpIokChr/2v79weuNV+zVWpRrbrqBx7kA9hcb
         x11g==
X-Forwarded-Encrypted: i=1; AL+hErHuKb5W+XHhbXHWTi/eCSd1Ey+Y3qrPB0CtUpX90w7c3bkV55OnaK5Zap8vmhuE6e6Epx3Y2bM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGshCvRH5xsW6P2PEuJO5Byi9X+HdN43hJmIzAfB4U6G2mRj+iP
	FibgVyY1xrUsxS+h91sNwLN2b1TklAKKI8iHiTIvDW7y5NCzts59W8BF
X-Gm-Gg: AZFdTZdUnvCiRjnTXlfdBz6heFHsZpjrjyGse08o6Rrp/+ef3GfRV40yLCW06XjZMTX
	O7un6LDgvdDkHSfst0uzQGsx56Yywm4PUbcMlogtfjvaHoZjWAIhW3G2Y34myXy9Jvejc3Pk/LJ
	7IR/lpAHP1tRMARVlju2E4hgNwf5/Kp1OronuGMF6WMzSvcNvXDgnE+q2gt3fqsa9mFU/9tiSP9
	fC/84LzUrTidogBkwW3ymJF0ikjnap0p4p6+fk0nHCCzgZ4chygL1blNu2tGHrBaN3HsxNNGau1
	saR6lJ9Vr1Q4RbCZwxLyYZupGOxzSxISrfTgXXr2Jq0Tvg4t2OFXBJ2/I2DRpmdLl+dZO1DdvT5
	m0dTIFxEEvvvUInUHvw4Qh8YGNMG8Sv1qr1e+P/oYgIgzA95NQMkuoaiq96WFP2H5KxnAJBRd5n
	eSGcDkHPlZHKCTSB51al3ePdsg845pW0KD8ddWAYFqoD5VLfGmD68Fs6nYukD2sqh2DWnNNkU+h
	7T5c3jZRK6NenMa+ve+iaMjQbIpS8KlunsbKA8Zz0ChJlyXsNbyqgO9VjX39HBAz9/05hj4kdpX
	kUOmmtJ25f8mpU44dAaQ+2hAycdaP5nIetnaXpLP00EvMPInrZ3gr2icRNWav6zWynGNiK/ZjBl
	lVeQeXeekrGm8e3WJYm0d3JN5VMrRvTqMpL0vlouCrkyOwSGMdvGnfn640+OXSYRzs+t3goWFLI
	8zz/s0NgGw6w==
X-Received: by 2002:a05:7300:b905:b0:384:3123:a0cb with SMTP id 5a478bee46e88-389bc3af106mr2091206eec.27.1796789095631;
        Tue, 08 Dec 2026 20:04:55 -0800 (PST)
Received: from [192.168.1.16] (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef23cdbsm2998169eec.4.2026.12.08.20.04.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 20:04:55 -0800 (PST)
Message-ID: <a77799c6-49bb-485e-b66f-0382848f5261@gmail.com>
Date: Tue, 8 Dec 2026 20:04:54 -0800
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
Subject: Re: [PATCH] net: ethernet: mcf8390: remove driver that cannot compile
 for supported HW since 6.13
To: Finn Thain <fthain@linux-m68k.org>
Cc: Jakub Kicinski <kuba@kernel.org>, Andrew Lunn <andrew@lunn.ch>,
 Dominik Brodowski <linux@dominikbrodowski.net>, Arnd Bergmann
 <arnd@arndb.de>, Geert Uytterhoeven <geert@linux-m68k.org>,
 linux-m68k@lists.linux-m68k.org, netdev@vger.kernel.org,
 Greg Ungerer <gerg@linux-m68k.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>
References: <20261207212759.14162-1-enelsonmoore@gmail.com>
 <ddde1e2e-7954-6bab-9a83-747105eca321@linux-m68k.org>
Content-Language: en-US
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
In-Reply-To: <ddde1e2e-7954-6bab-9a83-747105eca321@linux-m68k.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi, Finn,

Thanks for your response.

On 12/7/26 15:37, Finn Thain wrote:
> 
> On Mon, 7 Dec 2026, Ethan Nelson-Moore wrote:
> 
>> The fact that no one has fixed this indicates that this hardware is not
>> being used anymore.
> 
> Apparently you can't build it, but that means little -- absent A LOT of
> flawed assumptions:
> 
> 1) All users build mainline within 2 years.

There only has to be one person doing so for this to be noticed.

Don't you think that the fact that no user of any of the nine board/CPU 
combinations this driver supports has reported this in the past two 
years suggests no one is using it?

> 2) There is no stable branch that pre-dates the breakage.

To me, the existence of a working stable branch provides an argument 
*for* removing the driver: because kernel 6.12, where it was perhaps 
still working, is supported through CIP until 2035, anyone who happens 
to still be using it can just stick with 6.12.

> 3) Users are unable to fix broken mainline code out-of-tree.

I find it hard to believe that someone would do this without reporting 
the bug, especially since the fix is quite straightforward.

> 4) Mainline users replace hardware when the mainline driver breaks.

In the case of hardware this old (note that newer ColdFire CPUs have 
built-in Ethernet controllers), this assumption seems fairly reasonable.

> 5) Mainline users will not resume using the hardware once the bug is
>     fixed.

When embedded hardware of this age stops working with newer kernels, it 
is often just replaced or left alone on an older kernel.

I understand that arch/m68k is to some extent a retrocomputing 
playground (an idea I empathize with). However, I think shedding some 
dead weight can help it survive in an increasingly fast-paced kernel 
development process. I'm not proposing that support for machines with 
historical and sentimental value, like the Atari or Amiga, be removed. 
The less unused code sticks around, the less code there is to adapt to 
kernel changes (e.g. a potential future requirement that all drivers 
support Device Tree).

Would you be open to removing it, but restoring (and fixing) it if 
someone complains? This process worked for two PCI Ethernet drivers that 
had been thought to be unused but turned out to have users (and to be 
working), fealnx and sundance.

Have a nice day,
Ethan
