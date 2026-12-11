Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002891;
	b=DPk+QQ8uIiCPCKniRno7nfcF1rGD997l0quil0B5n+FgSQDhgTMPiCP77JxdYemV+eWu
	 ff3nUgHPlCwRrYdLy5wTRhjsZo1p+WH5gcHNZar8cbiDThm+AHklH3jGrpjEJ9RzgFKkA
	 jlY73X6B5E66c9jY4VcphLtEjkdjlTq57xy061G3+0s7mpdfevZnWF7nFq0GHJzBe/JP9
	 G44TyOSUVn65hPRHT3rwvnqQqF3vU7po9sqdD+3JVHeJkFvGE1b/n5MJBPD72m8eBgRFm
	 YzxGI/9gsXs9WGB1AmcRLzkqKFfAhb9serVsJw9Rxq91CMI2yU3a0dqLEZtvBp9j8sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Uh7tuXbvJh6EoUrUPQSMKvODRvfJTWJVKCuPP8IyfHw=;
	b=ATHZpdSJPDRKCMlV3V6Gjzwq4qfD/REL855EG3ChAG/l3GdH7r9/6xLFrP647fSQvOCR
	 Lypg0V/MAaY491TO3dHPqxMAjUXqEIZn//ys8UYABGw3iVtvV09tF0L6uv9V2y8b0v9CI
	 ahFURNTUJ01KtrmLYA4DIRceBNHJ4t9PVj0jd1tQFFjxuxTAEuhIPaERA5HzX54bwOVlb
	 mo1+T+tXTnBKuYEA/WJbGvlc/vbRq7YnCv+b7EdrNqZ+D6otXEmbJElCR7NYGq2uIxUeH
	 zmY4h7KvEWdEWHjwPmS1vWjOt4Lx+LqWskiCaGRfNGc4ITg+B++Idb03VQzaUXraGwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="dQiu/HOM";
	arc=none smtp.remote-ip=74.125.224.133
Received: from mail-yx2-f5.google.com (mail-yx2-f5.google.com [74.125.224.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A03FE606A329
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 15:28:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A03FE606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dQiu/HOM
Received: by mail-yx2-f5.google.com with SMTP id 956f58d0204a3-67ead2904edso309395d50.1
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 07:28:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797002890; x=1797607690; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Uh7tuXbvJh6EoUrUPQSMKvODRvfJTWJVKCuPP8IyfHw=;
        b=dQiu/HOMKZ6VV7Uz9H88c2Yxp9gac+XjpXN8yVlbW+2yYKnV7Zp0MxN0pLQWmSZSrj
         uhykyOW+YS8haaHETGlBpD1Q2m/2T2whm7agaC12c8n9W7GabvuRwDs95f0FpMaECDTj
         PEaE3CZHxIEE0JvYkkWCL8gDhfU7jERshTrbjYdzXvjAQ1hBOazaf9s7b6zX2UJCK3sL
         p7L7WVkCMF603ezAgZIwWAWJLmEEN+PAE7ejdq29UD6wfgMkDLDJNUiMywzUAWArnYDI
         Xq32ritcmDqhwdL5TykEV/OxrhtDpK/gaWcU7tw+pbCUV9CoRPlQ09ksMILkpr7lJsYJ
         EQ7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002890; x=1797607690;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Uh7tuXbvJh6EoUrUPQSMKvODRvfJTWJVKCuPP8IyfHw=;
        b=rOx3OSxl2k242ilRVFlqfpynGvhwvb9jRUdVWtTKpN96yU89EW3aNOIXLvpvj+x9dv
         GI1OXsDkQBe5VWCLHtJcSDur7Kl2c358J6tf+VUezIGmhrmxIp72YNoteYjxRhBlduz8
         RJKH5pnZGkEv/2hIgRFjD7fw1BpWM7VqiIr4eQZFhqDNd9W5L4iOt38vs/H/BdZJsCwv
         iBkhuBldklPf27FzXB7duyto1rBBmedY/CrE/ORrYzI4mxc3vWLqAFuYnA2V2XOvFHOM
         Wg2bnv7inimtb8aV9xvOzncQOasiXG/saP2FYGSCUfpoEQShPzvuTmAM3iIaZJD1nqur
         DyRQ==
X-Forwarded-Encrypted: i=1; AL+hErH0mXFv4dO2W/a7Y1+Fc5vpePJMoO1fM7qUd99g9p03WGV+PRYldXgDjjyn5nfmde9GnM08vrI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHz2nZ9p0qJIoOfUibm8UbKT4ckQb9lHFUarSMYpl33qJjOFv9B
	78MLff9JCzTCg9QMcRxhGNR8+EXWxwDa2EgZq2EjnJUvZzwHVwiZE4y3
X-Gm-Gg: AZFdTZfLic45pEk57gchuNqMoxJEzktmU559gf3x2Or8oSnDM+F7loxOPMLftyyJHvQ
	ZDrblvT+3Lp46Rxk/cR9MkcvPXwVTk8bl15l6YUhktcdLmtzFHLO6KvgHuk7ndkyL4U0jA8OhFw
	EJsA10SyBzclDSZzKH44aZgTL9FM6KJwHVQ8rjq3T4HHT7znNbVM4pvYZOjyUFuTRNfjdIC+8hl
	JpbRDChiaJKeXet5qzckctzP6q4WSStGTm7LurO28kEJ8IGlyuh6skWo5EhRounqnQ0sM+f//+B
	EL50Q5HjBm/BwdSeI4p+0BW8d1yjRbgtZZIEC7QAqJtylLvKpAlC8JKBiiiqeTzwLKcSlEBS87s
	N0kw2PRmG3NFRdmZPpyQzaOWLtkvyVfpndc62w0eJ3K3Zyu7q2dWrvioq7cdyIM+leqbzRjgwaW
	D1fegwKJPy+14e9GiyzFg2jtfZCs14J3OiPPF0sfEbrs7s1Ll1Uqd3gtxnMtkd+pf+cyc96o/R+
	tkwh2hkCkjbQMHae72i/lvVEUzJnqUWqeYEEZgQcF6TLy15n7lizipeHHVCKyIFKsI1abYQsgQZ
	oHymK/Fn6nV6PfHU1Hu2lbwLE98eZB/k6tQP0w==
X-Received: by 2002:a05:690e:1182:b0:680:3741:9723 with SMTP id 956f58d0204a3-6804fead549mr1808537d50.3.1797002889139;
        Fri, 11 Dec 2026 07:28:09 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-68050a99bf2sm1387092d50.6.2026.12.11.07.28.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 07:28:07 -0800 (PST)
Message-ID: <b8615862-4ffc-4cd8-927f-caacfa661183@gmail.com>
Date: Fri, 11 Dec 2026 10:28:07 -0500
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
To: David Laight <david.laight.linux@gmail.com>, netdev@vger.kernel.org
References: <20261210-keyupdate-handshake-rfc-v1-0-42c927f5b26c@gmail.com>
 <20261210-keyupdate-handshake-rfc-v1-1-42c927f5b26c@gmail.com>
 <20261211151259.0f86d8da@pumpkin>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <20261211151259.0f86d8da@pumpkin>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/11/26 10:12, David Laight wrote:
> On Thu, 10 Dec 2026 14:11:28 -0500
> Martin Belanger via B4 Relay <devnull+martin.nvme.dev.gmail.com@kernel.org> wrote:
> 
> Can you loop at this? (a bit higher up the same function)
> It seems to be an unbounded copy into kernel memory.
> 
> 	rc = copy_from_sockptr_offset((u8 *)crypto_ctx + sizeof(*crypto_info),
> 				      optval, sizeof(*crypto_info),
> 				      optlen - sizeof(*crypto_info));
> 
> David

The copy is bounded. Just before it:

        if (optlen != cipher_desc->crypto_info) {
                rc = -EINVAL;
                goto err_crypto_info;
        }

cipher_desc->crypto_info is the sizeof() of the cipher's
struct tls12_crypto_info_* (CIPHER_DESC() in tls_main.c). Each of
these structs is a member of union tls_crypto_context, so the copy
stays inside crypto_ctx. The check came with commit 5f309ade49c7
("tls: get crypto_info size from tls_cipher_desc in
do_tls_setsockopt_conf"). This patch does not change that code.

Martin
