Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796840292;
	b=d+u8eCn6eOUYhCsTbfQ1EcfBRziFYjb5HtrFm77uYN66JmIv6rDo0Ge5vspBzv2rW2RK
	 KE+Lqabf3vHFAvFZzeXX9I/zrApzAZ68DeQ+lxW4hYX45jNfsw2r9KcC+zrBZHu5ZJpli
	 RjvAmc6cwiUCdt57yF/jy6F4E2dpPSI8uF1EU2QtlPSuiU7aklhbHcp8r2ookaD6Ndlgw
	 j6CR+wnint+CkWZFiQbCnho/GY2PYO8tm0T+VAZ7ygToBMDuEJUauDsSOqrEesn8pDzmz
	 g9PLXfx9LBRqqMuMAJSOmvVcuDU+Cem6BSSVBc8z/wxgPbV56WPy9aT9nFWx+VbSJwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:From:In-Reply-To:References:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=gpta/uqnN4eiQq/3nuqUZkGpkG4f9QzBr8X/XjxweCg=;
	b=ZzaIe3LtW17YNthhX4b8WgHdrkvFjzbpRJO9SFFc8+xI1MuLmpPa15ntlF8t8tHiWEyq
	 EO90NuiOjzjlHw16WxAxHcApC2nXDQ0/ocbODHhPPgfrfKP9W3cHg+dQhBiAJ+NI+eUoK
	 zxEnnAmKDVlAQouPsT0atCBR8Kyi4poA1rttqaKgFgt7oBUQ9o6k1a+2VTnoBv6NMuSay
	 BWhbLXQyC2rWaEpNKeM/97pqM3izt0FehZ+Zajwwyr4SN0qIQby0QvQ1E4xa8Qv3BrOnD
	 iCFIc38B/mhFR2XPPdDA7ooyGaNzSX4TKX3QYvEEwbArua5xvxdn4nlsUslQs5MV9xA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=ikotaslabs.com;
	spf=pass smtp.mailfrom=ikotaslabs.com;
	dkim=pass header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=W4+zs4Rs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.48
Received: from mail-oa1-f48.google.com (mail-oa1-f48.google.com [209.85.160.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 559DE606A329
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 18:18:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 559DE606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=W4+zs4Rs
Received: by mail-oa1-f48.google.com with SMTP id 586e51a60fabf-490d838b425so613840fac.3
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 10:18:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796840291; cv=none;
        d=google.com; s=arc-20260327;
        b=oasNK1Xk4eExzz/+A4zhT8GuDDllIKIomlKBuKbIneSTUo08q/xWhZCnVTG48f01nn
         xOXY/kGndwY3lLvQLmONG67dN5dbBahD4OQQyuE2YSZMmO+/85O1V0sUxSFwjZAUR0hX
         b0owM5qIbJWKZpy60ZyqaUegE7m/TTyKj7ziJ2djvmBIJKxKSusCRi2HNj1PL8mW+67s
         +8pO8h8JBm13oy2AcyEs0fNcKPgoF+AmA6MEGelnapB4DK6LBBFt74KWlhf1YRxyd4ev
         /kedMoz7fgXHaplQUlvZER3aBCNZKtcixtEtAb/0Zu8rM3XwoqwsFW9GzsVPhK27q4Th
         IW/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=gpta/uqnN4eiQq/3nuqUZkGpkG4f9QzBr8X/XjxweCg=;
        fh=9VBzvI4T/GKBQuGqQ5PDHDet/0PfS+0auuL8k2KajyQ=;
        b=R1TprXU/vHsOB7w7+YNj18ZxZ9rErkaHMXIsjAW2oJ3mytSg2ok1OrQVm0r4OrtGfj
         FGTkOG5BALrPrpW1MS5mFfE/2Y5k6SMGrtQIm0NyOcOB7wcum3tIkML6X62K/lpSVehY
         9lQcFmaxCGFD9zCQTu/ktDmYWKlfxSz17+DYJXmTWSaRMDLejnqAEKNqqGsYRE7uNXUA
         vzHbOd3BvbRmsNuSTX3pbc3ptdvbLP8YRpevPJj/7UnYGV1u3bMZiImiIWfasGyo53+l
         OfZReRsjWBlU5fWDckzdGPV+/GLryP7DHF52YCBa/nrhKJG93r7yDiUubKGRlVJX36mU
         3i9Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ikotaslabs.com; s=google; t=1796840291; x=1797445091; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gpta/uqnN4eiQq/3nuqUZkGpkG4f9QzBr8X/XjxweCg=;
        b=W4+zs4Rsvgp+HZTKqzU+h8UGS+RI5nrFWEBeoZ9xlZBRW7wjpD/Gba6CXa5hKix7Uz
         jJiRrUUyZ4p61rbad3hUY7SlX6AjhR76SYF0H7PY3P34oUxDdK5pL86D0vVb/rJiOpzw
         ybBio2uX1DtIwDvwq+33hB1NyBekJ51dsLYsYMpXoTklga8eO8Pu0KMHmqDpcYA0ktjl
         Ekhtf2nqxn0UPWHGbfrqwFysYbnjPJVL6jjF5mDrfhN719XNaln4OmXiFMQAfwzfOFUF
         EghPVCw+zQoCcDmVojafr/0h/wRikIunTBDcOxdyVMIBlwQAtVEHwTSbqBvVZTnOqBpr
         0O6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796840291; x=1797445091;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gpta/uqnN4eiQq/3nuqUZkGpkG4f9QzBr8X/XjxweCg=;
        b=0vBtyA5/MKznbU0nsAfqdiifFoP8r8R1FodQh9JGKW0gqd2ksI6XRj4fpt4fKVLKLs
         IV3mRsmmFnMjKG46KQaFnFvk8VUM6cUWe1/ZwA/876t3OfENBW8TkPjGYYLT4lMbzRdm
         dfM+OW4+jPpq0CIjbq6lvM5hlkkw/aO6hTbvSrxJodp0Is1EGWC0KGdB8L4f9df3rYPf
         j+4sPMeqHvdpeAqHiMYMskLijQh64C8H419f5QN4y0FXbA3h/OQOWzFga2LGn3vLCw0l
         V4aeqQyrpFOxGOtxaKH01sIqYf5Z90WYcsaomTMc1w5NqamHZ8LWgrM/FPYpKe7hj6UR
         +dXw==
X-Forwarded-Encrypted: i=1; AL+hErF3+dNfImNDg33F0+xh58WkxOdDfXsmjy8sbfuC/PG7Gqn/ddAkg3Psprms2BNxrsCzhpt+89s=@vger.kernel.org
X-Gm-Message-State: APuU4Z8VI2AazQRGNTLYHfSVVZA/XcQwygWCWUipn2AEl4T0ufTKIogp
	KYqEtCUxk1F2S6c0/xD4u2ieUMG6XUM5sQ8OtCXYVxi5v8cpSEC4T2FOE7fMCxhZZwd/rxeYVVd
	wUuwrFBXLYQJsSsoLyQSZqGE03S99Jf2GNeOdQTQFfQI=
X-Gm-Gg: AZFdTZfUwOQD5lws4x67wc2api3ZYdd0qFS6Bqa6ybSHuXXeI4W1iEyHS55V98kmbNV
	6w+6u1nNU7GQPv1sX+HZStc2gOgt2J2nY9wNRpOta4kvWufxSh1iLNBkrsRIqbWvA6KtvoO62OO
	oLexpoHyLVgZ7IFo16OuA2hMEQHzoRuVgU3Qbbp7LSNipPwP+ettn3ySu1X6KLjEqaEgm1hYRzm
	DkUI1JlHXPzqTkVTDtjmLYskhlTA+ztYIJuzVNJRa8iATw5JnDCT2AwMfaUAE9dcepufVj4DL4z
	7ZdjuBTtqUJpBa0rpAIldod64pZCRGJtfm2u3RL5s7YHD5fuAti7S7lMuY3U0zz4RLWYAFFQkC3
	zatUSPGUg3Q517KRvaY595eLwmv5cnR0pb4JRY5i5RgSGqKXR3HhNKFg8ZHG14dXbATR5o6ZjmA
	/mEy/D872HcOqsQmo/VIkQex19EJcJFAiJ2ZxJ7HNz3xdVVHFgpgsOBEttwojnKxXe9isCnPWxj
	DvaKSMf8YuRckorqhvQoFhp775l+72ESg==
X-Received: by 2002:a05:6808:191f:b0:4b5:5bfb:f25d with SMTP id
 5614622812f47-57f93e68d8cmr2693358b6e.20.1796840291264; Wed, 09 Dec 2026
 10:18:11 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 9 Dec 2026 10:18:10 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 9 Dec 2026 10:18:02 -0800
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Wed, 9 Dec 2026 10:17:57 -0800
From: ryosuke@ikotaslabs.com
In-Reply-To: <d7e3373f-6ac4-4b86-9c7d-c34c75cd1a47@rbox.co>
References: <cover.1796693971.git.ryosuke@ikotaslabs.com> <d3c53e7f6bab7d0c42d2874da22d2a9bd1407bbf.1796693971.git.ryosuke@ikotaslabs.com>
 <d7e3373f-6ac4-4b86-9c7d-c34c75cd1a47@rbox.co>
Date: Wed, 9 Dec 2026 10:18:10 -0800
X-Gm-Features: Aa3M54rwnyeeLtfPyUEf2Qnj_GhiDWkJacKUAZn7pgITNsz5sgPu85GY5sOzMgA
Message-ID: <CAN2NGG7PPMH_9K2K-MJtVmEee_dgCPFT9FA+PwMhrPHeM5nbUQ@mail.gmail.com>
Subject: Re: [PATCH net 1/2] vsock: clamp SIOCINQ count to INT_MAX
To: mhal@rbox.co, sgarzare@redhat.com
Cc: bobbyeshleman@meta.com, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	virtualization@lists.linux.dev, netdev@vger.kernel.org, 
	arseny.krasnov@kaspersky.com, yudai@ikotaslabs.com, satoki@ikotaslabs.com
Content-Type: text/plain; charset="UTF-8"

Hi Michal,

> Hi, are you sure you're fixing the root cause? This seems related to [1]
> which remains unfixed, as pointed out by Stefano [2].

They are related in that vsock still allows buffer sizes above INT_MAX
(up to U32_MAX on virtio), and the global cap question from [1]/[2] is
still open.

I'm not trying to fix [1] here, though; I see the SIOCINQ wrap as a
separate bug at the ioctl boundary. Today a socket can queue over INT_MAX
bytes with valid buffer settings, and writing that count to the userspace
int narrows it to a negative value. A global cap of INT_MAX or less would
prevent hitting this path, but clamping the output fixes SIOCINQ today
without relying on transport or policy limits staying within INT_MAX.

Thanks,
Ryosuke
