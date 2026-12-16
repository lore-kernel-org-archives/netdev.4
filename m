Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442238;
	b=gkcsT+Y/zUb5RHUV6SSXuVGTdBJOQBNvAzTMKWlTkA9SM5DGWI6nIfwdk0qU0EP29h3p
	 Hwfi5sT2JAcOp+r2X0xzRV0sQ2QrF22YzBLDNdJAvUEmVpDkIpFeLjyJ55jN5bxmxjlyP
	 Rx7mT2ATQx+ho6A8fZUKosl014b1yweLBG6izCOgDbXo0P699dxHM0oXpXwX9pott2pVT
	 uo5siv2v+1h6aPY8RbWMw5wLRkTP48IiRPmhlJ4nOJkwB5T/LPs0jVCLwTtETFhvpa5SU
	 6pRz7+OrNW7yhUndQNTpIzE8tuxvIL4WyVaVsYMof8uUJHROyCsBHVkwwk/T/VH8f3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442238;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=JAYKazVQa5g5ALHCb3Y+uV3bpTKS1AJtBODvKEq2F/s=;
	b=j8H1Tu9a4yHydJRoA44T8qK/UrNRBi8S3fNsz3Sj5CAD9+7mXWJBF+ER4PcLPQMVbu1D
	 PTlrhLsWd0F2+LhuxWsrlMX/GHd1hgYbXDJLWfEW23ZhXHGeU929FdDED6P9HnrEpKZ1u
	 0E9PvuKqLmjk04P+WVUE+IWtlHim1NihN1xDXssm9kFLE4A3aQBtzC5vkFNCKIQu27ZU0
	 zSdNg75NPf9JA1Axhg1CGXrUN30iZxYg3E9iuUhp7Yc6fwOUh8WVDF6H8VYUN0gglxceS
	 hO7QJelV5NEgxshtKlxEly3AkJdo578xg/Ehy1jGgP4Su9oVG7XEaa/MnKLLyzVnxYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DUve0kmG;
	arc=none smtp.remote-ip=74.125.224.139
Received: from mail-yx2-f11.google.com (mail-yx2-f11.google.com [74.125.224.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7EC3606A326
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 17:30:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7EC3606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DUve0kmG
Received: by mail-yx2-f11.google.com with SMTP id 00721157ae682-8b35e6f613dso5223567b3.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 09:30:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797442237; x=1798047037; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JAYKazVQa5g5ALHCb3Y+uV3bpTKS1AJtBODvKEq2F/s=;
        b=DUve0kmGhpdhmQfwMx19Wc+xsbBoXnyEw6+OXbnDQRlHfBTRIyGe+5RP0tiTp2HVAe
         1YNDnmGUJzFRhU92dt9oPkUeJDCAkcaJ+RUVQE0LI682xL/PRLYaLpBjvztxG/jvIZqr
         Pn8tISheFqNI/H8+BXM67hiLjcvM4baOesAUFW8CDs3G9oUOnnJnq4Q2y6TICiuVGeVx
         c7dMX3WN03AMoU3HGP8p8ku93Y2NxHK9BMk7B4KyL8Ll5PGUUtZ1LacUQtwVQ0uJnmsR
         GrI2Xz5XVe8MBTIJuRCbxenGUAJk4h7df/E8edMNyh4VSLVp1HxfrL82eqvnCmdrd7Go
         m7zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442237; x=1798047037;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JAYKazVQa5g5ALHCb3Y+uV3bpTKS1AJtBODvKEq2F/s=;
        b=cLC/G/NXVVV27sUcICG9/CAKSDgJ8VFPzkGVoTkDOirKBOt+oEiEGFgG6+yw2IIlhs
         yqP4PuHTKkBx8ZknGEfUbCy7TBpF5WlKVYUO6sn9BHZZANg3eA0nN1LNuI6UqnKNcZYB
         UzbBISNgb30rWZzCX/LDW16p4q+74smZMH3gdxs6Nr+5cAUtK9tUX1TiXD3x1RtU/Shl
         L7e4+CjHTa1hUPYvHMSLdTdMTltnuiGRzNDU1PpW5b0UI6nNoUzKJfq5f+C/vC/YH2Ef
         h5wh4vdgH4laJXktuf2Okzhs+k8KA1aZ6lKdfJrpOt44TTv/e5G36b9wuoeBTRR9i2cB
         ihHA==
X-Forwarded-Encrypted: i=1; AL+hErHEa2S6A/rohjjBFETypD8S9pC3277I04B0vpzplClcARvmVib1SvpIeNmOTzVwfbgk0hq+xcs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbf9EPz9ERMZxybsbOcuSAxm4X1naIgluDEjf+s1Vz5ZF1QA5c
	vKp0xr45P1OMfA7MSUGbkwhCUml6dYuUMlmIiA9P3i1iCiLZKjvieWzN
X-Gm-Gg: AZFdTZee+z86HPthQQuyZThSNjAdfG/k2wef8QVZt5VFA4LirdkaMDLQZ9owLGGv1B0
	Y/UUvjmv8PN8EiNudnJ165xYsiCYAjaDVX14CJjLgVgJ74f1Z/Iv+lqa0DomtBGeXq8dQR4Yn+t
	Rl+YJHXYgmBOndpoWIzCBltyr0j+Z3iaUnI4xz20/vePj4W9TOSDyD8vqR+ZUXdfMhMoDyCugJg
	MviQNCXmX+6Si5mfznXwrGW+UBS2uHalMthwlKVdibDCoVPXj2Isu5LO8RptEuiL4OzH0YuDR6g
	aMoCgLgHQ+MwEvhmFghmHdpI90aaFHsdzINlXHTqtmvxA8HBZyMO7Anc1PaMeWRt7xwlrmPYka5
	tOhHefXLlos+oozeVGVsVfOsrpYeOJ4sfEcgkwavzqfiIM8kyRFdKNbJzP8KwcitMoTVFP5blu+
	rtLMwbgFDDU9WNmGIzKktjAu2B2DKAboGDacqKqNsbOPY+kNXZDmhnRmmzTtn4RtZAnXHrdZWgP
	ghE7kka7DMPaIK4IiW7jBJjXS3St30q/NXK04cDfxwiLmdCyRHgveAUpfEK7O16YRBaTMckhdoK
	4nRS5aHiC5xSAKsaT9ISNZt47XFnvz40L3rgy62Ds/CdIbDfGd1Ezw1oxw==
X-Received: by 2002:a05:690c:34c9:b0:8b5:f473:aca4 with SMTP id 00721157ae682-8b7bf2b8ca8mr13946077b3.61.1797442236693;
        Wed, 16 Dec 2026 09:30:36 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a84834e8sm27092097b3.40.2026.12.16.09.30.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 09:30:35 -0800 (PST)
Message-ID: <f37570a4-b336-4150-8688-a4e21ba058aa@gmail.com>
Date: Wed, 16 Dec 2026 12:30:34 -0500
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
Subject: Re: [PATCH RFC net-next 0/4] tls, handshake: TLS 1.3 KeyUpdate for
 kernel TLS consumers
To: Sabrina Dubroca <sd@queasysnail.net>
Cc: John Fastabend <john.fastabend@gmail.com>,
 Jakub Kicinski <kuba@kernel.org>, Chuck Lever <cel@kernel.org>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 Willem de Bruijn <willemb@google.com>,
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
 <ayLDQy1TI9W8IYS3@krikkit>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <ayLDQy1TI9W8IYS3@krikkit>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/16/26 11:58, Sabrina Dubroca wrote:
> I'd really like to see something where ktls only calls the rx_record
> op from tls_check_pending_rekey() (which would either abort, ignore,
> or fully handle the RX rekey), and the tx_record op from
> sendmsg_locked if the threshold has been reached (and that would also
> fully handle the rekey, send a KeyUpdate and install the new key
> together).

Thanks, this is better. I have a prototype that works this way. The
changes in tls_sw.c go from 268 lines to 93. It passes the TLS
selftests and my NVMe/TCP tests. v3 will use this design.

What stays in kTLS:

- the threshold check and the two calls
- dropping a consumed record in recvmsg, splice_read and read_sock
- a helper that sends the KeyUpdate record, waits for the encryption,
  and installs the key

> > net/handshake is built in,
>
> But... why?

It is a bool in Kconfig, and I took that as fixed. It does not matter
any more: kTLS passes two function pointers to the ops, one for the
helper above and one to install the RX key.

> Since you hook into tls_sw_sendmsg via _locked, tls_device_sendmsg
> will also need to get that type of modification.

Yes. For now, the handler is only accepted on sockets with software
crypto in both directions. v3 will say so in the cover letter.

> Uh? There's one tls_tx_maybe_update_key() per iteration of
> tls_sw_sendmsg_locked()'s loop.

You are right. I meant no indirect call per record. v3 will fix the
text.

Martin
