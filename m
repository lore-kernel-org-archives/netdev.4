Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587387;
	b=f9YeSMiQwvfLb7bXNKJqLcm+mvqXihp6BGPOqfNQwJyHMdYXk/YdxTK1DgoAb4PQS1rf
	 vRVBxbj8IYs6OLAR0+4+W6ToaxA/SBFxmU9XxNi1seNCUOsxdiA65KGv1FqQMQd9nrvTt
	 AMETo/45dxaLY6B/Z3r3/unQShGVMCDGb7dNt1bioFeIq/mxOUqQonfzQOhFypIY2Ueje
	 pewqzTZv+TdWl+IZzfvHK3pC5xO9XIsCmWiyX77Eb/CuQSyIWjQWhYSymbeUJCCSkhJCu
	 Rb2JFmRDvevemrQ+YiH1s0Qsgr+aXXaGxB6U5Wx6OIj8jgWckRRCPyDlyIaAhJE+iuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587387;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Reply-To:Subject:To:Cc:
	 References:From:Content-Language:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=nIV1C/fsKtziXbBOrmfp2CA6I72RsLa+YLvx2XGTKVg=;
	b=Ue51c+7vF30PMGyCxlShq2th/l8CnN5GXDRcPEwrJTOhjfRm1sWbROq70SCwOnh8QWR8
	 IGSsJtwf6tPLLOsg4gR7oDKm++xldUaQ/c2yBSZAsGEyFVcn249XlMQR8VOdkjkFYT0kF
	 1NKQ4B0NZREuvgtLskWULxzkOu9cE2OmNJOc8xKo/AR9mLiafF52v21nyVxM1BFD2oyKV
	 6byyi1nxO0ndw/b+73eS7DJiiGO9yEqbxDCjTecbGodIV98TEO7iFr+cHRaVHOLcnOTCJ
	 F9BQlWsIynmlZ7l3ZXW/YmrhjUAF1pi+Vwlzb1CFZ6Ds0/sGky7xcGkbsyKnRUMgUuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=6wind.com;
	spf=pass smtp.mailfrom=6wind.com;
	dkim=pass header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=DFltBYGg;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25D6A606A331
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 09:49:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25D6A606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=6wind.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=6wind.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=DFltBYGg
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ec5c465e29so83339f8f.0
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 01:49:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=6wind.com; s=google; t=1797587385; x=1798192185; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=nIV1C/fsKtziXbBOrmfp2CA6I72RsLa+YLvx2XGTKVg=;
        b=DFltBYGglTcFJpOI9f1yaNUdVzjAHGsR7w2Z39LdxPZ1DZKeeD9MOvNzksrBNkG4NQ
         9tCda9f8W5oCodyOrb/iQ34Qx4l6SeqEfAzfh1qxa7xBWKHUVoai3MNn0Nkevc3vxd8Y
         7hJJpVI3BY0useSsOznFVWy300WXADWIrwB4uRBxFf4Z1oYU5o3sHI+D/g1WKkewDGXu
         6PO1oB8dFnGfFH6jZiwwdoUf8nKCdtv5/E/l4tTgL+/LIgslVky3NWbADDeo88eZhf30
         z8MXz70J47y8a5I524pOGNM7dnO/co+HwGuqh5zCiB2c0PPvSa2qkpSVqvYU23MB7cue
         yAJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587385; x=1798192185;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nIV1C/fsKtziXbBOrmfp2CA6I72RsLa+YLvx2XGTKVg=;
        b=H5s2kbGV3coF9P1f9+VoTnKWIuyr26ID/AqOdN8bsNlnzZE411RErXHz7KgzYicaMj
         hdG5tanJt+OpwI4r+nytYk0DLilvi+5mu9K031qxDtwQnLo5a8e/eDIGa3EY7r2eSmis
         QMp6N7Xp/vMslf9t98ZG02UXHdiqpGw8npHyzEcEw9DXVffsgdkxx3zAlaH4gzavgGci
         PTjYiNswKJ+XcJIvS339sRWhWDxo7SlIjfH/YeRl1aC8RaJWcUnxpxAJ90IkrsmJ6t4s
         RbXbvLAp8YSdMuU7ehgnY07c+8XSXNpOVTHDHkO2/bBKwPuIThUfBkQVIExLTmcFKjAa
         l/hw==
X-Forwarded-Encrypted: i=1; AL+hErFdMG2UugxxKUpGcE2vByX741+AA6hxE4lBu3lgH4JYDnCYK43C3xqyRk3v5Ug8lCjEkQhB9e4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVGDNxN+AsL76SMDfD8VNM9AglUsL9CpD/r1Xx/b8sDHlmI4D/
	ERI4CzoDhdaty+VVtAfUtCEe0EU8Emh+maIMmufNLV92NkjgXb+U+eOufW/mt72VwK8=
X-Gm-Gg: AZFdTZf4zIu49OCsskfxxIyE7DgJIpg8oMPUgC9pylbWbofpdC4UD90iBeCMZkmR7kH
	HW1v8ndHgaZKiuHhOgP0bcFBkSBrjoRfrlGd6/MO2YKvwnmL2lY7/jb2V/vZMOtId/aAFtYzRLw
	6Gt2BJ1B+zYLrIhQ+nVqfu9WvZPrZqoooiqLIblA6s7pFOsO9AxKlRc9rXEg9n8198Lo3hCY7Yb
	QBw7MZvZOSfw+LMm07d8mIlfOHQHh+at5bgGWkYrwz1jLDjjgE8vQ4MGFW/yrKImNdVB/jUkrqt
	JbGI5ItIaEApXeWAdO5UAnEMuwg99podQVWHCZpfMzk6FoCNzKQcg1Bj37ScmyGofxLBbZKnoTK
	twydoVjI1GZNCx6AcR33Jt7+rFrSsu/wRi32TOY3bNMCN6Bk7lW7si+vHUGV2l20693SuHMssJ4
	FITR4AFmwckyr6bHXm5FjhwbIcpFPPO94vE0DNz8ME2MPazMNjd9eMGMTt/BB4DOq+/gCvJvvRa
	gwQ7zxDmxC6kSot98sfrw9TfilFcO4aRooEsqaaJB+qsEKQPF1fjMM+IWg3mpbvy2+UP8xjIj/h
	5orW8F56DO3z+4aJypISXrz7wZCJdBdcFYlTW4UYNJ4fgZ6hS+BXvig/aOrtoalYy5yvHgTfqq4
	VZkiLYhKpoKwHnG5JF7fjMFALa2/UQ9G9NoyrO/6N9fmVntgh
X-Received: by 2002:a05:6000:24c1:b0:4e9:c2c3:9a67 with SMTP id ffacd0b85a97d-4ec1e13e517mr8511931f8f.4.1797587385472;
        Fri, 18 Dec 2026 01:49:45 -0800 (PST)
Received: from ?IPV6:2a01:e0a:ab7:2110:6a1d:efff:fe52:1959? ([2a01:e0a:ab7:2110:6a1d:efff:fe52:1959])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89f134sm19799717f8f.19.2026.12.18.01.49.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:49:45 -0800 (PST)
Message-ID: <10beb8e8-a00f-41ec-93b6-9d57006bda8d@6wind.com>
Date: Fri, 18 Dec 2026 10:49:44 +0100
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
Reply-To: nicolas.dichtel@6wind.com
Subject: Re: [PATCH ipsec-next v5] selftests: net: add a test for xfrm policy
 removal
To: Ralf Lici <ralf@mandelbit.com>,
 Steffen Klassert <steffen.klassert@secunet.com>,
 Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>,
 Sabrina Dubroca <sd@queasysnail.net>, netdev@vger.kernel.org,
 ipsec@lists.linux.dev, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, Antonio Quartulli <antonio@mandelbit.com>
References: <20261217100133.209580-1-ralf@mandelbit.com>
From: Nicolas Dichtel <nicolas.dichtel@6wind.com>
Content-Language: en-US
Organization: 6WIND
In-Reply-To: <20261217100133.209580-1-ralf@mandelbit.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Le 17/12/2026 à 11:01, Ralf Lici a écrit :> Check that a socket that cached its
route while an allow policy matched
> its flow stops sending in plaintext once that policy is deleted, deleted
> by index, expires or is flushed.
> 
> Signed-off-by: Ralf Lici <ralf@mandelbit.com>

Reviewed-by: Nicolas Dichtel <nicolas.dichtel@6wind.com>
