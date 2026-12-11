Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977410;
	b=AtfrFL/ua2uAD8QV3918E0/EBoK05J8/l3vcLsK29X0N7Jt4qfUAfpmoM0ojBdCsLAXW
	 DNZcitSL/dpdQuxx+ZVo7MSPIfnx7y2s6q1NSYxBB56hj6/UUvxX2jKnhg+abeaT78YXZ
	 ZAMVk5in4a0OD/1EKcqT/4OG4BHMS2llXhL4psJAHDcyXVeoue09d24Ur8UIjgmjXhVCL
	 bvuvS/Y9l9mRNnl0XmqgYvUTJc5Nk7oRou5eJWW9J4H/IxSAor7hfeTQSuMcyFOjLs44y
	 dYPSnDVeqr/jQ4SAZIyb6Xt/sSxiVxunSKMX2pWz0/Sdj4xR091ihPm3GkZjHJDFq+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977410;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=3nMlKHjdaYfW19Bb93OwI7g7NCOoOKFMqRmFGszopd8=;
	b=l7pZwfyRNoKyOvrneew1iN5q+CfsCA70R19CVUXDWC3lNSc5KU0/FOIaSSbi1RB/w1mj
	 9+l9EJSt8lij4EOo0gxi7bz93P8f3yA6N568wd7sMRMehuBnwzz7e0qCwMSfFsBvqH95I
	 cdP+oHYHIRR7Mbi59XwSo3o5FcGX3yyllQgqW62YQMnWGjuC4EiJAzjUGK/NmcRcXEb0A
	 tTZOVVFgkPeRLdproTGORKjmu2XnghkQqz0DUnW9GT1DORr7FNmGcNP4DnqptlU2ryfZb
	 gnWFPDUncm+TdYoq6iq+6FBSMX4S+QgWB1fc3q0SkGskAJP3tq90K1RVlXzzpg5aSkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PXV5CVcX;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=VTOeCNg+;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 573F3606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 08:23:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 573F3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PXV5CVcX;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=VTOeCNg+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796977409;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3nMlKHjdaYfW19Bb93OwI7g7NCOoOKFMqRmFGszopd8=;
	b=PXV5CVcXni25kSph9LfTZhJvTH1dTYgCEaor4g766cT58961UnGH8rGjbZpCPL0K+pikQE
	VBUo2ied4moJ8qYkpNq0toZ3ES+MA4TTLq8w0ZYCCaSP/f/Yd0+Qrik44RBWenxZChEBL+
	pGjSaRStL+FxfPTp6dh9EP1k/z7q9iU=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-515-aKt8C_uCOkO5eAHo-IN2KA-1; Fri, 11 Dec 2026 08:23:27 +0000
X-MC-Unique: aKt8C_uCOkO5eAHo-IN2KA-1
X-Mimecast-MFC-AGG-ID: aKt8C_uCOkO5eAHo-IN2KA_1796977406
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bc283439f9so5189745e9.3
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 00:23:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796977406; x=1797582206; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3nMlKHjdaYfW19Bb93OwI7g7NCOoOKFMqRmFGszopd8=;
        b=VTOeCNg+1edWvscXJiq6X8ZHgi6dt/eRRPBTbHofNb8BGYoNa/XsinCm2rPIoAP3OO
         X5SIFLEijEWYYJpSPkbCwlxNdikWeIT4q/72P5I2BrJsnrp4dIcoQxlyipHCWuiQZ5zy
         s5HOcZz+RDCjvam/BddB5S7p2dr52N2LZ9GJ81PrqUAfEI5pY8NmrTwYy3DRzuygJc5F
         RLUWfrXL279cpyTNHTwawcYwknA4OW7hckcQRLKlBhIUB5Dcw9mw18q1blZ4vMCjrFcX
         NfOqhXViDsf6QPkmj7H8xj8hrhMApw5WEP9dD7Wc+YADCQUo5+nasNDXJh/5/HqAnlW3
         fwKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796977406; x=1797582206;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3nMlKHjdaYfW19Bb93OwI7g7NCOoOKFMqRmFGszopd8=;
        b=OhjnzsyuqSAE6t7Q1pPfIsxgYQwfCwfBcMwUePnQbprR+z71KcukHzXyRjQzngJGb1
         rGkb/UKkrfpreFLZ2RdFgPpG+MbVSfrQg0TY+FUx89LyD+Y3UmBzSVDy698ANDVkNIfM
         GEz1fJcO4OOWIJnjJ2fr68Wtq6ck69acWuqgeY/9Dg6Z+Z3WBD5ulVM82AkH/P/vVdCw
         h8+S0vREt3yXfg6+9vf6cjfJCn17oWMOP9KqFQcZ/SrEp+JUCYsO4Dpy6cADTJl7w9fM
         5kOr4XRo6LdpnYxbLZ7iutmrPpkmBQYrf02RPowkfqGCTT8KFtTLPbJHt1TSge+UA/PZ
         epJA==
X-Forwarded-Encrypted: i=1; AL+hErG55X9pYojHfIx9rEwXYpBCpL2SLtB97zhg9AqYY1Ib8CDAxrojFVsxacX/Ly2WCeVpF3RQuHg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+TzuHH8V56Qh79trIrLR3skqJTxqJt6mNOlL1zGAtbkXOuhS27
	9Tkvql+HlVDt7VPseOthYnlMGCVLkbUijQsLAAgZ6TTZdh/E2KVFTF+4HLX/DKgsdpVSD+fuGpC
	nCk2cWxrqrAnBdJnkbNqLMWsQF+3nAQi/TP26GBJ3y7zFXqOKsEIlVjuApw==
X-Gm-Gg: AZFdTZcBBDpcEtDRs9z6XeLbomsZZrza/0HKOJ8N5a2iIp6/7a/0D0FDB0TnNYc9umQ
	FooYjHFrL2qVRjaHRGkneLD42Ofq8kowciSg1TPDB14ehTG0LwNA2vbSTrTxjLv+XwoVgNf7PrH
	JnM7VQeOGUoV5NHmj1l4rfLdE4Y6DJW/Ne6kpr678ALfrPn5dowb90IorUgkpbd1HOHqxL3Pyqc
	3ob4UXhfR3RoedKbtpb5j2gAOe6zw9p8qDcYfvN0cOrs/Ke8IfOymIC8UuougpCScyDfjOjxOqC
	BqCiMMwy32HfdV3+Vw34dBB8+xt0FhfYKICUg16TpR4O0yHlzMGK70Vt262uRDWJyMbSvrRYtap
	1nShae7yZady7oqfDt1mBEA/Rr30TrCMJaeJ9VLSzFYBPMjPUcnF3ttp8SYwpa/Gd64Apy+Zbmq
	HCzA2c9EMX8UA+8XIsB1jASzJTq6rmDd2ZY8Zh/8vqbhCr
X-Received: by 2002:a05:600c:6995:b0:4b7:6942:39bf with SMTP id 5b1f17b1804b1-4bc27a472ecmr33179235e9.28.1796977406157;
        Fri, 11 Dec 2026 00:23:26 -0800 (PST)
X-Received: by 2002:a05:600c:6995:b0:4b7:6942:39bf with SMTP id 5b1f17b1804b1-4bc27a472ecmr33178735e9.28.1796977405737;
        Fri, 11 Dec 2026 00:23:25 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a469c03sm51618715e9.5.2026.12.11.00.23.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 00:23:25 -0800 (PST)
Message-ID: <456e2daa-cd0b-414c-8a86-e35afaabfba2@redhat.com>
Date: Fri, 11 Dec 2026 09:23:24 +0100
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
Subject: Re: [PATCH] splice: clamp an over-reported sendmsg result in
 splice_to_socket()
To: Christian Brauner <brauner@kernel.org>,
 Willem de Bruijn <willemb@google.com>
Cc: Jan Kara <jack@suse.cz>, David Howells <dhowells@redhat.com>,
 Jakub Kicinski <kuba@kernel.org>, Cheng Yongkang <teel4res@gmail.com>,
 Alexander Viro <viro@zeniv.linux.org.uk>, linux-fsdevel@vger.kernel.org,
 netdev@vger.kernel.org, Kyuwon Cho <kyuwon.cho@skku.edu>
References: <179607207060.562302.2730435649142138817@skku.edu>
 <20261211-aberwitz-strophen-bauwagen-d2a7d93e4a33@brauner>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261211-aberwitz-strophen-bauwagen-d2a7d93e4a33@brauner>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Adding Willem.

On 12/11/26 00:57, Christian Brauner wrote:
> On Fri, 04 Dec 2026 01:38:13 +0900, Kyuwon Cho wrote:
>> splice_to_socket() hands sock_sendmsg() a bvec iterator of len - remain
>> bytes from the pipe and then releases pipe buffers for as many bytes as
>> sock_sendmsg() reports. A packet socket with a TX ring sends the frames
>> of its ring instead of the iterator and returns their size, which can
>> be more than it was given. The loop then walks past the buffers it
>> handed over and releases an empty pipe buffer:
>>
>> [...]
> 
> Applied to the vfs.fixes branch of the vfs/vfs.git tree.
> Patches in the vfs.fixes branch should appear in linux-next soon.
> 
> Please report any outstanding bugs that were missed during review in a
> new review to the original patch series allowing us to drop it.
> 
> It's encouraged to provide Acked-bys and Reviewed-bys even though the
> patch has now been applied. If possible patch trailers will be updated.
> 
> Note that commit hashes shown below are subject to change due to rebase,
> trailer updates or similar. If in doubt, please check the listed branch.
> 
> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git
> branch: vfs.fixes
> 
> [1/1] splice: clamp an over-reported sendmsg result in splice_to_socket()
>        https://git.kernel.org/vfs/vfs/c/ee1c900b48c5

