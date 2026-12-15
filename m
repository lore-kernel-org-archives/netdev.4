Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346094;
	b=bwMGcQXOrXWZTzFr8useBBCAjCEvY4hUZ47sO2+KGab92EdYqGH68aWQ6pgo2nyYmiFq
	 /GemF6BPwgcGXfA2rdbOL7nOUKbnMol22oC6VcIDLOK2wy9fu5/gYuOwya98PSrVtZWsf
	 6E2SEnx5BbbrLF16WcX+jI7ANUp3dysB7rPGC3SrUrzz4lM+VLBHr5rA55xpCA5v2mqNM
	 u1oY1IqvwcbSNvxD/D58tYBPeMkNoVIbKEwwN2bSjXTJkKOEG3AQbyenUZ8W0i/uY1wlw
	 mqGbd7Gb1HP8HRiY1WxTBUWms2/qJf9qGKI6W5JiGxFJ60MJvGu2cnEdwI6Nb6IHF3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346094;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=SPY1YoYeYDHKReSAT76cdz8bj8rm47NmblLISu9tX7A=;
	b=Eylejh9eksXWNvGlfr96U0bT0kusp47k3Hnz1u+HtEgxZonxbWSdKHru1YeA8HEjbKqv
	 rREsRG8GusQeurqg50NcyT2ZxWeuIbBv7AVTltG6oHr3lHDQN3nRDlT0kNfAeuBmM6S0B
	 KNoxE0or3EkvgNcbMaBDuNXqYVa6B87dxvBIhYmSvoNwOSBVsMspZodIctr02A1A+gG6K
	 R1/QYANssDFa4vloU9QEWG6i1AQuOEFbM9ZErQqoeYLWmrY48aVQl9yXq3erOQyrg2Psi
	 PzVHF7ql293vy72HvFMhqEKWdA+uPWX5W1+oDWuRIPlCy0Ds/TCMMg9Pm9QlmZZcZtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fYjTlBdK;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56025606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 14:48:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56025606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fYjTlBdK
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cc4aa18f9afso399133a12.3
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 06:48:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797346093; x=1797950893; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SPY1YoYeYDHKReSAT76cdz8bj8rm47NmblLISu9tX7A=;
        b=fYjTlBdKdYXbGu1yixZ0lqYsp8b5Qo72a1HHFuunGXEUACqKb9AipPRzFua8PfMRQM
         xdseMikvI1NyiBR0i4TdMwBq33CqOhwaUqTi/6YFV24UsXMNbeY0Oq3fGBex+LFyLjKS
         urwJISh51ZN2ZZ1KI3MqDNuoRtX3v71F4j38Y7aedJsVJS4s4P1PjLAFV3ehtZWhjzJT
         3VIWpnLAQYBIkoPFP5Y1hfVDs10pVEI3CXOPClT/tnjwMZf0GtbMsvfsPDWcwaavKJ2H
         KGrVfK1zBiZZF4M6pOIENCgW7OcNXzRNqLPW4ht7X5fQ4rrBKI0xhZgB2ecoQlurJeeZ
         8bww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797346093; x=1797950893;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SPY1YoYeYDHKReSAT76cdz8bj8rm47NmblLISu9tX7A=;
        b=mXaNFE2nQr1MMeGk25rUZcSYGR6kXEU7q7A9FDEnQr3bNhdIgh9DX/4wz3t8Cy6QZ4
         QBHPIAlvt6Ct4aZjH8f01izFwzvYEd+YzDLtqgmTtatQMhqN6uuMZv9Fc42RZeY/0xxC
         Sc7lQYcYLfRKtlTbL1HTgLi6xXEG/O9va6Bl0CMAJ+Dp2bptJgYuDvp1/baC/Q8f8l9e
         TA3JpI75DzpyHmxKKqx0etZ4/RqvVDyIZFdXRHkW9AQ/F4ha9Juf21I2ETuoyhBH+hAH
         q0FEu7pvHM5CBTc674ZbMcB88D5oyJZYiKlvzQkJ9xU+utLSc5cvZKFXyLs/THIo7UXs
         KMpg==
X-Forwarded-Encrypted: i=1; AL+hErHCqcWEp5idtESOisp1qAoeVC/9QWF3DE0IZCiG46O2R7ZqMF1+MBhDE9saCQubxfapjO/i9i8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkY4dpXIxIKxgE30OkzEG1BykVVx4KFfIwBntKc4aRYInLxlhd
	M55yp2yEI9n4lK5ZSos4RPMlumbo6krh5bBL8GNpn/kG26BA3bs0vjMp2S8XbaX61VvCj7hggcK
	WEcX6YG8=
X-Gm-Gg: AZFdTZeLCuuYCTFqtg5lCr9SkhaNRMPIZ/7KK0y2QqtfDU3E0jSGPyigyAEpBFGk8yX
	EJtynmc/YiMsSCV/yF/9BlJwcVBs1ws20Ixjk7RWeBbbCYHp6kS+kuTkbO3u3/zgCN+8mKNGIoO
	QT9sjeUxcQqsHG1lie25dNEO64ofjxZxwSpDF9oEoVKqShfY2tJMhNTrrHaV4iMlyNUx3dXkm4v
	muOz3zamzL2PJlwFHRE8JIP/v4NLSEh5OcSPnnljX2Anpj0uhqVi3rT9wp6loLJtYtrXJ/X8EGQ
	C65WxR3o9TPgl21X67+J/Ll9P6mXOKOw+j8AK7kHE4VkO3r329nLihYG2oNkCWuEnbSCFxc6q7I
	hdo87lLPXrvbnSV5h61r8aCLSwu1gLphdJniKppTalH6+H4lJ3rth8mYosnT8kPoM1yt1HhOOEg
	gdhqZ0t3L35CWGBuavyDTzGmxEgmhqXA7mTB+Eada1WJDHZkNT4Ks+yyjJovRzUFp2rHFZ/1uuQ
	xv5lU2DeiZjPMCqtE4RybDsinRm4QiHV7Tf9HbvlEQRjf6lQ2qrXNGu6j/BSF4txA46Z257a2Ir
	UkZ1GJ5UQO7ZOy1KCoU0FFexsXglKoanpiJ7FhqUJvQ6SXIu+t3OJjlPulURlYvVFqO0ubQ=
X-Received: by 2002:a05:6a20:e292:b0:3e2:3392:53f1 with SMTP id adf61e73a8af0-4233e54183dmr9698123637.5.1797346093568;
        Tue, 15 Dec 2026 06:48:13 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3c825ac00sm2194821a12.0.2026.12.15.06.48.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:48:13 -0800 (PST)
Date: Mon, 14 Dec 2026 18:19:11 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Hangbin Liu <hangbin.liu@linux.dev>
Cc: Dave Seddon <dave.seddon.ca@gmail.com>, netdev@vger.kernel.org, David
 Ahern <dsahern@kernel.org>
Subject: Re: [PATCH iproute2-next 02/15] ip: vti: keep the tunnel's device
 on change
Message-ID: <20261214181903.46749564@phoenix.local>
In-Reply-To: <ax9gmPidlK5LSDKZ@fedora>
References: <20261213230529.2107201-1-dave.seddon.ca@gmail.com>
	<20261213230529.2107201-3-dave.seddon.ca@gmail.com>
	<ax9gmPidlK5LSDKZ@fedora>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 14 Dec 2026 11:20:56 +0800
Hangbin Liu <hangbin.liu@linux.dev> wrote:

> On Sun, Dec 13, 2026 at 03:05:16PM -0800, Dave Seddon wrote:
> > "ip link change ... type vti" reads the tunnel's current options first,
> > and reads the bound device's ifindex with rta_getattr_u8(). An ifindex
> > above 255 is truncated and sent back, so a change of any other option
> > moves the tunnel to another device, or to none:
> > 
> >   # ip link add d0 index 257 type dummy
> >   # ip link add v0 type vti local 192.0.2.1 remote 192.0.2.2 key 5 dev d0
> >   # ip link change v0 type vti ikey 6
> >   # ip -d link show v0
> > 
> > The tunnel is now bound to lo (ifindex 1). vti6 does the same.
> > 
> > IFLA_VTI_LINK is a u32. Read it as one.  
> 
> Maybe add
> 
> Fixes: 735793390700 ("iproute2: VTI support for ip link command.")
> Fixes: 2f7fbec2eb0e ("iproute2: VTI6 support for ip -6 link command.")


In the past, since iproute2 does not do maintenance releases for older
versions, I have not bothered with Fixes: tags. If present I do keep them
as useful additions.
