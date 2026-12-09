Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796791107;
	b=MXi2RWcAqrKVqv815OnU/pqZ9zkFs5u3SJES8JFFbabPKgHbM1oWeh7/7Ke6fDW7lG54
	 zd/ljSNX2l/ZxQ0wawDqtq/WlUPhtJnfyTF4EeEqUTDObiOwjV5tfjmWezRs/oWXuFqvU
	 rhJekM7yVxQ/rp/OGI87dV4QbmSTxSgsY+Xh7iAfZweOH2IurB2tVHxmeEFi7i7bArzqd
	 2jJ+qcqn0KXP4arAtDDGSlzJlZ5U632zls76aaqIuRfc8wGzWlkRF0k8oIrEceLZoY1gx
	 QBGP9BYdYJq+biNdU44RsAKtztrU1bs12XjhulIGtJr+X2cO7a0EvSQCbxVTUT/bcww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796791107;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=sVyxviTm1toNua23RtCYpXRa2dJIRBD4mIYMiIVo9hc=;
	b=ugtXQbXDzwET4rhdfXJcBIRRLlwyxmf01bLKZuQV5qNcBiE9DOrAK9t4NR3YvLEOk+fR
	 YwNbZn+Za+TJVdGA71gBQI9E3U4OY6/4DLVmKPKBXEyuolE2JwXhFaNvPPec0VYJMOo1t
	 nxZpSw/cS+HHTxwy6H0KuZWHifrOfUdw/VNetknnF5z+6xZYCi98CIi+EzG8yGRpRouKt
	 d2UoBYlTaeLYD4qS3L1CT/eWblTT/aR9OYVHDOti1GxDfOXp5EcwTvrAqVgJad1MJ1kyf
	 cY3uPzv4RJ71BufVR8HuiaDTHepPDCA6lYxGTlskFa4Jm+ntyhnloO+g4MUsqxZpxEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bK5hTmRd;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED5B5606A32D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 04:38:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED5B5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bK5hTmRd
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-389b4de3b08so194223eec.1
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 20:38:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796791106; x=1797395906; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sVyxviTm1toNua23RtCYpXRa2dJIRBD4mIYMiIVo9hc=;
        b=bK5hTmRdDfTJohsTGi542xFLRJBOyb1tX622Hy2/pG3xndo/C8pvUD0024k7KsV6D+
         NneUGEDF+NVtB4ypHoNh43MrYuSoudmiY1ZiCLx3Dq+SUuBDX6wdAWqYACgnYTkay3Ci
         86JiEwh9fDqLo35Z4hqamLfSYTywboFjtAAScT5hAZBL9c6pWkwdJwjIp+ejzIUpFBOe
         xDOIDeq1VXFrwcvuUSz1ciyc2iHJY69wxv3xnYnxeoCJBApj/RDIGq5Uq4d234s3Cu8f
         5b6L8EHJSotyDP0gNq8TnuKzL2bykAAdXxtHDD+5CWO81vn7baNDD+UIVl1JnHnPVHyc
         UE6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796791106; x=1797395906;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sVyxviTm1toNua23RtCYpXRa2dJIRBD4mIYMiIVo9hc=;
        b=MteXWgIdhk8aqMxNQCPaFSio6ETAD+ba/DR5VDUFAzAwiHDmx95gRET25tn/YajQsn
         iZ9uTlZHqyeRTKoFThwv1GnMN1dg3A/IkvYEKPnlGEFXx1xca0TXUJ/67pbVKNil4eTY
         zMb7UkeFrLffDUQ1GnKowtZu9TjhUjZCRWU/oXQfJ+6fuYo6GusWsT4LRfUGJZloX00H
         IwUyX2N1QZaVVycPHdovwGQADf1F+eaqH7hGPlnJg4EZ2nF9ySjj4oj99DrVq4TSGdD0
         DWQz+nQIMJXcgzswJjrizvbojK+4TgqH11oNuSGdj1rR20zuNaA3y4qoWwaUS/e8rSFv
         67Ww==
X-Forwarded-Encrypted: i=1; AL+hErEaFHUxD6kQipDnTpKyPC3heMwPR8cjMMgZ45u+6Q0y8eFnLUCn9HJUztjq6LsRZYWZOWoYX0M=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4nJCgsz9Dz3vQprM9/3wPIdsW1BtOLgMwLNr8xdnyMVkJ+pv1
	7AXp9fBhE8dmm8yXFKOaM1wHOdPZnM9EYlOesKPi44nNcwW3GyvWIhJQ
X-Gm-Gg: AZFdTZeEOV54iJDX0jWGb24S/ylshptaF6ZVpdzHohQZr9/w0WqCpunGle2UEyi8s+3
	acRJqPYwUDvISR0g7e9xlxAAXA/ZbxIIG4jNYLd+S2vdnkcRHKlCJ6aUbB4r7hxaTsVer8sXsDx
	UxQJ4o0m4457rINJxxbMnnqvTDYPyT7LI7IK1ySxsksVjIlOaez8RfNyUyPaaPy/7wEkQSzD2s0
	oP2h7k5E9Ux9vF72myh4oHLc+MkBlK46s+DUbsQ8B1FvBhvEQdj8ZxmEABWOP+BhZwaRBJi/8/Z
	6LB1nwBQjCW3m86OE2fCY7N+8qSmRfdzAbGyBzlllCUrWPnAsCSGcZ6OBrm1hyoiYIo7llYamu7
	w5fFc1ZAIjcSHEX4ghkzOU2A/xoP4cyCG+gWRAeuqeN9ypX/DCVyNzxGKBBcAGmY2iFAsZyYMFt
	t2d9Rd8AzQNfzZfhdmxtK/UAE6D9ie5R96p9bVk6FWSpQTP6Vh+lhgQ/lvUpGgABuGR+lta8h+5
	PiGiZtYcjost3GXPy1D2/KnfUH+k11/gZPYbysXKS1gHjywiPOG0IvHnV2TGZQpOC4XzSQnF9L6
	MwMC3sXX5qRyJ5hXH2Wo+4zgI0R6Mb4TmZZ9d18iYb/XeIALLhg9eYOsy5NNe6gn1H8Ci4E3Ve8
	22vc3gFV1jrqSFQRNjs7rIDOamVJXoXW6V37Mph20Fdzt8V8nvjxpVM4/e5Lw/MWGrLZZwzXnbW
	g3FJe5fFFEjhs=
X-Received: by 2002:a05:7300:8803:b0:36f:2e77:93e2 with SMTP id 5a478bee46e88-389bc61cfd3mr1618535eec.28.1796791106071;
        Tue, 08 Dec 2026 20:38:26 -0800 (PST)
Received: from [192.168.1.16] (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6bacesm3526121eec.13.2026.12.08.20.38.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 20:38:25 -0800 (PST)
Message-ID: <bbf1a2b9-5fc7-475b-9d70-efb969bd37a1@gmail.com>
Date: Tue, 8 Dec 2026 20:38:25 -0800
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
Subject: Re: Missing from stable Re: [PATCH net-next v3] net: starfire: fix
 ioaddr sign-extension causing ioremap() failure
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
To: Simon Horman <horms@kernel.org>, Ivy Lopez <skunkolee@gmail.com>
Cc: ionut@badula.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20260908124119.GW40544@horms.kernel.org>
 <20260909002829.224639-1-skunkolee@gmail.com>
 <20260910094328.GR40544@horms.kernel.org>
 <62aa534e-718f-49fc-a9ec-ebe7dd22cd5f@gmail.com>
Content-Language: en-US
In-Reply-To: <62aa534e-718f-49fc-a9ec-ebe7dd22cd5f@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/8/26 20:36, Ethan Nelson-Moore wrote:
> On 9/10/26 02:43, Simon Horman wrote:
>> On Tue, Sep 08, 2026 at 06:28:29PM -0600, Ivy Lopez wrote:
>>> ioaddr is declared as a signed long, but is assigned the result of
>>> pci_resource_start(), which returns an unsigned resource_size_t.
>>> On configurations where the BAR address has its high bit set, the
>>> value sign-extends when passed to ioremap(), producing a bogus
>>> 64-bit address and causing device probe to fail:
>>>
>>>    ioremap: invalid physical address fffffffffe480000
>>>    starfire 0000:08:04.0: cannot Remap 0x80000 @ 0xfe480000, aborting
>>>
>>> Change ioaddr to resource_size_t, matching both the return type of
>>> pci_resource_start() and the type ioremap() expects for its physical
>>> address argument, rather than unsigned long, which is not guaranteed
>>> to be wide enough on all configurations. Switch the associated error
>>> print to %pa accordingly.
>>
>> Sorry for not noticing this earlier, but probably this should
>> have a Fixes tag. No need to repost just for this but I think
>> it should be:
>>
>> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> 
> Hi, Simon (and Ivy),
> 
> This patch didn't make it into stable because the version committed 
> didn't have a Fixes tag.
> 
> It fixes the driver failing to work at all, and was tested on real 
> hardware, so it should absolutely go to stable.
> 
> It's commit f5f0fcfcb30c ("net: starfire: fix ioaddr sign-extension 
> causing ioremap() failure") in mainline.
> 
> Is there a process for forwarding someone else's commit to stable 
> without destroying the attribution?
> 
> Ethan


Oops, misspelled stable's email address. Fixed now.

Ethan
