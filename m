Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002809;
	b=tTz2kudBHbn5vGZp5mlvQ0c0057mbI9PeGYXwP4bjA+xak20o3Myn7Qg2CnrQsEscf9e
	 BAHPgOqce/0Wj/Xt3OSM/e/PVKm5h/v3HaauMUrjIiTlE/H+O/NKmBxbwDe/Dd5CMr974
	 w4gEYC15Qg0/26ZbuehvOiEIAEdY/aisiIb4SV1SIqWHq2IRHQDsYHC+lkBS2wUOmFLw7
	 HqYi2/2F3gFVZTaoeUx/3bpfm2pFXhMs+LHTdnnmFWYjHxLsi494NNY3aPmS98dH5ikZo
	 Bn3Xba99cxu7ngl/dQS05pFm2gMAsqi3QrGgS+VrnnAeqmr7BRw5LmkKSM9wo++DHUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=KSP+b59VCuorABah59H4NVR3l+bGPQGwVzhry7TQADQ=;
	b=Ep8DXHA3X2zSll8c4tIbCyYxSXKLGgWwP70nmq+8vUsY4O9oTz8CBL/E/yQ7suL1BbFD
	 DsEToPhX+45apgXrHh770Bm7lcsl7OZTEbJCpgJk45NApDTJ/YNWNlC6InFPvTnSsV4kQ
	 P2SegQUbtMmISEmwmaTxDU5BPjjLUuEZ+3c4PzE39bU6BjC4m+v8Z6Hkic/BT/3qJLDaC
	 lblOclYcif2KF8owieC/+Jz9E5rq1hCUbZligVIXjUUq8Qi9u/KNruZuOYjaOtALU8xMB
	 7/qxs1T4BqUqfiEHVuKbPurUvgOyMqheU+KExUWCWvqiHd21aND19Pq1uHdyawaydEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R+GyoN1v;
	arc=none smtp.remote-ip=74.125.224.131
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07714606A329
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 15:26:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07714606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R+GyoN1v
Received: by mail-yx2-f3.google.com with SMTP id 956f58d0204a3-67de22b31edso428723d50.0
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 07:26:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797002808; x=1797607608; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KSP+b59VCuorABah59H4NVR3l+bGPQGwVzhry7TQADQ=;
        b=R+GyoN1v4PgW0vW8fWvQ7K437ZJWkq2mvCgVr+7qn4WjkJ3XdrhOD1GpqTs4KuWTL+
         N1VkbzP25uLCrgR+rRTDej5ShRfB0uEOLf32/oPjGaduHyIDNfFqYqnfsIKeb84wKIls
         3oaE5GnRND3J/M9l+O2gswpTUOZDm8iof9vydp9m38llAKiZ5Q99eiml7MnH8xi85X8b
         fMD37zRqSchmnERT7Ad3Q/xGFFRSTXYDiqtAktIDjVE6mX4xAKrUzp13N+cRd2p62WYz
         kiZnmFSJ7C+BQnlsRO5NGg1de8+rN2UQUJiIqZ9CycKGHX5dHKrqmBJgd10C91SXU5vz
         09hQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002808; x=1797607608;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KSP+b59VCuorABah59H4NVR3l+bGPQGwVzhry7TQADQ=;
        b=TYvcNmutcQBrnEAvMqoDM20679picQIq32uItx7iSyTsjqDVMGvhF/m2vRwJ8pMrpq
         RpW2sbMCeyKLQ173ciufpxdf8H1UVR8YjaeibiC/F6F3WlrZS4GFj/3+0VoiUoZ8CeJt
         CiK8kzaezvEQG4QX/H53yrNoFB+WC+VtoyICBsYDkfdpfOFtW67EosxR2m0iFX4aXDSR
         OMrRGGHrsNxSFoYlV7pbZnJNTLICz5YFBufPGft9dIBxQkf+4IAY1GHd0BNLPnOOUvEl
         E/bWymsbL+lJJAUKZYjjQ2I5wF/Jns5nfXsNiWbH6yx86jUEayMO2ZpR9cO7qDFip6vO
         NJAg==
X-Forwarded-Encrypted: i=1; AL+hErFIlUdHpXBX+CGzNgnYbYgprQnLbFjXwUDCQa3kMvDiC8nmRVlzEaQPWNOYELSu4ZNt6hRu3wg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDQ3eK+rWU5/Ky3f6MSwu950/MtwFNkFkG75WbFylHdDb7KNBp
	P3EuaPpiKmOOL+JEDoZKdiVx1rtsU2YwX5XhGAB31Ldjse1ApLehArRz
X-Gm-Gg: AZFdTZc26FALvAzTfngDnUBYWYxi2yhY4vpf9clzsVI3DqL1GkyuJqwbm+B3DBK1LpU
	GXy30AlXIUppOnI31D8HAeHJyTDver7hVO55Dw4XsW0l3oFZTS38fTY171EB6+399GDdVQBXGNQ
	25GVTZf64XhWZcNZcrZ0Nk2sH/rzd3M7DgYPoL2Z/F2H2sOGWx9sSyyhJ8+lAZ0e0MR1FYo1nev
	agw3mw+2iK5KTvfbUJx/VsdZAVYE1k7v/6EMEdCeOlXXB1ABaiytiOzKzvcLxF6F8/PcfdX+7Td
	24oKlZ0VHXbF/8sHhG3qLALULMyJ7xb3OqQ/YLzooqNjv4ZUtukJFIxLAabwQFzo1yHdgChPXCV
	/44eR9JLNhml+FCv7Rc3VjdcyRFVAElHV/WbGVfQwQmefFQIDfQqIKwRCqjLf0v9P7f8Aebjghp
	zv9pguAUEZJuZmxdmfOZ3rHk6cewPFbpDC8QSrR8BikatanFrrLfonkTQ/Fb7qkmKE6WBnJ8FZZ
	M3CzXLy7GYEtfqGGvdXWI/7PfxtNaHWuzPmezNGAbx3ZGE5ZZFtCMb/ojT3IAm0RaNlRlA/cYuW
	C32m4YbvjczNrUF2wuRp0+yqIDP/NSq67KZXXnmmZIwT7xFLpFduyW4U
X-Received: by 2002:a05:690e:4797:10b0:679:f97f:fdf6 with SMTP id 956f58d0204a3-680501036f7mr1163989d50.66.1797002808031;
        Fri, 11 Dec 2026 07:26:48 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ebd31fbsm11847187b3.30.2026.12.11.07.26.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 07:26:47 -0800 (PST)
Message-ID: <d66f2e9e-e29c-4238-8e96-b9be01ded28a@gmail.com>
Date: Fri, 11 Dec 2026 10:26:46 -0500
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
Subject: Re: [PATCH RFC net-next 1/4] tls: move the key install out of
 do_tls_setsockopt_conf()
To: David Laight <david.laight.linux@gmail.com>,
 Martin Belanger via B4 Relay <devnull+martin.nvme.dev.gmail.com@kernel.org>
Cc: Sabrina Dubroca <sd@queasysnail.net>,
 John Fastabend <john.fastabend@gmail.com>, Jakub Kicinski <kuba@kernel.org>,
 Chuck Lever <cel@kernel.org>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>,
 Donald Hunter <donald.hunter@gmail.com>,
 =?UTF-8?Q?Asbj=C3=B8rn_Sloth_T=C3=B8nnesen?= <ast@fiberby.net>,
 Hannes Reinecke <hare@kernel.org>,
 =?UTF-8?Q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>,
 Eric Biggers <ebiggers@kernel.org>, "Jason A. Donenfeld" <Jason@zx2c4.com>,
 Ard Biesheuvel <ardb@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>,
 Alistair Francis <alistair.francis@wdc.com>, netdev@vger.kernel.org,
 kernel-tls-handshake@lists.linux.dev, linux-nvme@lists.infradead.org,
 drbd-dev@lists.linbit.com, linux-crypto@vger.kernel.org,
 linux-kernel@vger.kernel.org, Martin Belanger <martin.belanger@dell.com>
References: <20261210-keyupdate-handshake-rfc-v1-0-42c927f5b26c@gmail.com>
 <20261210-keyupdate-handshake-rfc-v1-1-42c927f5b26c@gmail.com>
 <20261211151111.4f0c9007@pumpkin>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <20261211151111.4f0c9007@pumpkin>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/11/26 10:11, David Laight wrote:
Hi David,

Thank you for the review.

> I also think you could kill the 'update' flag by making the caller pass
> crypto_info == NULL (or have I misread the code?).

You read it correctly. The helper uses crypto_info only for
tls_set_sw_offload(), which already takes NULL for the first install.
RFC v2 will drop the 'update' argument: the caller passes NULL for the
first install and the new key for an update. This also removes the
int/bool mix.

> This line isn't long enough to need splitting.

On one line it is 84 columns. The block moved unchanged from
do_tls_setsockopt_conf(). Without 'update ? :' it will fit on one line
in RFC v2.

> That code could go inside the other 'if'.

Agreed. RFC v2 will set tx_conf and rx_conf inside the tx and rx
branches.

Martin
