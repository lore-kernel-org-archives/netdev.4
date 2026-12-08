Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747900;
	b=tqxHeDBg+l8gt2r+bo4oFnnTKModmMh5AUs0ZmA3h6xq0lOuzGWBKlw40yzGEVrWI9Qu
	 1VJyhrB1N53Ym2QI1eyXDmyEveaC8dHQSC5/66ORhnZPDqtn4V6ZZGXPIl+nYRcy1fUPP
	 i7pOtK4Slnl1WtO58j3CjFYKeJXogjxDalPRLirWhjLOIv3eQ5xkGwgWxZiS13N5f8z/2
	 BLanT2C180DIviEf8OfPSzSbfZZJvnp4Pw9FZP4rIAAgcBzuSFrDOUkaZEWTh31TdmPZf
	 CxbNy8C9qo2t/CW1Qc7uvTv/l1iIRuDFCHTQZ62GkUIySScoKM3hqy7IUHPwHB7XpWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747900;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=Fpws74PHR435e4OopZWZaXe9KRuZW86EtFBWI/4K4mQ=;
	b=jy1MN8J7SE/6usXrUFUZIFVcPqeQH5+FtcKN8UbPo/Hiow+Jhj6pPT9K8+2gPfIjkiS0
	 vAIs3PoBC5ZyPI3dTAZHU2g2lqs4YOvDyhRsbppihULIBVSoE03xTMb53CIBMnbanKKpv
	 Z7zenA1vxUm/sctT71Di4BJQfLVGPAH9ISNOY2JclI964BRi93+rS8prHqpNRlnZz6qfZ
	 DqhN4tM4mDOGrS2O062/Dxk/1uv0FfeX9tIrqJ6Y4Vv7NP5msva/9BX1L4feGFnAFv4wO
	 /Ov++EwTpUf4vZt2RQd6stRkF5UZRfhb5x00DVAWFiV8vBKYmeZJbWNdPIps2ibpzeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fm5a1Tlw;
	arc=none smtp.remote-ip=209.85.222.42
Received: from mail-ua1-f42.google.com (mail-ua1-f42.google.com [209.85.222.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B12AF606A334
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 16:38:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B12AF606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fm5a1Tlw
Received: by mail-ua1-f42.google.com with SMTP id a1e0cc1a2514c-99e145569c6so935008241.2
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 08:38:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796747898; x=1797352698; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Fpws74PHR435e4OopZWZaXe9KRuZW86EtFBWI/4K4mQ=;
        b=fm5a1TlwJ6uGR2riPRZskEQ9fE2RoDHU2IKZd2f9SnrAXrFsEValU8EL6YtzJ7KoQb
         jt1t2uZ5WPNvV43O5KFMZzHvwiR2kDIF5BSSC2oa+mAtoq8GDEuEOuFs8SmVdLmlWf/B
         HcmuoTPr9uE5b+ooKbMpyqBToPkcu1BOT5PgRIOQO4E5sraPe5JiZ0ZnKQ9XxZRHntYl
         ktkEVj4IpJkUHVtMcrPLHy+3u5e72u7aDuV6HEVu4xM0f5qUJdCsmjquyEkLYqUWA7jE
         y7QSA7tLUVz35IzDGjTMd1BYmVUKUnCZkPcD5qAKVBaB/lmEUvenWrFAVMBuQf1THHo8
         almg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747898; x=1797352698;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fpws74PHR435e4OopZWZaXe9KRuZW86EtFBWI/4K4mQ=;
        b=cgcNnvUoXIaQW4h8bTBJx59ii6Cuo4dnfUR/1TSM5rsTQBbajz9OmxyTmTifyHjnDb
         /cKMMxIyGD05btkNVmMBePKd9wz3h41S4NfqirvszbIzvfvJQV0gH8pJYC7TNbi6Atiu
         zIrleDG0rdmobwNjtIl3nOBRf+v1Ff9ucb/ujOvAyAefKDrXQ0HKRcfYwmHLhoha3ny+
         FNV5qAsoZGrpB0QiLt1olOTKcq9WAdsdSbyJp1NZhp19sOm2FbLpuykaDuiKZ6/DW1EI
         2tfuaYkE+mcSKBXQUdxIInwALPpFYiw8gIZlIEnwxzshN4yOwPNWzut73wY1geitgQjg
         Ncew==
X-Forwarded-Encrypted: i=1; AL+hErHwuCJ2vudZ370DEvuQCYr9m5yln+b5FPQzT2/z+arhYYnENPeiRI8eBdYDifHl7CQ4TUIN3z0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdVTnHFQo1J8i4OejKiHcxMv/Q1ubU5cMBSTRhdeGUoA/J0EDx
	T9XAKx8PhT2lCVcwVgo6yaI5G/qnH7uAkqS5k7+Wcq5y5Q/RtKrlyxRr
X-Gm-Gg: AZFdTZfZatll+0/HWnIeE8oJ3aFs7W/iPoBPrAXCv6VOchxfzdC9SmNkymAcMO0CB9H
	JCb5IlfyDX+zTyJFnmE6nHa7vEPG58YKtSwn8XWOIa/f7ot0d9jLbD1JhfGPvA5WoaYxh9ZPld3
	8QRNy85smMvulOYzhIQ6d2cERjD2dgICy9/qhb9/9QOWNj84B11cOhOoK1amc9VfHnG1lzK0+zJ
	XGcGW6/g/9UBZSp7Qe1yIxwyuFN/kd01YKOWovITh3mRWLNQDzeyyMunxh5fx7XH1oYBGenwQ7z
	EgVjTZCcPeGqpe35N6H/JzwJcE+T20DPQYy1B4oZxbygPmHKBnnWP5lTaIqYB1oa/3W+/+wSdGd
	sI1/kp6gQbPNVdIQc6hnGM8fJTqCobj82Y58uKkZDw6D5pi0mWPjMNLIS3b1TO7utVeqeQ7dZdU
	0unoo4oWbdnmXha7bICOuVMmAe7XlhY1XdDjRcjKP/apnEKfE1s3eSqsUjkgNovXjLqdZ3Z+q/W
	gxx37FQCAVrdjPS/dB6R3iwZSb2QGbRrch3tngfNpNGDsh8VR6QZGRStiGoSx947jAR9HsGWRb8
	wNQFBijUHYNeR5H1689Mcx8srWwNHk104Ql4hokm5WNkdav8BZcbL3qXZ+k83VKTKaWc/I0Qnsz
	uZHFTFZVTZXR+FMO1Zhhj1QMjyQoctR6QuY1ivAtPFQnEXULyzK6pnjcBSQ==
X-Received: by 2002:a05:6122:3a0b:b0:5ea:d32a:16de with SMTP id 71dfb90a1353d-5f01d0d6d8fmr12940083e0c.15.1796747898457;
        Tue, 08 Dec 2026 08:38:18 -0800 (PST)
Received: from [127.0.0.1] (251.204.73.34.bc.googleusercontent.com. [34.73.204.251])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f0354d5201sm4506607e0c.16.2026.12.08.08.38.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:38:17 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 08:38:15 -0800
Message-Id: <DNFHZ07KIHUB.EU9SJX4IRSDG@gmail.com>
Cc: "Andrew Lunn" <andrew+netdev@lunn.ch>, "David S . Miller"
 <davem@davemloft.net>, "Eric Dumazet" <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, "Paolo Abeni" <pabeni@redhat.com>, "Greg
 Kroah-Hartman" <gregkh@linuxfoundation.org>, <netdev@vger.kernel.org>,
 <bpf@vger.kernel.org>, "Xuanzhe Yu" <xuanzheyu6@gmail.com>
Subject: Re: [PATCH net] tun: release BPF program reference when attaching
 it fails
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Yige Jiang" <yigejiang86@gmail.com>, "Willem de Bruijn"
 <willemdebruijn.kernel@gmail.com>, "Jason Wang" <jasowangio@gmail.com>
In-Reply-To: <20261208051013.17645-1-yigejiang86@gmail.com>
References: <20261208051013.17645-1-yigejiang86@gmail.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, Dec 07, 2026 at 09:10 PM Yige Jiang <yigejiang86@gmail.com> wrote:
> -	return __tun_set_ebpf(tun, prog_p, prog);
> +	ret = __tun_set_ebpf(tun, prog_p, prog);
> +	if (ret && prog)
> +		bpf_prog_put(prog);
> +
> +	return ret;

Acked-by: Alexei Starovoitov <ast@kernel.org>
