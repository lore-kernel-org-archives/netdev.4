Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797068474;
	b=X69cvy3Yki3PlMke8K95Fj7fNtEm7aT2oIkE6TdtwBvEY85L97QqdFKkpoS/gCEiEAYb
	 /qIUQJ8lMIXy2Cw9GOkGDUKOJhR/5QE/VRrWGW+1PcimI+r1DpIac7Le9dDdJ6Tul0HrF
	 PVwB4RdULE+vFiQsYh3YBnwPUsCppEKML+lJ8YxeHmlwkt77ocxNsmLyHj5P2oxbXDGIc
	 H2/rKD5km2sbeznt+Zd3HhnA7dnesc7vfMhzf8QG+LGBsWWtH7jJblEnkdnTgjs5O+qN/
	 WE5EOg0AAv4rQgrldLtbZVHmGhJ0BsksnadHfOGLnv4XNCWPBACJH3mzVx+uwz1gxgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797068474;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=o/RwcPteLPeZBmIpXRAnm/mYQGUEBb6oBxHJfahyuqQ=;
	b=EmhFXaa2TuMc+9b7VnhQ2NrfMrKkk1yGo2K1e9vBir+7+6tueNMXTJYxQW8iQroWjH1F
	 /v37q4xZjoThWAhu8Az7TXY1I/EoueaHx8ld7ccrU8fcDofSVVCRHEn9CNTiWbYgPfpCn
	 G2NtkLauP491wtlLUgaxZ7sCIYG1YlWdyjoxVU4jSdMHkLG8+e+0CPEj5gfRyFRFj0SQX
	 B4mSaOLsKly22hkIQvJd9CI2Cs0wMzNmzCatT8hrIUpcqJ0cphmdJBpfzQ8PE1hKlV+Tk
	 LfQtGXs5fjo9aMEtVDyrkCqmxIbCR6gbmnHm3Td5ShSnS17QsJR3Bd9Uzuyke6GwroA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=WVpzwIRb;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAC4D606A31D
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 09:41:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAC4D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=WVpzwIRb
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so13784905e9.1
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 01:41:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797068472; x=1797673272; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=o/RwcPteLPeZBmIpXRAnm/mYQGUEBb6oBxHJfahyuqQ=;
        b=WVpzwIRbfHz6yV3QpW86ASYSSjIvfK+29KGZtk1ERl8XTxNAPCePekztPgUlbuAi++
         sHPg+uUK23UbddRIHbsFoaJR9nZeiBPtxtYsZCq15EGJW+7la1mI0uzW4pbess0iw6wy
         vIjEptR2z+tP1oN62oS3KHM0lTdTCu6Z+mQg3wV+DpJGkn6KMf4VZ9jR9zJrOAvpul3N
         JX0x/uW1QIixATDuUJjcD8POpWHl8uonLuxsVIx4CR94JpNRYaANJyj0cXimPln9UqgF
         CMPMABZb0/shK+WSTv0XYCmDv7Qxxnr5vYbTuWGDNQigJ5vuBo4WSH5rwJ6e00zz292B
         Z4mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797068472; x=1797673272;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o/RwcPteLPeZBmIpXRAnm/mYQGUEBb6oBxHJfahyuqQ=;
        b=ixWDZT0d9h70TeVU9ZUaliFm98KUSMwG+dmn+KoPwu+XusFe4IRsv8aYV5fsdH95Mp
         QeigOK8ItuTVRo2SctXPGiLh+T4FLXAfaUtwuaCudpSN/Fp769qqT0oR3EnUlXocpYee
         SldGaNRQZfSqwnsdyAhC50VnbSwl8S9RrBgHXjgEosacUgKkKxX/jMR4D5a4ZvhdkwJ/
         YDQv+JHKyKD+14fFKvOrOtH7ZWGbk5x16ZcLR41K67W7OapXbyB4JVA9+nR03+zyDwyK
         Lzdoyn8OyC7HbPjCzcINHWmKqgjzzMlboZO522LTLiEPWMlXNh8UpkNoIB6KAs5s/JYW
         Dlkg==
X-Forwarded-Encrypted: i=1; AL+hErHku3cJuZ4OZbijD2L7nHb9OCigCEiqpMwA9WsTtAPGTNOXTfOQV0Yo47wbJ+a0Kf0G5shCxNE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8a//z8RNoujMdgxOx4nwR0paMQhO56cKWYdDqidOev4viFkdpC
	LvTlCaJ7dlXKxh1r54vvOHaE9ERHNQN2WE/WqmCuIs20PE0HD2L0Ew9srmbDHnufDPY=
X-Gm-Gg: AZFdTZd7V4xAAhLUZC3vjqDls2rYG1goLx4MOlZA/nfgBXRX9CXamOeWiCJBKDsD9v1
	Ju7Z/mdgJ+gxfRqfmD7Kh9ZIQraddJPCdK0cxV2XEEoe16qvrpD7Yk+XBnvgz62zieuWNioz5dn
	C4VFMajF+FDhO1FF5/LPs5RoUbKQ8SsMLxzgclMdCc1VvYP3EfuebgHoqUnsrTquMiY6tIgksKU
	6PVLJKZPJkc33vY8+rI+ZWkG4asqgyj16zC0a4MQ9D3pnst+8QYUvmL9113VE1H/hJRGoKhQIEK
	+8MhmD9bxffIhhUNJyCmyp2CThGAO0FJz/pnbXCU3R0GUB754ZY8zpQPcusAXZHYjAJLR4EAX8t
	XKdcq93wPCmB53xa0rY1q/yngwsH+pueTaiOJLUAbYD4riK7uum+U7iS200N/OSUwMs4WXuqJJL
	CiSwht6qGg4Zcd49KoKNUL+CQihaAgWmw4fNkzl8tN/XRvhf3ZHalyUHnHylItkFx4U7pJCQZZj
	CHoLeRKEm+W1SlFHfaGEJ1FvCuDccIKpfc1T6C8W736xzYP27CyxsEORDRNFV2EUw8x+lNs3ecb
	3mAw/qjGOYZje7K+ylospNmQizERhJsocqyf52N6xMn+SV9FVyMDcSrkPVi01N5ozCUFdr8VMnz
	eBHsL
X-Received: by 2002:a05:600d:82d3:b0:4a4:4d57:8487 with SMTP id 5b1f17b1804b1-4bc3686ef7dmr13397165e9.5.1797068471526;
        Sat, 12 Dec 2026 01:41:11 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4960absm160527615e9.8.2026.12.12.01.41.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 01:41:10 -0800 (PST)
Message-ID: <d030c052-62d2-44fb-ae84-f54dd792cd83@blackwall.org>
Date: Sat, 12 Dec 2026 11:41:09 +0200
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
Subject: Re: [PATCH bpf-next 00/15] bpf, xdp: multi-program XDP attachment
Content-Language: en-US, bg
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
Cc: Daniel Borkmann <daniel@iogearbox.net>, Jakub Kicinski <kuba@kernel.org>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 Stanislav Fomichev <sdf@fomichev.me>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Mykola Lysenko
 <mykolal@meta.com>, Willem de Bruijn <willemb@google.com>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org
References: <20261211123044.4037985-1-razor@blackwall.org>
 <DNI7XRXJC8DD.1YDP0NO26JNQQ@gmail.com>
 <792a37f9-147c-4215-8b47-5b4480140304@blackwall.org>
 <DNIEB6OZF3BR.10FIRPB11BCP2@gmail.com>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <DNIEB6OZF3BR.10FIRPB11BCP2@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/12/2026 04:24, Alexei Starovoitov wrote:
> On Fri, Dec 11, 2026 at 02:58 PM Nikolay Aleksandrov <razor@blackwall.org> wrote:
>>     loop, members in dispatcher   9.0  13.4  22.1  31.1
>>     v1 image                     10.8  14.3  21.8  29.6
>>     image w/o redirect clear      9.0  10.9  15.2  19.0
> 
> Thanks for benchmarking it.
> That's more or less what I expected.
> 
>> chain is freed when removing the wrapper fails. If you'd still rather
>> start without the image, I can drop patches 4,5 and the snapshots and
>> bring it back together with tcx/netkit.
> 
> Though it's faster I would start without the image,
> only to avoid churn when it's adopted to run tcx/netkit later.
> Then in one go one patch set will add image to xdp/tcx/netkit.
> Does it make sense?
> 

Yeah, of course. Let's focus on the core change, we can always do
the optimizations later. It is pretty self-contained anyway.
I'll prepare v2 without the image patches.

Thanks,
  Nik

