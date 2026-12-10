Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796864359;
	b=jQbpi+vUUSAlK7aOeG3vfygtTygN3CsWfyPVWIRRfvibBX5pMOUjAnJJ6a+DTJavhCfb
	 GGn/+aQjJm9VOtQTsZJ9Ih4jJCZ3J6f8AwaKlC8oPNhbr3ENwELYhqIJHVMLGkrLdYin/
	 cIqS1xuuu8uv0RqjDQu9Y0OVmlwil2WaTqeHDRrJ2Luf5sECWJUAfs1+Bg9vyhVqWT8pg
	 N6gJIt8hB9zNiU7vZ7RXIkUieXO5//oenArD4bwZ0s4UZpfUXFeMdgpUMLAMLoenyizzK
	 JqOBZLAL/9+Mgc2g6SQh0/lkylIWnir4UyQ00nLqjKZfLkHFNOE/mA0tS5uQWRa+ldA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796864359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=RT85swz5hIlecGBMheN68e6W7jFdorAkC4Vw/7hLu04=;
	b=HZyDU4HKaaflZyEgpeylflOoEvKIUq38qvM9MtziZmCyt6QavAMj+Wq79Muau6hQoPue
	 1J9NpW3jdtvpQA9/gx1HaWVNibe3YHRS8moZDddBYYKyc47TtJ+YamnNvkmTxGwJ/ttFx
	 /nF9bA06zQ98ABHLzPDdd8Sa8ltJG1uVNg2jTFO3h02en4I/n1WDH3vwpsNCobrjBZ3LA
	 rvolYU38lQ4O50vhzknKPmp+n6Ow6hzWGBp38qJLfopYjgKNRQiQPnmxv3HK4KccSyvQj
	 JFX7VfI2VQbg07aRyJ+aANPGrQd7RrJ35Nqfkr1IPl8jRdBR4axIy0UNcsWNZTmzSpg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pvFQKAE3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17564606A323
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 00:59:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17564606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pvFQKAE3
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-54492d8a988so112161cf.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 16:59:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796864358; cv=none;
        d=google.com; s=arc-20260327;
        b=dFLCspS5rWSqIQ2sDgLMeu/4+5dU0yfol0ahDw8fz4eK0wh+Z0HeHtWngqLqXiQkUo
         ewm+qYZZM05lLJI+BmbXMX4B6/CShAwApZ7s1hheoYtBTHoMmw9F+fgAtsArDN7n2bbs
         jfnLQH/HGQuyOoaJQHYdpe9tctgXeQBw/TH12ZgIpUEerpccUAC/PWdAmTLlzDaXiIal
         Kwc7yj342thg+BTkWEv/pPHptoQyzisAcjNcCcbDSfW6KMEQ+EJnohjK2ywEa6obvt8V
         569QMLd4kspmnD8LenK+dmsCYHbnCzgac7j1CFjyMsroL5vSB2eTzmyQ6H48JWfj4MqM
         Qjxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=RT85swz5hIlecGBMheN68e6W7jFdorAkC4Vw/7hLu04=;
        fh=r1iCM63/tCTm+Lylv6nWAyOfDbGXQeUnPndwZBVeDts=;
        b=gk3ACF8HTWYWeNT7mfZ+SxIJWEAzejAQEOYPei1yO9Yn+EpSmthXTluxdAtvl1sm3k
         UTxQ7uzMIWSFpzthSXenfaTF1qiMSQNFLCW8hDLPw/Qk3zONbbHYjg056JaUzQZiUxyn
         dgyw97rTD5C9cyMTTJ/zWuRaLpSUhcAfnfCby5lVi9GkVr48NVmlQMVOUJfisI5V4sY/
         ekiXJwP/zkAKKs07pzNXoBKTJaKJ8GzMcGkf1WrGmpUEFfZT52nHZgreQsqHIsyJd16M
         15xYX29Lq5VEyr7eItvgmN0TECYh5/bjqXkg4XvFvR9xf+wib3IqtEj8lbf2Dl6Oo6dc
         8/Uw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796864358; x=1797469158; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RT85swz5hIlecGBMheN68e6W7jFdorAkC4Vw/7hLu04=;
        b=pvFQKAE3k4M5gn8vAzRVBR10oOcMDk8q2Sfrx4mVOCTk8GxN6VfH4fAEJYPmHV803g
         xgGHWT682wuFNmTC5YAiY4nr3fKZZuhyyjVDZ++a3TkxpcXNls1CHLkFUEhQPGN2tAXe
         jjIIZMU19wlZ1eHUvUeEpdZTGpKtDfhuzya4jL6tCvTpPYAOyDT8X49xY/asplHh/MWB
         UzwrEG8vy/EboZg2omRFP2iAMzJAojYB5G4OLRk3ZOQv19HASLLdvSbcS9KLuBAiwdDK
         dTww/qtalAAN6XQb7J4G3wzx5hPr6fiOD6oREn3tBw4uZO/4jUlEzqFZ9EyHXkJbQXbg
         dejQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796864358; x=1797469158;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RT85swz5hIlecGBMheN68e6W7jFdorAkC4Vw/7hLu04=;
        b=DvnEaB6g4V2D2TbD6s9k+MqpU+MAkuhFSFCyw64N7DlLqesWzzAXsM15ZRIXl0OqPN
         mPB9wz+lbdwBqwyhtXHlKpdfyRAj1b+nPnX7yidA7h8mv0t7zNdAEyGMlU+RF1zklXb9
         q90YNQXIFmDEDTmeO7mCpoZO74R66T2mmQibjc9N3/3Wzve1Qpt4JcuFOnEGJB1sm6Ua
         Dk+bsz+L9YrJy81vG307tvw5k6cW5/jHs4Fm0jMq7MEMTdLe6FAUZuf2Q4JGWefsfy5Q
         PDKhhDOwaixIuED2j8GjgDwGsWFgXsobM6zwAf633Ykwwwerv+oTAhGOZl24yQcB/25f
         MatA==
X-Forwarded-Encrypted: i=1; AL+hErFM6HuEwDQc1f9dg4yapOW2vc8/g0IOSg3dqC9sm0a2ltSsp95aatF4bQ/kUrXoe31XAwC4aZI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9fcXoFxwJicwEDQEh4YxWb2I0vqpZvmubcIY3bFJ9NYcv/Z4hg
	+5mBPjheuA+bxHosDTAe1DARY8j8FZY2W7jlolSb+weG6QZfIaTMypbF7HguWgBFT3KLAxf27/G
	vNORPINBXXoHthK5jUo1GAUrUy0kaceG2iyf3E/Ph
X-Gm-Gg: AZFdTZdRz5v7JZNremorsCcH4AGOnPyyzUXEs77y878jk1T5BemQPYMHVV6wX8W34YO
	BREQ1lvMGRQ4skPi5baf0aDY0eDPaW9LehI3Z/gOnqwMfvf/ezoE+PDKCGne4kxSuyr+8t0wQ2E
	sU2+Qghzm7wIrDdrdkB9/a37oJD8VZBc7LzldnUubJoNYYZSGpPL9HwwckCsiTM7oWNwqc178D/
	pWnkg23Mght0iMwdtbz1EA1c56gIe6sClyS4hJNrzYp+h2joJTz3WqQVIw47Lfkhw4FT/TH7oj4
	ypq1H/SzKofOKnIUdi6b+oyQYvGoQt4yLEUbRO0InkUADok89I0wQ0DHiGJKoVEJvp+0HOLe9Cv
	EXYcNo7XfXSNXayhIeNBSInx9V5smeV65JhtN3i0wm9njxY+VaC92K780uUZNGOSB3I87/s3XVq
	7hwFRpxbqXiE/XszVM1hzp+az+VzVmPpEObVbh/x4xm4jfo9ubQtMz/LoE4uI4xQTqog==
X-Received: by 2002:ac8:690f:0:b0:55e:7635:6abc with SMTP id
 d75a77b69052e-55e8c17f32amr3062391cf.26.1796864357389; Wed, 09 Dec 2026
 16:59:17 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209072757.564319-1-yuyanghuang@google.com>
 <20261209072757.564319-2-yuyanghuang@google.com> <20261209172553.GA1798420@shredder>
In-Reply-To: <20261209172553.GA1798420@shredder>
From: Yuyang Huang <yuyanghuang@google.com>
Date: Thu, 10 Dec 2026 09:58:41 +0900
X-Gm-Features: Aa3M54q3QEify4oRTxq9fd5_ns6bMCFXD10Z9PAALNsRIIcIrVTDUiFH8hrmlSU
Message-ID: <CADXeF1GJ4RGR9LNvPyZ7G+eW183NMjqv0JuTEPfbfcGR7Z6gLA@mail.gmail.com>
Subject: Re: [PATCH net-next 1/2] net: do not skip addresses when the dumped
 device is gone
To: Ido Schimmel <idosch@nvidia.com>
Cc: "David S. Miller" <davem@davemloft.net>, David Ahern <dsahern@kernel.org>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Shuah Khan <shuah@kernel.org>, Simon Horman <horms@kernel.org>, 
	Willem de Bruijn <willemb@google.com>, linux-kselftest@vger.kernel.org, 
	netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 09, 2026 at 07:25:53PM +0200, Ido Schimmel wrote:
> Technically this is a regression so it can be merged with Fixes tags
> (don't respin). Previously there were cases where the ip_idx was
> correctly reset.
>
> Fixes: cdb2f80f1c10 ("inet: use xa_array iterator to implement inet_dump_ifaddr()")
> Fixes: 9cc4cc329d30 ("ipv6: use xa_array iterator to implement inet6_dump_addr()")
> Reviewed-by: Ido Schimmel <idosch@nvidia.com>

Acked.

> BTW, this pattern exists in other multi-index dumps, are you going to
> handle those as well?

After a quick search of the codebase, many similar issues indeed exist.
I will try to reproduce each one and then send fixes.

I plan to target net-next like this series, since these do not look
like critical fixes that need to go to net. Let me know if you prefer
net.

Thanks,

Yuyang
