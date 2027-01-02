Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.221.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798918629;
	b=ft2HeFY97+O3iodsF9GHNahaGU0KattWk3HUBkw+dINffpP1lvy9bhPrWni2eqjlhjy+
	 Ag0HBA0T04i7H8Okqqa0NSFb8h+N77555mTbK4d3pP7zuoN2uunEPktAZgko2dvvnaXk6
	 UQtmTE8g6o0kpR/+7o/uloYjtqbfemeAW9ONCgAqeB7jxfFnw+ljmgp3jbVFqYJnBE9nI
	 q3JAk2WiFBudfm1Ghmve0hv9UMzLFYOS/LEX8Dick7LSv+pGKFBBh8i/wtwd8bSJAn5sC
	 pbRZobdvHwvqy9X6rstlTyFxqQkN0MsaqNzj9ApzR7uqiSmck0tRVWOihosmU0PEyFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798918629;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=JLMf9/IMb9yh7bYcwdiQ8mCkd6J5W7hcU5kuI7Pptjc=;
	b=VNf8Nknp/ae/RPI7GvvWi63INSZ1cGOqUK8BYeOh/uLpXVYrq7C07NrwPLuOtzzRlV8j
	 aJaMgmy1v2opzXQxGb0YD3rfizSieXutEC2xvKzdIkyNDt+Q35RljeJriU6i99X592SX8
	 sDru3DiLLR4uvGdkAp3nGpuzmK3AZWSVkJ+aDnjRD4+lNL5uGLjrJqDTyb7KXYKGaCQb7
	 JNGkqtH44JigNhS5pwheQvQ/H2y2EHT3g+Q8Q7CbXyGdwcnSsXS/ABA6HIigC35wA/807
	 XbzuKdrsI4onJK0/WUfqQEfKEkdZtrES2pGiDIgeiTT1DOjsKJW5SjqM6DDJFF5OQog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jD6zVMZA;
	arc=fail smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B966F606A684
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 19:37:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B966F606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jD6zVMZA
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ef23c94113so5366704f8f.1
        for <netdev@vger.kernel.org>; Sat, 02 Jan 2027 11:37:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798918627; cv=none;
        d=google.com; s=arc-20260327;
        b=oKoj8KXD2y4zM/gv4BS9GX5Z+RC3pUTzj8of1wfwlBkWf/vY6GrX7+Y/JXNe6y1jub
         0ExYNKNVS3HTtR9+xeLBOZ7u8X8pcqzXrqvSId17K3v0xCR1pACHvev5aYyJHNIBKTWT
         Vw2NchIH/vEPkNmbG98unbYjuIuM/hldzlwWwcsP5l+A9RkLFSXDE8xjyVmbXxBUeaRl
         3SY0/+hENQkgh3S+l/7VQUHN/jK7qRlrn1o3i9tH6MYJrLBpGlvOrLnhYR5gfAXNZi8x
         pxDu8MQ8/0M0JeKTihLq9BR7pZP58wt+qr2/TtKV+b2tBD0RjURZlPT6OO2mlHb5i+kM
         ZV8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=JLMf9/IMb9yh7bYcwdiQ8mCkd6J5W7hcU5kuI7Pptjc=;
        fh=debCv1vU0+UD5X11yUmM5yrGpATYABraPPiQg6A+D8A=;
        b=pklJon4K+qT74pZZiFy8JERh9X/YU8CE/7YWQB78/4lctUpedEtttO/3LoAivsPMpe
         76zVOFipAsX97pLcQj5BbWCSkvkkLDhGbx76gebiNZsG4ZXxoAnr9kSQbVGQxnaXc3O+
         pLw7ai/+e/JWnUzveBcb0zbkYg9Dsno7NOgc0zelR4IdmUnAlRAnwLu59QfvPKEoCB49
         l/wkSxTk/IJZdwqAjw6PVs9ZRvzJoGAXuD01qDYQ7YMlk4vga+67N39QMNxJxcUrnL0C
         Nq4mcMzGPxtKRMJDskVD/vbbd4wRZsrSOS/rVzu7G9g5y8t7Hy4Um1n7tTikX0Dz13cE
         8p/w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798918627; x=1799523427; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JLMf9/IMb9yh7bYcwdiQ8mCkd6J5W7hcU5kuI7Pptjc=;
        b=jD6zVMZAwnGHGqvrvJX9CB3gBdCuG6L40oSmhQ79ZgptWX6ZR9HS2sM5b2HDRbmxrV
         5cU6uL+LK9YIdQkXT/D1V7aK6KIC24MkrGO+2bFx1QqU417q8LQXGlbmxKdC3vr6H6Fa
         XKtkT/MRiW/WdQ/U3JsDVg4zhqfD4YcltTlrLPHVfSFHuXTwPIvwXVWFqmWWnznZXWvk
         hFvTuM4XAXgBdx0AQm2IkGmiSfraLxZMGD59CpLHMQ0VqEVIZLJAcCleZOt8kW8aIMvG
         NwCW+IuUjI0x4JeEbPrPm03ELhXfgbVsUx1RX/RauQvqujIOB+TOe3YLg8WSF8Ia6XIf
         l4Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798918627; x=1799523427;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JLMf9/IMb9yh7bYcwdiQ8mCkd6J5W7hcU5kuI7Pptjc=;
        b=eb0A7vtgZCajxngsUyckVI1Aynokg2ijQRremilS52J+56szmT7RBM0kMCP2v44jpj
         Oy/aaMKMnx+BxkYG5xnlc3hf1g9lf1af9o9eYs3TAz4DqZPEcVcxuWFXXNsc6s4dRXOl
         Mu6wiW796VFlCcKF/B9EXGSKkiArzgjOT1rJU2qepfs8PuYgyf8T8/rb7RYqHfaJBU58
         FWv+SfwO3nLU2Oh6Hn9e1aWyBcEAGzWeRnGTH8UkOpdpmoR08MlIsLgYED8JOXxdz+r0
         LgD1UPusdUrogFw3DMY/+jEY6wR1N6KQSxs7upmYOMAcQDkN5bLATNp8e6MSDg87EtPw
         HweQ==
X-Forwarded-Encrypted: i=1; AL+hErHZCZciSuB0x+Ry9kfTqSqrzXGk58AJ69HgugPJ/meqG9oSD+j0ZVx+w/Um9upC59gVHm4Y1rk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGL5cYQh1PvWiHX+SGq5ayCKCigs9nS1FOCAP9RWEDrszXdHSnO
	BRiqxZh7LKkFOXE7QE3gd8uI4ts+cyk9RAQ71QAqq+zMzEPYCnwgKF6QOhVNqTlWEQ5DG4O68gq
	KvyUJkgpNBtOZXKknI0k4LrTqEY7/6dllNrr6cH85mgzbzOk=
X-Gm-Gg: AZFdTZcdegAbG8FRkGrEqh5EXmeBE2pICswAh8WVjCmgfmbam/2QPLsvmxyNzOXYzbY
	ayZmgIiSiA0KYidWOgaLbxdjNXT222FLKbh8UuD8XSoukXNZEM/FwnZwK4a6pBOMudTCZqniTwb
	xQ+wHawl2AmGv1zFbRfYzGOHQhIWtDw6vvPTLDitncEMODfWososTNiQjPZCvEXHlVanTXXoq4m
	ASIXq5XRZJnpWaGOUIYURgI1cYlH6H5CqwPrPTlILtaWrqCDQ23uZUAGcf50ow6hw/Q6K/GsShS
	D7zVyU+S6XUlrzMq4R2nB4jH5N7DJw8m0bGprpkSOitBFsffoYxKApBfb0q0p9myZ+DfhSjaltW
	5fZzLdczKKezry2/nWG91De8LKIrJMGCLvVHKcxiBQTSBzY54Tk2lUaheb1MSjhNQ75UoBSHmZd
	AHIgRYg4BuGBUshVc=
X-Received: by 2002:a05:6000:986:b0:4f1:3f1e:9ad with SMTP id
 ffacd0b85a97d-4f13f1e0a41mr47355992f8f.8.1798918626908; Sat, 02 Jan 2027
 11:37:06 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261231153734.410780-1-shirzady.1934@gmail.com>
 <fdb63dbb-05e3-487a-bc67-eff6766707bb@blackwall.org> <CAPHwvGOKPrLfURF1jOge4Y=r8unWVCfnzmZcKjfDLF1whTN3sw@mail.gmail.com>
 <30ab1e17-0597-4276-9c9d-935571c2e83d@blackwall.org> <CAPHwvGPzKRy1Rhwb=VTj0gdO72jBB=D11BAF_BmhnvjUrFczLA@mail.gmail.com>
 <e2c29be3-9463-4311-bd82-a55720c1bdcc@blackwall.org>
In-Reply-To: <e2c29be3-9463-4311-bd82-a55720c1bdcc@blackwall.org>
From: Nima Shirzady <shirzady.1934@gmail.com>
Date: Sat, 2 Jan 2027 23:06:54 +0330
X-Gm-Features: Aa3M54pqnOK5l5laiuo9sd7Q4L-1v1_Y-00imFNPwqO7tUkz1ElWQR6nFBuuyRk
Message-ID: <CAPHwvGPdxyMYFYZvCsCkhRkgDZPHBS100J6UsGgRez5AywKhvQ@mail.gmail.com>
Subject: Re: [PATCH net] net: bridge: orphan a prefetched socket before forwarding
To: Nikolay Aleksandrov <razor@blackwall.org>
Cc: Ido Schimmel <idosch@nvidia.com>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, bridge@lists.linux.dev, 
	netdev@vger.kernel.org, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sat, Jan 2, 2027 at 12:14 PM Nikolay Aleksandrov <razor@blackwall.org> wrote:
> IMO always take the ref, it's simpler and fixes all paths at once.
> Please target bpf-next with all of it
Thanks, I'll always take the ref then. The series is ready and tested,
I'll send all of it to bpf-next when it reopens.
Also cpumap needs skb_prepare_for_gro() like netdevsim, I added a patch for it.
I measured the SYN flood and UDP to one socket, the numbers are in the
changelog.
